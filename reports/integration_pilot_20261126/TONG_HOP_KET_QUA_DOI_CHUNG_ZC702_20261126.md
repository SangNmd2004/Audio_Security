# Đối chứng DDS và kiểm chứng rekey trong hệ thống audio xác thực trên Zynq-7020

*Bản thảo kỹ thuật, cập nhật 26/11/2026. Phạm vi thực nghiệm: một ZC702, miền số trước DAC/LO.*

## Tóm tắt

Nghiên cứu đánh giá DDS và sự phối hợp giữa audio nén, AES-CCM, hopping AES-PRF và rekey trên Zynq-7020. Hai phép đối chứng DDS lần lượt thu 16.384 cặp đầu ra cho cấu hình 10/10–28/12 bit và 32.768 cặp cho 10/10–10/10 bit. Tại tone chung, SFDR số của lõi tái dựng, IP chuẩn hóa và IP hệ thống là 76,64/75,53/90,22 dBc; chi phí tương ứng 11/10, 11/43 và 66/202 LUT/FF. Cùng độ rộng không còn giữ lợi thế SFDR của cấu hình 28/12 bit, cho thấy cần kiểm soát các tham số trước khi quy kết ưu thế kiến trúc. Pilot ba cặp hoàn tất chín rekey đúng slot, không lỗi MAC; 16 WAV khớp từng mẫu với mô hình codec/FIR. Kết quả hỗ trợ tính đúng và đánh đổi triển khai trong miền số, chưa chứng minh hiệu năng qua kênh RF.

**Từ khóa:** Zynq-7020; DDS; AES-CCM; PRF; rekey; đối chứng phần cứng.

## 1. Giới thiệu và phạm vi đóng góp

Tích hợp các khối đúng riêng lẻ chưa bảo đảm khóa, epoch/slot, DMA và công bố dữ liệu đầu ra phối hợp đúng. Bài toán thực nghiệm là duy trì tính đúng của audio xác thực khi khóa thay đổi và định lượng phần tài nguyên phải trả cho các lựa chọn phần cứng. Các câu hỏi được xét là: cấu hình DDS thay đổi tài nguyên/phổ số như thế nào; engine PRF chiếm bao nhiêu tài nguyên; và rekey có giữ đúng dữ liệu cùng ranh giới chuyển khóa trong các lượt đã thử hay không.
Đóng góp triển khai gồm: (C1) một bản tái dựng có model, giả thiết và dữ liệu kiểm lại; (C2) phép đo đồng thời DDS trên cùng FPGA/clock; (C3) phối hợp rekey theo slot với RX gating và kiểm chứng bằng UART/capture/WAV. Đây là đóng góp thực nghiệm; chưa xác lập thuật toán DDS/mật mã mới hoặc tính mới học thuật của cơ chế rekey.
Beritelli và cộng sự [1] hiện thực BPSK/DDS trên Zynq-7020, công bố tài nguyên/timing và ước lượng công suất. Không tìm thấy RTL tác giả trong các nguồn đã kiểm; bản dựng dùng pha 10 bit và ROM 1024×10 bit, công bố riêng rounding, biểu diễn số, reset và pipeline. Không coi số đo của bản dựng là số đo nguyên bản tác giả. DDS hệ thống dùng IP thương mại [2]; AES-CCM, HKDF và ML-KEM được đặt trong bối cảnh các đặc tả đã có [3]–[5], không hàm ý triển khai đã được chứng nhận phù hợp chuẩn.

## 2. Kiến trúc và mô hình

![Hình 1. Kiến trúc hệ thống và ranh giới đường loopback.](figures/fig01_system.svg)

**Hình 1.** ARM quản lý file, DDR, descriptor/cache của DMA SG và khóa; DMA/codec/CCM nằm trong PL. Đường nét đứt là nhánh DUC riêng, không được phép loopback này chứng minh như một liên kết RF. KEM hiện chạy KeyGen/Encaps/Decaps cục bộ trên cùng ARM, chưa có bắt tay giữa hai thiết bị.
Với độ rộng pha P, bộ tích lũy thực hiện `p[n+1]=(p[n]+u[n]) mod 2^P`; `f_out=u·f_s/2^P` và `Δf=f_s/2^P` (1). Đối chứng sóng mang giữ SEL=0 và `u28=u10·2^18`, nên hai lõi phát cùng tần số danh định trên lưới chung. Không đưa serializer, RRC/CIC hoặc toàn bộ mật mã vào ranh giới so DDS.
Mỗi frame chứa `H=epoch32||sequence32||slot32` (12 byte AAD), payload P gồm 32 mã ADPCM 4-bit (16 byte) và Tag 16 byte. Nonce CCM là `N=session64||sequence32`; sequence không reset khi rekey. Các khóa 128-bit được dẫn xuất theo nhãn vai trò, direction, session và epoch; nguồn master vẫn được lưu trong context ARM.

![Hình 2. Luồng mã hóa và kiểm tra trước công bố plaintext.](figures/fig02_ccm_flow.svg)

**Hình 2.** TX chốt key/header cho từng frame, tạo ciphertext bằng CTR và Tag bằng CCM [3]. RX giải mã vào buffer nội bộ để kiểm Tag; chỉ RELEASE sau khi header, sequence và Tag hợp lệ. Khi lỗi, RX xóa/từ chối frame; phần mềm abort phiên khi phát hiện. “Không xuất plaintext chưa xác thực” không đồng nghĩa với “không giải mã nội bộ”.
Chỉ số hop được tính bằng `AES_k_hop(0x80||zero24||epoch32||slot32||zero32)[5:0]`; khóa hop tách nhãn với khóa mã hóa. Kênh ánh xạ sang FTW sau CDC. Trong cấu hình pilot, `T_slot=(199999+1)/20 MHz=10 ms`; target thứ j là `s0+16j`, j=1..3, với s0 là slot lúc khởi động scheduler. Target cách nhau 16 slot, không bắt buộc là bội số 16 tính từ slot 0.

![Hình 3. Lập lịch, chuyển bank TX và xác nhận RX khi rekey.](figures/fig03_rekey_flow.svg)

**Hình 3.** RX được ARM trước TX. TX đổi bank ở target; frame đang xử lý giữ key/header đã chốt. RX chỉ promote pending sau frame epoch mới được xác thực. ARM xác nhận cả hai phía trước chu kỳ tiếp theo; timeout/lỗi đóng phiên. Codec/FIR/sequence không reset. `busy=3` chỉ xác nhận hoạt động tại các thời điểm ARM/quan sát switch, không chứng minh DMA busy ở mọi cycle.

## 3. Thiết kế thực nghiệm và định nghĩa chỉ tiêu

| Phép thử | Cấu hình và đơn vị quan sát |
|---|---|
| Nền tảng | xc7z020clg484-1; Vivado/Vitis 2020.2; clock nguồn/DDS danh định 20/200 MHz |
| DDS trên kit | Thử A: 4 cửa sổ P10/W10–P28/W12; thử B: 8 cửa sổ P10/W10–P10/W10, ba tone 53/73/151 và sweep; mỗi cửa sổ 4096 cặp |
| Pilot rekey | Ba cặp B/R, R/B, B/R; B không rekey, R có 3 rekey; cả hai bật PRF; nạp/tạo phiên KEM mới mỗi lượt |
| Audio | PCM16 mono 48 kHz, 1.248.533 mẫu đầu vào; 305 block và 39.040 frame/lượt sau tail/padding theo mô hình |
| Đối soát PC | Backup 16 WAV AR0105–AR0120, kiểm metadata và mọi mẫu PCM với đầu ra mô hình ADPCM/FIR |
| Tài nguyên | Đếm primitive theo hierarchy trong routed run; tách ILA/harness/clock chung; PRF thuộc bit production khác bit fixture DDS |

SFDR số được tính bằng `20·log10(|Y[kc]| / max(|Y[k]|, k≠0,kc))` (2), sau loại DC. Với TW10=73, FFT coherent 4096 mẫu có `kc=292` và `f=14,2578125 MHz`; không dùng cửa sổ FFT để che mất tính coherent. Biên độ được chuẩn hóa theo carrier, không so trực tiếp mã unsigned 10-bit với bus signed 16-bit chứa 12 bit hữu ích.
Paper được so từng bit với model tái dựng, không với golden RTL tác giả. Pha IP được so theo lag khóa trước; biến thể10/10 còn được so từng bit với golden1024phase lấy từ mô phỏng vendor thật, có kiểm tính nhất quán. Waveform dùng `ŷ=a·sin(p)+b`, `ε=sqrt(mean((y−ŷ)^2))/|a|`, ngưỡng khóa trước0,002 ở28/12 và0,006 ở10/10. Đây là sai số theo phase và gain/DC, không phải SNR/codec error; rounding và biểu diễn số vẫn khác. Cửa sổ lặp xác định trước không là thử ngẫu nhiên độc lập. Clock chưa được hiệu chuẩn oscillator.
Worker `elapsed_us` là thời gian vòng xử lý, không gồm KEM và publish file. `max_gap_us` là cực đại khoảng worker quan sát RX reap, không phải dropout audio. Với mỗi cặp, `ΔT=T_R−T_B`; thống kê pilot là ba cặp, không lấy hàng triệu mẫu hoặc frame tương quan làm n. Bit/LTX/XSA được ghép từ cùng run; timing fixture mới không được agent kiểm độc lập theo yêu cầu người dùng, nên không suy Fmax từ runtime PASS.

## 4. Kết quả

### 4.1. Đánh đổi cấu hình DDS — số đo phần cứng

| Chỉ tiêu | Lõi tái dựng | IP chuẩn hóa | IP hệ thống |
|---|---:|---:|---:|
| Pha / mẫu hữu ích | 10 / 10 bit | 10 / 10 bit | 28 / 12 bit |
| LUT / FF | 11 / 10 | 11 / 43 | 66 / 202 |
| BRAM tile / DSP | 0,5 / 0 | 0,5 / 0 | 0,5 / 0 |
| SFDR số, tone TW73 | 76,642 dBc | 75,533 dBc | 90,217 dBc |
| Δf theo (1), số tính toán | 195.312,5 Hz | 195.312,5 Hz | 0,745058 Hz |

Thử A có16.384cặp paper/phase IP đúng model; ε IP là0,000540–0,000563. Thử B, sau gate **mô phỏng IP thật**599.934mẫu, đã capture32.768cặp:paper,phase và mẫu IP đều0bit sai so mô hình tương ứng; ε IP là0,002246–0,002268. Hai sweep của mỗi thử phủ1024TW. Ba tone10,3515625/14,2578125/29,4921875MHz của thử B đều choSFDRpaper76,642/IP75,533dBc,FFT4096mẫu; không điền số production tại hai tone chưa đo. Số liệu hai fixture được gắn nguồn riêng.
SFDR=90,217dBc nghĩa là spur lớn nhất thấp hơn carrier90,217dB trong FFT đó, không làSNR hoặc độ an toàn. Δf là bước lập trình tần số, không là sai số oscillator. Ở cùngP/W,hai lõi dùng cùng11LUT/0,5BRAM,IP tăng33FF và thấp hơn1,109dB ở các tone đã thử. IP có phase-output/valid/pipeline được tính trong scope; rounding,biên độ Full_Range và LUT mapping vẫn khác. Chưa quy mọi chênh lệch cho kiến trúc. Run matched lưu WNS+0,230007ns,WHS+0,019581ns,TNS/THS/TPWS0;đây là metadata đã có,không phải STA mới hoặc Fmax. Resource không cộng tùy ý với scope PRF để suy tổng FPGA.

### 4.2. PRF và rekey — tài nguyên và pilot trên kit

| Đại lượng | Kết quả | Diễn giải |
|---|---|---|
| AES engine `hop_core` | 2.227 LUT, 1.693 FF, 0 BRAM/DSP | Phần cấp cho engine PRF; chưa gồm scheduler/CDC/HKDF |
| Rekey | 9/9 đúng target, `observed−target=0` | Chuyển khóa đúng ranh giới trong các lượt đã thử |
| Xác thực | 39.040 frame/lượt; lỗi MAC=0 | Đúng chức năng trong pilot, không phải xác suất an toàn mật mã |
| KEM / KDF khởi tạo | 5.526–5.530 / 200–201 µs | Thời gian chương trình cục bộ, không gồm trao đổi mạng |
| Rekey `wait_us` | 152.461–165.028 µs | Có chờ target theo lịch; không phải thời gian CPU tính AES |

| Cặp | Worker B (µs) | Worker R (µs) | ΔT (µs) |
|---|---:|---:|---:|
| 1 | 2.847.916 | 2.839.737 | −8.179 |
| 2 | 2.845.543 | 2.839.899 | −5.644 |
| 3 | 2.839.775 | 2.839.781 | +6 |

Median worker B/R là 2,845543/2,839781 s; median ΔT theo cặp là −5.644 µs. Không diễn giải delta âm thành speedup do rekey: n=3 nhỏ, có dao động I/O và không có đối chứng PRF-off. Pilot hoàn tất chín chuyển khóa khi DMA hoạt động ở các điểm kiểm tra; sai lệch 0 slot không phải phép đo latency bằng 0 ns. Chưa thiết lập giới hạn overhead cho mọi tải. Khoảng RX progress cực đại/lượt là 16.328–41.396 µs ở B và 11.445–23.351 µs ở R; chưa đo thời gian underrun ở một luồng audio được pacing.

### 4.3. Độ đúng của audio và bộ số liệu bổ trợ

Mỗi WAV trong 16 tệp AR0105–AR0120 có 1.248.533 mẫu và không sai mẫu so với **đầu ra mô hình codec/FIR**. Bảy tệp thuộc pilot/phục hồi, chín tệp thuộc các lượt mới trước đó; không coi tất cả là 16 phiên pilot độc lập. Kết quả xác nhận tính đúng triển khai, không chứng minh ADPCM là nén không tổn hao hoặc chất lượng nghe bằng PCM nguồn. Không có chỉ số MOS/PESQ/SNR codec trong bộ này.
Bộ 30 cặp ngày 19/11 có 60 lượt chính thành công, chia hai cohort; một lỗi mount được giữ riêng. Dữ liệu đã được đối soát UART/WAV nhưng dùng bit khác, nên được giữ làm bằng chứng bổ trợ, không gộp với pilot hiện tại để tính n hoặc CI.

## 5. Thảo luận và giới hạn

Số liệu cho thấy cấu hình DDS28/12 cung cấp lưới tần số mịn hơn và ít spur số hơn tại tone chung,đổi lại thêm LUT/FF. Đối chứng phần cứng10/10 loại bớt yếu tố độ rộng và không cho cùng lợi thế SFDR;vẫn chưa tách riêng LUT/rounding/pipeline hoặc chi phí phase-output. Giá trị resource PRF là phần cấp cho engine,không phải delta bật/tắt PRF;chưa đo điện năng hoặc energy/bit. Các cửa sổ lặp xác định trước không tạo thêm các phiên độc lập để tính CI.
Khung 44 byte bảo vệ 16 byte payload có phần header/Tag là `28/44=63,64%` kích thước khung. Nếu audio thật sự được pacing 48 ksample/s, payload ADPCM danh định là 192 kbit/s và khung là 528 kbit/s, chưa gồm lớp ngoài. Đây là tính toán giao thức, không phải bitrate RF hoặc kết quả đo live. Mẫu padding/tail được trim khi công bố WAV nên số frame không được suy chỉ từ N/32 mà bỏ block alignment.
Loopback một kit và KEM cục bộ chưa kiểm chứng xác thực peer, đồng bộ hai đầu hoặc thu–phát RF. HKDF theo epoch chưa tạo PFS khi master còn được giữ. Chưa có phép đo oscillator, RF/BER, entropy certification hoặc audio live. Các kết luận chỉ áp dụng cho input, cấu hình, fixture và ranh giới đo đã nêu; không suy khả năng chịu nhiễu từ FFT số.

## 6. Kết luận

Đã thiết lập một quy trình tái dựng và đối chứng thành phần cùng nền tảng, đồng thời kiểm chứng phối hợp rekey/RX gating bằng dữ liệu trên FPGA và WAV. Kết quả định lượng cho thấy lợi ích phổ số/lưới tần số phải đi kèm chi phí LUT/FF và phạm vi cấu hình rõ ràng. Đóng góp được bảo vệ bằng dữ liệu là phương pháp triển khai và kiểm chứng; kết luận sâu hơn về kiến trúc DDS hoặc overhead PRF cần đối chứng kiểm soát tương ứng.

## Tài liệu tham khảo và dữ liệu tái lập

[1] F. Beritelli, G. Capizzi, C. Rametta, C. Napoli, “FPGA Implementation of a BPSK Modulator with Frequency Hopping,” ICYRIME 2021, CEUR-WS 3118, 2022, tr.40–44. [PDF](https://ceur-ws.org/Vol-3118/p06.pdf).
[2] AMD, *DDS Compiler PG141*, [Hardware Parameters](https://docs.amd.com/r/en-US/pg141-dds-compiler/Hardware-Parameters) và [Performance](https://docs.amd.com/r/en-US/pg141-dds-compiler/Performance); cấu hình/tool thực nghiệm lấy từ artifact Vivado 2020.2.
[3] M. Dworkin, NIST SP 800-38C, *The CCM Mode for Authentication and Confidentiality*, bản cập nhật 2007. [NIST](https://csrc.nist.gov/pubs/sp/800/38/c/upd1/final).
[4] H. Krawczyk, P. Eronen, RFC 5869, *HMAC-based Extract-and-Expand Key Derivation Function*, 2010. [RFC Editor](https://www.rfc-editor.org/rfc/rfc5869).
[5] NIST, FIPS 203, *Module-Lattice-Based Key-Encapsulation Mechanism Standard*, 2024. [NIST](https://csrc.nist.gov/pubs/fips/203/final).

Artifact: [DDS28/12 board](../dds_paired_board_20261126/REPORT.md), [DDS10/10 board](../dds_matched_board_20261126/REPORT.md), [CSV để vẽ](../dds_matched_board_20261126/comparison_tones.csv), [pilot/protocol/WAV](REPORT.md), [analysis](analysis.json), [hash dữ liệu gốc](sealed_file_hashes.json), [cohort cũ](../integration_measurement_20261119_resume/REPORT.md), [matched simulation](../dds_matched_20261126/simulation_result.json). Source: [TX](../../rtl/aes_ccm_stream_wrapper_v3.v), [RX](../../rtl/loopback_rx_wrapper_v3.v), [scheduler](../../rekey_async.c), [khóa](../../rekey_v3_session.c). Hình SVG từ [script](figures/render_figures.py).
