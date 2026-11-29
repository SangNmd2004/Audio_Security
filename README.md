# HỒ SƠ KỸ THUẬT HỆ THỐNG ZC702

> Layout update 2026-11-29: firmware C/H moved to `firmware/src/` and `firmware/include/`; standalone tools moved to `tools/`. See [layout and IDE notes](docs/features/repository-layout.md). Frozen reports/source snapshots retain historical paths.

> Repository packaging (2026-11-29): source, configuration and textual evidence are published; large local artifacts/build outputs are excluded. See [dependency and artifact notes](docs/DEPENDENCIES.md) and [sharing policy](SECURITY.md). A fresh clone has not been independently rebuilt.

**Cập nhật: 29/11/2026. Bộ đo DDS/audio chính: 26/11; kiểm chứng timing, CCM và nghiệm thu bổ sung: hồ sơ E9.**

Tài liệu kỹ thuật tổng hợp kiến trúc, giao thức, mã nguồn, thông số, quá trình triển khai và bằng chứng đo. Sơ đồ nằm ngay trong nội dung. Không có phép đo board mới trong lúc biên soạn.

**Phạm vi bằng chứng:** README mô tả kết quả và nguồn đối chiếu; mã nguồn, WAV, bitstream và capture không được nhúng vào tài liệu. Một số artifact giữ local và không có trong bản clone Git. Cần đúng nguồn/raw data khi kiểm độc lập; phần thiếu bằng chứng không mặc định PASS.

## Thứ tự đọc

1. Phần 1–4: mục tiêu, phạm vi, nền tảng và kiến trúc.
2. Phần 5–7: chức năng, mô hình và quá trình triển khai.
3. Phần 8–11: kết quả audio, rekey/hopping, DDS, resource và timing.
4. Phần 12–16: đánh đổi, đóng góp, mức hoàn thành, hồ sơ gốc và trích dẫn.
5. Phụ lục A–D: thanh ghi V3, mã nguồn, kiểm thử và tái lập.

Khi có khác biệt, xác định cấu hình bằng manifest/hash rồi đối chiếu nguồn và receipt tương ứng. Không lấy ngày tài liệu mới hơn làm bằng chứng tự động rằng mọi nội dung đều đúng. V2, DMA Simple và các dòng pending cũ chỉ áp dụng mốc lịch sử của chúng. Bản README là đầu mối tổng hợp, không thay thế dữ liệu gốc.

Báo cáo tổng hợp quá trình thiết kế, triển khai và kiểm chứng hệ thống trên một kit ZC702. Báo cáo được lập từ mã đặc tả và các hồ sơ thực nghiệm đã lưu; không có phép đo mới trên board trong ngày biên soạn. Kiến trúc chính được mô tả là V3 dùng DMA Scatter-Gather (SG), epoch 32 bit và rekey theo slot. Các tài liệu V2 hoặc DMA Simple được giữ làm lịch sử, không dùng thay cho cấu hình hiện tại.

## 1. Tóm tắt kết quả

Đã triển khai hệ thống đọc audio từ SD, đưa qua DDR/DMA vào FPGA để nén ADPCM, mã hóa và xác thực AES-CCM, giải mã có kiểm tra xác thực, giải nén, lọc FIR và ghi lại WAV. Song song, hệ thống sinh chuỗi chọn kênh bằng AES-PRF, chuyển thông tin qua hai miền clock và điều khiển DDS. Phần mềm ARM khởi tạo bí mật phiên bằng ML-KEM-768 cục bộ, dẫn xuất khóa và chuẩn bị đổi khóa; FPGA thực hiện chuyển khóa tại slot đã lập lịch.

Đã thu bằng chứng từ mô phỏng, UART, ILA, netlist và WAV. Hệ thống đã chạy các lượt baseline/rekey, ca lỗi chủ động, file lớn và EOF; đã tái dựng một lõi BPSK/DDS từ bài báo và đo đối chứng trên cùng ZC702. Các kết quả này xác nhận hoạt động trong miền số theo phạm vi thử nghiệm. Đường audio loopback chưa đi qua DAC, LO hoặc kênh RF; chưa phải nguồn audio trực tiếp được phát theo nhịp thời gian thực.

| Nhóm kết quả | Mức đã thực hiện |
|---|---|
| Luồng audio SD–PL–SD | Có chạy thật và đối soát mẫu theo mô hình codec/FIR |
| Mã hóa, xác thực và RX gating | Có kiểm thử chức năng, chèn lỗi và chạy board |
| Rekey theo slot khi DMA hoạt động | Có UART và capture epoch/slot, nhiều chiến dịch riêng |
| Hopping và CDC | Hai lượt capture, mỗi lượt 1.024 sự kiện ở mỗi miền |
| Tái dựng bài báo BPSK/DDS | 12.288 mẫu phần cứng được kiểm, không sai so mô hình tái dựng |
| DDS tái dựng so DDS hệ thống | 16.384 cặp mẫu trên cùng FPGA/clock |
| DDS đối chứng cùng độ rộng 10/10 bit | 32.768 cặp mẫu, 8 cửa sổ, không sai so từng mô hình kiểm chứng |
| RF, BER qua kênh và audio trực tiếp | Chưa kiểm chứng, ngoài phạm vi thực nghiệm hiện tại |

## 2. Bài toán, lý do tích hợp và mục tiêu

### 2.1. Bài toán cần giải quyết

Một đường truyền audio có bảo mật cần phối hợp nhiều việc: giảm dữ liệu audio, bảo vệ nội dung, phát hiện dữ liệu bị sửa, quản lý khóa, chọn kênh và vận chuyển dữ liệu liên tục giữa bộ nhớ và logic xử lý. Vấn đề không chỉ là từng khối chạy đúng riêng lẻ. Khi đổi khóa trong lúc truyền, TX và RX có thể dùng khác epoch; một frame có thể bị trộn hai khóa; buffer có thể bị dùng lại quá sớm; dữ liệu lỗi có thể bị ghi thành WAV hợp lệ.

Đồ án tập trung vào hai câu hỏi: (1) có triển khai và kiểm chứng được sự phối hợp đó trên SoC FPGA hay không; (2) lựa chọn cấu hình DDS đem lại đánh đổi tài nguyên, độ phân giải tần số và phổ số như thế nào khi đo trên cùng nền tảng.

### 2.2. Vì sao ghép các chức năng vào một hệ thống

- **ADPCM** giảm số bit biểu diễn audio trước khi bổ sung header và tag.
- **AES-CCM** bảo vệ bí mật và kiểm tra tính toàn vẹn của từng frame; nhảy tần không thay thế chức năng này.
- **AES-PRF và DDS** tạo lựa chọn kênh phụ thuộc khóa và chuyển lựa chọn đó thành tần số số.
- **ML-KEM và HKDF** cung cấp chuỗi khởi tạo bí mật phiên và tách khóa theo vai trò/epoch.
- **Rekey theo slot** phối hợp thời điểm chuyển khóa với tiến trình hopping mà vẫn giữ tính nhất quán từng frame.
- **DMA SG và quản lý buffer** đưa toàn bộ chuỗi vào một luồng xử lý có thể kiểm bằng dữ liệu thật.

Lý do triển khai trên ZC702 là sử dụng ARM cho quản lý file, cấu hình và khóa; sử dụng PL cho xử lý luồng, trạng thái giao thức và các khối có thể chạy song song. Lợi ích phân công này là cơ sở thiết kế; mức tăng tốc so với CPU thuần chưa được định lượng vì chưa có đối chứng PS-only tương đương.

### 2.3. Phạm vi mục tiêu đã chốt

Mục tiêu thực nghiệm là hệ thống loopback số trên một ZC702, có minh chứng dữ liệu đúng, chuyển khóa đúng điều kiện đã thử và đối chứng DDS có thể kiểm lại. Chưa đặt yêu cầu hoàn thành thu–phát vô tuyến hai đầu trong giai đoạn này. Phạm vi này cần thống nhất với yêu cầu chính thức của người hướng dẫn trước khi kết luận hoàn thành toàn bộ đồ án.

## 3. Nền tảng phần cứng và phân công PS–PL

| Thành phần | Vai trò trong triển khai |
|---|---|
| ZC702, FPGA xc7z020clg484-1 | Nền tảng thử nghiệm chung |
| PS ARM Cortex-A9 | SD/FatFS, DDR, KEM/KDF, driver, scheduler và tổng hợp kết quả |
| DDR và AXI DMA SG | Lưu buffer, descriptor và chuyển dữ liệu giữa PS/PL |
| Miền clock 20 MHz danh định | Điều khiển, audio/crypto và nguồn sự kiện hopping |
| Miền clock 200 MHz danh định | Đích CDC, DDS và nhánh phát số |
| UART 115200, 8N1 | Nhật ký số mẫu, frame, MAC, epoch, slot, CRC và thời gian |
| JTAG và ILA | Nạp/chạy và quan sát tín hiệu bên trong FPGA |
| SD | Input PCM/WAV và output WAV; không phải giao diện audio live |

Clock nêu trên là giá trị cấu hình. Chưa có phép đo hiệu chuẩn oscillator để chuyển các tần số tính toán thành số đo sai số tần số tuyệt đối. Cấu hình DMA yêu cầu `HasSg=1`, `HasStsCntrlStrm=0`; bộ bit/XSA/BSP/ELF phải phù hợp trước khi nạp.

## 4. Kiến trúc hệ thống tổng quan

```text
                          ARM / PS
 SD -> FatFS -> DDR/buffer -> DMA SG <-----------------------+
                |                        |                 |
 RO-TRNG -> RNG/DRBG -> ML-KEM -> HKDF     v                 |
                             |      ADPCM encoder          |
                      enc/hop keys       v                 |
                             +------> AES-CCM TX           |
                                     |       |             |
                  DIGITAL LOOPBACK   v       +-> BPSK/DUC  |
                               RX auth/gating   -> DAC (*) |
                                     v                     |
                               ADPCM decoder -> FIR -> DMA-+
 k_hop + epoch + slot -> AES-PRF -> CDC -> DDS ------> DUC (*)
 (*) Digital TX branch; DAC/LO/RF end-to-end not validated.
```

Hình sử dụng lại sơ đồ đã rà với triển khai V3. Đường loopback audio và nhánh phát số cần được đọc theo hai ranh giới riêng:

```text
ĐƯỜNG AUDIO ĐÃ KIỂM:
SD PCM -> ARM/DDR -> DMA TX -> ADPCM encoder -> AES-CCM TX
        -> loopback frame -> RX kiểm xác thực/gating -> ADPCM decoder
        -> FIR -> DMA RX -> DDR -> kiểm kết quả -> SD WAV

ĐƯỜNG KHÓA VÀ HOPPING:
PL RO-TRNG -> xử lý nguồn ngẫu nhiên -> ML-KEM cục bộ trên ARM
           -> HKDF -> khóa mã hóa + khóa hop theo session/epoch
Khóa hop + epoch + slot -> AES-PRF -> chỉ số kênh -> CDC -> FTW -> DDS

NHÁNH PHÁT SỐ TRONG THIẾT KẾ:
Dữ liệu -> BPSK -> lọc/nội suy -> nhân DDS -> giao diện DAC
```

Đường thu loopback kiểm trực tiếp frame đã mã hóa; không giải điều chế BPSK qua một kênh RF để khôi phục audio. Vì vậy WAV đúng không tự chứng minh nhánh DAC/LO, đồng bộ sóng mang hoặc bộ thu vô tuyến đã hoạt động.

## 5. Chức năng các khối và luồng dữ liệu

### 5.1. Đọc SD, buffer DDR và DMA SG

ARM kiểm định dạng input, đọc dữ liệu theo block, chuẩn bị buffer và descriptor cho DMA. Driver quản lý quyền sở hữu để một buffer đang thuộc DMA không bị phần mềm sửa hoặc cấp lại. Cache được xử lý tại các điểm giao quyền theo adapter; ISR chủ yếu ghi nhận/ACK, vòng worker thực hiện hoàn tất descriptor và cấp tiếp dữ liệu.

Trong phép thử file lớn/EOF, pool TX và RX được log là N=8, mỗi chiều 128 KiB, địa chỉ DDR cố định. Đây là bằng chứng về pool hữu hạn của đường streaming, chưa phải phép đo high-water của toàn DDR, heap hoặc stack. File lớn được xử lý theo luồng, không cần nạp toàn bộ file vào vùng RAM replay cũ.

### 5.2. Nén và giải nén ADPCM

Input thực nghiệm là PCM 16 bit, mono, 48 kHz. Mỗi mã ADPCM chiếm 4 bit; 32 mã được đóng thành payload 16 byte. Decoder khôi phục audio và FIR thực hiện lọc phía sau. Trạng thái codec/FIR được giữ giữa các block và qua rekey; reset giữa luồng sẽ làm thay đổi kết quả mẫu.

ADPCM là nén mất dữ liệu. Điều kiện đúng của triển khai là output board bằng output mô hình ADPCM/FIR độc lập với cùng input và quy tắc padding/trim, không phải bằng PCM input từng bit. Chưa có phép đo chất lượng nghe MOS/PESQ hoặc SNR codec trong bộ số liệu hiện tại.

### 5.3. AES-CCM, header và RX gating

| Trường của frame V3 | Kích thước | Chức năng |
|---|---:|---|
| Epoch | 4 byte | Nhận diện thế hệ khóa |
| Sequence | 4 byte | Thứ tự frame và kiểm replay |
| Slot | 4 byte | Metadata thời gian/hop được xác thực |
| Payload | 16 byte | 32 mã ADPCM 4 bit, truyền dưới dạng ciphertext |
| Tag | 16 byte | Kiểm tra xác thực |
| Tổng | 44 byte | Chưa gồm lớp đóng gói bên ngoài |

Header 12 byte là AAD. Nonce 12 byte có dạng `session64 || sequence32`; sequence tăng trong suốt phiên và không reset khi rekey. TX chốt khóa và header cho từng frame để một frame không bị trộn hai epoch khi thời điểm chuyển khóa đến.

Epoch/sequence/slot được serialize big-endian; ghi key qua MMIO với word0 là LSB thuộc giao diện riêng. Bổ sung ngày 29/11: bốn vector cố định nonce12/AAD12/payload16/tag16 được hai thư viện tham chiếu kiểm độc lập. TX RTL khớp từng byte; RX nhận bốn frame đúng và không release 20 frame bị sửa ở từng nhóm trường. Có 1.408 lỗi một bit được kiểm trên oracle phần mềm, không gọi thành 1.408 test RTL/board. Vector dự án không phải vector NIST cấp; mẫu ACVP NIST chỉ kiểm software oracle ở kích thước riêng của mẫu đó [E9].

CCM kết hợp mã hóa CTR với xác thực theo cơ chế trong NIST SP 800-38C [3]. RX giải mã vào buffer nội bộ để kiểm tra; chỉ cho phép chuyển plaintext sang decoder/DMA sau khi header, sequence và tag hợp lệ. Nếu tag sai, dữ liệu bị từ chối và không được cập nhật như một frame xác thực thành công. Kết quả kiểm thử không thay cho chứng nhận triển khai chuẩn hoặc đánh giá chống tấn công kênh kề.

```text
TX: 32 ADPCM codes -> latch frame key/epoch/sequence/slot
    -> nonce + AAD -> CTR encryption + CCM tag
    -> header || ciphertext || tag -> advance sequence
RX: frame -> header/epoch/sequence/slot validation
    -> select active/pending key -> decrypt into INTERNAL buffer
    -> calculate and compare tag
         | invalid: DROP, no plaintext RELEASE, record error
         + valid: commit authenticated state
                  -> promote pending for valid new-epoch frame
                  -> RELEASE plaintext to ADPCM decoder
```

### 5.4. Nguồn ngẫu nhiên, ML-KEM và HKDF

Thiết kế có nguồn mẫu RO-TRNG trong PL và đường xử lý nguồn ngẫu nhiên/DRBG cho phần mềm. Bản chạy được ghi nhận là cấu hình phòng thí nghiệm danh định; chưa có chứng nhận entropy qua nhiệt độ, điện áp và nhiều thiết bị. Kiểm thử TRNG riêng và tính an toàn của toàn bộ nguồn ngẫu nhiên là các vấn đề phải đánh giá riêng.

ML-KEM-768 thực hiện KeyGen/Encaps/Decaps trên ARM để thu bí mật chung. FIPS 203 là tài liệu chuẩn tham chiếu [5]; phép chạy hiện tại là tự kiểm cục bộ trên cùng nút, chưa có trao đổi khóa được xác thực giữa hai thiết bị. Mỗi lượt production tạo phiên KEM mới; fixture công khai dùng kiểm mô hình được ghi riêng và không coi là phiên bảo mật production.

HKDF-SHA256 dẫn xuất các khóa theo nhãn COMSEC/TRANSEC, direction, session và epoch [4]. Khóa mã hóa `k_enc` và khóa hopping `k_hop` được tách theo vai trò. Epoch mới dùng khóa dẫn xuất mới nhưng master vẫn nằm trong context ARM; cơ chế này chưa cung cấp bằng chứng forward secrecy hoặc phục hồi sau khi master bị lộ.

### 5.5. Hopping AES-PRF, CDC và DDS

Đầu vào PRF V3 được khai báo là `0x80 || zero24 || epoch32 || slot32 || zero32`. Sáu bit thấp của kết quả AES chọn một trong 64 kênh. Việc phân tách khóa và miền đầu vào giúp tránh dùng chung trực tiếp miền PRF với CTR của audio.

Chỉ số kênh được chuyển từ 20 MHz sang 200 MHz qua handshake CDC, rồi ánh xạ thành tuning word DDS. Cấu hình pilot dùng IF số 10–30 MHz và 100 hop/s danh định. Đây là dải IF và lịch chuyển kênh cấu hình; không phải kết quả đo phát RF hoặc chứng minh khả năng chịu nhiễu.

DDS hệ thống dùng IP DDS Compiler; độ rộng pha 28 bit, đầu ra 12 bit hữu ích trong bus 16 bit. Nhánh phát có BPSK/lọc/nội suy và nhân DDS; phép đối chứng DDS chỉ xét lõi tạo sóng mang, không đo toàn bộ nhánh điều chế. Trong cấu hình đã rà, mapper có hành vi không phát sóng mang trần khi hết dữ liệu; chưa dùng các capture DDS giữ SEL=0 để chứng minh mọi điều kiện của mapper.

### 5.6. Rekey theo slot

ARM tính trước khóa pending cho epoch kế tiếp, nạp RX trước rồi ARM TX với target còn đủ xa. TX đổi active bank tại target; frame đang xử lý tiếp tục dùng khóa/header đã chốt. RX chấp nhận pending theo điều kiện epoch/slot nhưng chỉ promote sau khi một frame epoch mới xác thực thành công. Phần mềm xác nhận cả TX và RX trước khi lập lần đổi tiếp theo.

Trong pilot, ba target có dạng `s0 + 16j`, với j=1,2,3; s0 là slot khởi động scheduler. Vì vậy các target cách nhau 16 slot, không bắt buộc là bội số 16 tính từ slot 0. DMA busy tại các điểm ARM/switch được kiểm; điều này không chứng minh DMA busy liên tục ở mọi cycle của toàn cửa sổ.

Guard RTL ≥2 slot và driver ≥8 slot sau staging là hai lớp khác nhau; 16 slot là khoảng cách target trong protocol. `observed_slot` do ARM đọc sau khi phát hiện epoch đổi có thêm độ trễ poll, khác timestamp switch từ ILA. Giữ tiêu chí 0..1 của cohort cũ; không sửa hồi tố thành 0 hoặc gọi quan sát +1 là bằng chứng switch phần cứng trễ. Số lỗi MAC trước software abort không phải số plaintext đã lọt; chưa có giới hạn worst-case abort [E9].

```text
Select future target slot
 -> HKDF prepares epoch e+1 keys (no new KEM inside the stream)
 -> stage/ARM RX first -> stage/ARM TX
 -> service DMA/worker while waiting
      | target: TX switches active bank
      | in-flight frame keeps its latched key/header
      + RX authenticates new-epoch frame -> promotes pending
 -> ARM confirms BOTH TX switch and RX promotion
      | success: commit epoch, prepare next rekey
      + failure/timeout: abort, quiesce DMA, no completed WAV
```

### 5.7. Hoàn tất file và xử lý lỗi

Output chỉ được công bố hoàn tất khi đủ số mẫu/frame/sequence, DMA và MAC hợp lệ, các điều kiện rekey kết thúc đúng và file đã được hoàn tất theo worker. File tạm và quy trình publish giúp không nhận dữ liệu dở là WAV thành công. Lỗi đọc/ghi, DMA, timeout hoặc xác thực phải được ghi nhận và dẫn đến dừng/abort có kiểm soát.

Trạng thái `quiesced`, `files_closed` và thông báo COMPLETE được kiểm riêng. Đặc biệt, ca chèn lỗi close không được suy là file đã đóng chỉ vì các ca khác đã đóng. Lỗi phải giữ trong lịch sử; sau thử nghiệm cần baseline phục hồi trước khi tháo SD hoặc kết thúc phiên đo.

## 6. Các mô hình và chỉ tiêu dùng để đánh giá

### 6.1. Dữ liệu audio và overhead khung

Với N=1.248.533 mẫu, fs=48.000 mẫu/s, thời lượng nội dung là `T_audio=N/fs=26,011104 s`. Tốc độ biểu diễn PCM là `48.000 × 16 = 768 kbit/s`; ADPCM 4 bit là 192 kbit/s. Theo khung 44 byte cho mỗi 32 mẫu, tốc độ danh định là `48.000/32 × 44 × 8 = 528 kbit/s` nếu được pacing đều ở 48 kHz. Header/tag chiếm `28/44 = 63,64%` số byte của khung.

Các giá trị bitrate trên là phép tính từ giao thức, chưa gồm lớp ngoài, không phải bitrate RF đo được. Tail và padding theo block làm số frame thực tế khác phép chia đơn giản N/32. Bản SG dùng 305 block và 39.040 frame cho fixture chuẩn, trong khi một số phép thử Simple cũ có số frame khác.

### 6.2. Pha và tần số DDS

Với pha P bit và tuning word u: `p[n+1]=(p[n]+u[n]) mod 2^P`, `f_out=u·f_clk/2^P`, `Δf=f_clk/2^P`. Ở 200 MHz danh định, P=10 cho bước 195.312,5 Hz; P=28 cho bước khoảng 0,745058 Hz. Để đối chứng trên cùng lưới tần số, dùng `u28=u10×2^18`. Đây là bước lập trình, không phải độ chính xác tần số tuyệt đối.

### 6.3. Độ đúng, phổ số và thời gian

- **Sai mẫu audio:** `E=sum(output_board[n] != output_model[n])`; tiêu chí đối soát E=0.
- **Sai slot:** `e_slot=observed_slot−target_slot`; tiêu chí được ghi theo từng chiến dịch.
- **SFDR số:** `20 log10(carrier_amplitude/largest_spur_amplitude)` với DC được loại và FFT coherent. SFDR không phải SNR, BER hoặc chỉ số an toàn mật mã.
- **Sai số sine chuẩn hóa:** RMS phần dư so với sine theo phase đã biết, sau fit gain/DC, chia cho độ lớn gain. Chỉ tiêu này không phải sai số audio.
- **Worker elapsed:** thời gian vòng xử lý DMA/worker theo mốc phần mềm; không gồm toàn bộ KEM và publish file, không phải độ trễ microphone–loa.
- **RX progress gap:** khoảng worker quan sát các lần reap RX; chưa phải phép đo dropout của audio được pacing.
- **Chênh lệch theo cặp:** `ΔT_i=T_rekey,i−T_baseline,i`; cần giữ đúng cohort, cấu hình và đơn vị thống kê.

Ngân sách buffer cho một nguồn live có thể viết `B_usable ≥ R_stream·T_stall + B_margin`. Thông lượng trung bình đủ cao chưa bảo đảm không underrun ở mọi thời điểm; hệ thống hiện chưa được kiểm với yêu cầu pacing/deadline đó.

## 7. Quá trình phát triển và các công việc đã thực hiện

| Giai đoạn | Việc đã làm | Kết quả và ý nghĩa |
|---|---|---|
| Kiến trúc và an toàn giao thức | Phân công PS/PL, tách khóa/miền PRF–CTR, xây RX gating | Xác định điều kiện đúng trước khi tích hợp |
| Loopback audio ban đầu | SD, codec, crypto, FIR và output WAV | Tạo đường dữ liệu tham chiếu end-to-end trong miền số |
| Giao thức V3 | Epoch 32 bit, AAD epoch/sequence/slot, pending key, đổi theo slot | Thay cơ chế V2 không còn đáp ứng yêu cầu epoch mới |
| Rekey bất đồng bộ | Chuẩn bị trước trên ARM, PL switch theo target, giữ codec/FIR | Kiểm chuyển khóa khi transfer còn hoạt động |
| DMA SG và streaming | Descriptor, cache/ownership, pool hữu hạn, xử lý tail | Mở rộng từ RAM replay hữu hạn sang file lớn |
| Hardening và ca lỗi | EOF, SD driver fault, DMA halt, MAC negative control | Kiểm đường dừng và không công bố output lỗi |
| Công cụ quan sát | Probe metadata 64 bit, ILA nguồn/đích, checker độc lập | Đọc trực tiếp epoch/slot và kiểm mapping hop–FTW |
| Tái dựng bài báo | RTL/ROM/model và giả thiết công khai | Có baseline đối chứng trên cùng kit |
| Hai chiến dịch DDS | Production 28/12 và chuẩn hóa 10/10 | Định lượng đánh đổi, giảm nhầm lẫn do độ rộng |
| Tổng hợp minh chứng | Backup WAV, raw replay, CSV, nguồn và hash | Cho phép kiểm lại kết luận từ dữ liệu gốc |

Các lỗi công cụ từng gặp gồm generated XDC của PS7 bị thiếu/tham chiếu sai, run cần reset, lỗi GUI Java, giới hạn đường dẫn và metadata ILA lệch độ rộng. Đã dùng project/đường dẫn riêng, tái tạo sản phẩm cần thiết và kiểm probe thực trong netlist/hardware trước capture. Việc sửa công cụ là công việc triển khai; không được coi riêng nó là đóng góp thuật toán.

## 8. Kết quả kiểm chứng toàn luồng audio và xử lý lỗi

### 8.1. File lớn, EOF và buffer hữu hạn

Đã chạy file 2.497.066 mẫu, vượt vùng RAM replay cũ 2.097.152 mẫu; cả baseline và ba rekey đều thành công, hai WAV khớp mô hình và khớp nhau. Các input EOF gồm 4.031, 4.032, 4.033, 4.068, 4.095, 4.096, 4.097 và 8.192 mẫu. Ba ca 4.031/4.032/4.033 kiểm ranh giới tail64: hai ca đầu một block, ca sau hai block. Tổng hồ sơ này có 13 WAV, 10.024.908 mẫu được so, không sai khác [E1].

### 8.2. Ca lỗi và khôi phục

Đã chèn có kiểm soát năm lỗi driver: read, write, sync, close và DMA reap. Đã có thêm thử dừng RX DMA thật để kiểm timeout/abort. Các wrapper được kiểm trước; lỗi trả về từ wrapper không được gọi là thẻ hoặc DMA tự hỏng. Baseline phục hồi sau chuỗi lỗi có WAV khớp mô hình [E1].

Trên bit mới ngày 25/11, cố tình lệch rekey gây 72 lỗi MAC; firmware dừng sạch, báo đóng file và không phát COMPLETE. Đây là negative control xác nhận đường từ chối dữ liệu trong ca đã tạo; không phải phép đo xác suất giả mạo thành công [E2]. Những lần đọc SD trên PC gặp lỗi cũng được giữ receipt; nguyên nhân thẻ/đầu đọc/USB chưa xác định, không quy kết từ việc tháo/cắm lại làm đọc được.

### 8.3. WAV trên cấu hình mới

Ngày 26/11 đã backup và kiểm 16 WAV AR0105–AR0120: mỗi tệp PCM16 mono 48 kHz, đủ 1.248.533 mẫu và E=0 so với mô hình codec/FIR. Bảy tệp thuộc pilot/phục hồi và chín tệp thuộc các lượt trước của bit mới; không coi tất cả là các phiên pilot độc lập [E4].

Baseline sau chiến dịch DDS cuối tạo AR0121, có CRC đọc lại trên board đúng `8c2eec53` nhưng chưa được chuyển về PC để so từng mẫu. Không cộng AR0121 vào 16 WAV đã đối soát PC. Trạng thái board dừng sạch và COM3 đã nhả là trạng thái được ghi tại cuối phép đo 26/11, không phải xác nhận kết nối trực tiếp ngày 29/11 [E7].

Demo nghiệm thu ngày 29/11 chạy baseline → ba rekey → baseline phục hồi: AR0122/123/124 đều PASS, tổng 117.120 frame, không lỗi MAC, CRC/model đúng; ba target/quan sát phần mềm là 74/74, 90/90 và 106/106. Baseline cuối AR0124 dừng sạch, COM3 nhả. Giữ cả attempt lỗi JTAG trước nạp và baseline worker 3,708 s; không nhận speedup hoặc cohort hiệu năng mới. WAV mới chỉ kiểm CRC/model, chưa so mẫu PC [E9].

## 9. Kết quả hopping và đổi khóa

### 9.1. Quan sát trực tiếp hai miền clock

| Chỉ tiêu | Fixture công khai | Phiên vận hành KEM |
|---|---:|---:|
| Event nguồn / đích | 1.024 / 1.024 | 1.024 / 1.024 |
| Kênh xuất hiện | 64 | 64 |
| Epoch đọc từ probe | 1, 2, 3, 4 | 1, 2, 3, 4 |
| Target / observed rekey | 54/54, 70/70, 86/86 | 65/65, 81/81, 97/97 |
| Dwell nguồn | 200.000 cycle | 200.000 cycle |
| Variation CDC tương đối lớn nhất | 0 cycle đích | 0 cycle đích |
| Lỗi MAC | 0 | 0 |

Fixture công khai được đối chiếu HKDF/AES-PRF độc lập trên PC. Phiên vận hành kiểm metadata, chuỗi hop–FTW và CDC mà không xuất khóa bí mật để tính lại trên PC. Với clock nguồn 20 MHz, dwell tương ứng 10 ms, tức 100 hop/s danh định. Gốc timestamp hai miền khác nhau nên variation 0 không có nghĩa độ trễ CDC bằng 0 ns [E3].

Mỗi capture trải khoảng 10,23 s danh định, trong khi worker audio chạy khoảng 2,84–2,86 s. Một phần capture tiếp tục sau DMA; chỉ các điểm rekey có metadata và busy xác nhận mới được dùng làm bằng chứng in-flight.

### 9.2. Pilot ba cặp trên bit mới

| Cặp | Baseline worker (µs) | Ba rekey worker (µs) | Chênh lệch R−B (µs) |
|---|---:|---:|---:|
| 1 | 2.847.916 | 2.839.737 | −8.179 |
| 2 | 2.845.543 | 2.839.899 | −5.644 |
| 3 | 2.839.775 | 2.839.781 | +6 |

Sáu lượt chính đều thành công, chín rekey đúng target với e_slot=0, mỗi lượt có 39.040 frame và không lỗi MAC. Median worker baseline/rekey là 2,845543/2,839781 s; median chênh lệch theo cặp là −5.644 µs. Pilot n=3 chỉ mô tả hành vi trong các lượt đo; không kết luận rekey làm nhanh hệ thống hoặc tạo CI từ hàng triệu mẫu tương quan [E4].

KEM cục bộ mất 5.526–5.530 µs, KDF khởi tạo 200–201 µs. Thời gian wait rekey 152.461–165.028 µs có chứa phần chờ lịch target cách nhau 16 slot, không phải thời gian tính khóa thuần. Khoảng RX progress cực đại/lượt là 16.328–41.396 µs ở baseline và 11.445–23.351 µs ở rekey; chưa chuyển các khoảng đó thành kết luận mất tiếng.

### 9.3. Bộ 30 cặp bổ trợ ngày 19/11

Bộ cũ có 60 lượt chính thành công, 2.342.400 frame và không lỗi MAC thông thường; 90 rekey có e_slot trong 0..1 theo tiêu chí runner. Có một lỗi mount SD giữa hai cohort và một lượt rekey kéo dài 3,441428 s; cả hai được giữ trong hồ sơ. Median worker baseline/rekey là 2,8399355/2,8398895 s; mean chênh lệch theo cặp khoảng +17.057,2 µs, còn median −5,5 µs, cho thấy cần giữ cả điểm chậm thay vì chỉ trình bày median [E8].

Bit cũ khác bit pilot mới; không gộp thành n=33 cặp cùng cấu hình. Hồ sơ cũ báo 63 WAV được so mô hình; không cộng số này với các bộ khác để tuyên bố tổng số phiên độc lập khi chưa loại trùng.

## 10. Tái dựng nghiên cứu và đối chứng DDS

### 10.1. Công trình được chọn và cách tái dựng

Bài chính là *FPGA Implementation of a BPSK Modulator with Frequency Hopping* của Beritelli và cộng sự, ICYRIME 2021, proceedings CEUR-WS 3118 xuất bản 2022 [1]. Bài phù hợp vì cùng Zynq-7020 và trực tiếp liên quan BPSK/DDS. Bài báo nêu 13 LUT, 31 FF và 0,5 BRAM; các số gốc không dùng làm mẫu số để nhận cải tiến vì điều kiện tool và ranh giới khác. Chưa tìm thấy RTL tác giả trong các nguồn đã kiểm.

Bản dựng giữ pha 10 bit, ROM 1.024×10 bit và dịch pha BPSK 0/512. Quantizer, biểu diễn unsigned, reset, pipeline và stimulus được khai báo là lựa chọn tái dựng. Đã kiểm 12.288 mẫu thực, không sai so mô hình đã khai báo; chưa gọi đó là bit-exact với RTL tác giả [E5].

### 10.2. Thiết kế hai phép so

- **Thử A:** lõi tái dựng P10/W10 và DDS production P28/W12 chạy cùng clock, cùng tần số danh định với u28=u10×2^18; bốn cửa sổ, tổng 16.384 cặp.
- **Thử B:** lõi tái dựng và IP chuẩn hóa cùng P10/W10; tám cửa sổ, tổng 32.768 cặp; hai sweep đủ 1.024 TW và ba tone lặp hai lần.
- Cả hai giữ SEL=0 khi so sóng mang. Thử B khóa Noise_Shaping=None và kiểm mẫu IP theo golden trích từ simulation vendor thật; simulation tiền kiểm có 599.934 mẫu.
- Thử cùng độ rộng vẫn khác representation, rounding, amplitude, phase-output và pipeline. Các cửa sổ lặp stimulus xác định không phải các phiên ngẫu nhiên độc lập.

### 10.3. Kết quả tài nguyên và phổ số

| Chỉ tiêu | Lõi tái dựng | IP chuẩn hóa | IP production |
|---|---:|---:|---:|
| Pha / mẫu hữu ích | 10 / 10 bit | 10 / 10 bit | 28 / 12 bit |
| LUT | 11 | 11 | 66 |
| FF | 10 | 43 | 202 |
| BRAM tile | 0,5 | 0,5 | 0,5 |
| DSP | 0 | 0 | 0 |
| SFDR số tại TW10=73 | 76,642 dBc | 75,533 dBc | 90,217 dBc |
| Bước tần số tính theo 200 MHz | 195.312,5 Hz | 195.312,5 Hz | 0,745058 Hz |

Số tài nguyên lấy theo hierarchy trong run đã route, không bao clock chung/ILA/harness; 1 RAMB18 tương đương 0,5 BRAM tile. Thử A ghi nhận paper đúng từng bit, phase IP đúng theo lag đã khóa, RMS IP chuẩn hóa khoảng 0,000540–0,000563; không nhận mẫu sine production bit-exact với một ROM lý tưởng khác IP [E6].

Thử B có paper, phase IP và mẫu IP đều không sai theo mô hình tương ứng. Tại TW53/73/151, tần số danh định lần lượt 10,3515625/14,2578125/29,4921875 MHz; cả ba cho SFDR paper 76,642 và IP chuẩn hóa 75,533 dBc với FFT coherent 4.096 mẫu. RMS IP chuẩn hóa khoảng 0,002246–0,002268 [E7].

Ba TW lẻ đều nguyên tố cùng nhau với 1.024, nên đi qua cùng 1.024 pha theo thứ tự hoán vị. Với lookup tĩnh, phổ chỉ hoán vị bin: đây là ba tần số nhưng một lớp độ phủ pha, không phải ba phép thử phổ độc lập. `TW28=TW10<<18` giữ 18 bit pha thấp bằng 0 trong fixture; SFDR này không đánh giá FTW28 ngoài lưới chung. Bước FTW 0,745058 Hz là số tính từ cấu hình, không phải nguyên nhân đã chứng minh của SFDR tốt hơn. E3 có capture waveform ngoài lưới tại FTW19813092, nhưng chưa có phép đo SFDR coherent của tone đó [E9].

### 10.4. Ý nghĩa và giới hạn đối chứng

Production 28/12 dùng thêm 55 LUT và 192 FF so với lõi tái dựng, đổi lại có bước tần số mịn hơn và SFDR cao hơn khoảng 13,575 dB tại tone chung đã đo. Khi chuẩn hóa về 10/10, hai lõi bằng LUT/BRAM; IP dùng thêm 33 FF và SFDR thấp hơn khoảng 1,109 dB ở các tone thử. Như vậy dữ liệu không hỗ trợ nhận xét đơn giản rằng IP luôn tốt hơn hoặc lõi tự dựng luôn kém hơn.

Chênh lệch production không được quy hoàn toàn cho kiến trúc vì khác độ rộng/noise shaping; chênh lệch matched cũng còn rounding, biên độ và phase-output/pipeline. PG141 cung cấp bối cảnh tham số DDS [2], còn cấu hình thực nghiệm được xác định bằng artifact Vivado 2020.2. Không có số production ở TW53/151 nên không điền các ô đó bằng mô phỏng hoặc suy từ TW73.

## 11. Tài nguyên hệ thống, timing và công cụ quan sát

| Phạm vi đo | LUT | FF | BRAM tile | DSP |
|---|---:|---:|---:|---:|
| Toàn baseline SG đã trích ngày 19/11, gồm debug | 18.698 | 23.971 | 9,5 | 31 |
| Tỷ lệ trên xc7z020 theo hồ sơ đó | 35,15% | 22,53% | 6,79% | 14,09% |
| AES engine hop_core trên bit production mới | 2.227 | 1.693 | 0 | 0 |

Bảng toàn thiết kế là snapshot baseline cũ, không phải tổng tài nguyên mới được đo cho bit 046b2e… có observer. Engine PRF là scope riêng, không gồm scheduler/CDC/HKDF; không cộng tùy ý với bảng DDS để tạo tổng của một build khác. Chưa có ablation PRF-off tương đương nên số này chưa phải chi phí nhân quả khi bật/tắt hopping.

Baseline SG cũ có WNS +0,133571 ns/WHS +0,017349 ns; run matched lưu +0,230007/+0,019581 ns. Không gán các số đó cho bit production. Ngày 29/11 đã mở đúng routed checkpoint và re-export bit: payload cấu hình khớp hoàn toàn bit `046b2e…` đã đo. STA của checkpoint đạt setup +0,150 ns/hold +0,011 ns; DRC không có Error/Critical Warning, CDC không có mục Critical [E9].

Coverage vẫn có 96 no_clock/192 internal-unconstrained thuộc RO-TRNG, một input DAC_SDO và 17 output DAC thiếu delay. Có 79 DRC Warning/22 Advisory và 160 CDC Warning được giữ, phân loại và không suppress; CDC-6/15 thuộc các cặp clock debug-hub. Đây là xác nhận timing đường digital có constraint, chưa phải closure đầy đủ của RO/analog IO, đánh giá Fmax hoặc chứng nhận entropy [E9].

ILA được kiểm độ rộng thực 64/64/1 trong fixture DDS và metadata epoch/slot 64 bit của hopping. Checker kiểm counter, valid, reserved bits, phase, tag alignment và lịch capture. Có test chèn lỗi để kiểm checker phát hiện sai mẫu/metadata, thay vì chỉ viết một bộ đọc luôn chấp nhận dữ liệu.

## 12. Đánh đổi và các giới hạn đã xác định

| Quyết định | Giá trị đạt được | Chi phí hoặc giới hạn |
|---|---|---|
| PS quản lý, PL xử lý luồng | Phối hợp file/khóa với phần cứng song song | Driver, AXI, cache, CDC và lỗi trạng thái |
| ADPCM 4 bit | Giảm payload từ 16 xuống 4 bit/mẫu | Mất dữ liệu; chưa định lượng chất lượng nghe |
| Payload 16 byte, tag 16 byte | Frame nhỏ, RX có thể kiểm trước release | Overhead header/tag lớn; cần buffer nội bộ |
| Rekey hai bank | Giữ frame nhất quán qua target | Staging, timeout và xác nhận hai phía |
| PRF có khóa | Chuỗi kênh gắn session/epoch/slot | AES engine và quản lý khóa; chưa đo riêng power/overhead |
| DDS P28/W12 | Lưới tần số mịn, phổ số tốt ở tone đã thử | Thêm LUT/FF so baseline nhỏ |
| SG streaming | File lớn với pool hữu hạn | SD stall, descriptor/cache ownership |
| Quan sát ILA | Có chứng cứ bên trong FPGA | Tăng resource và ảnh hưởng place/route |

Các giới hạn chung là một kit, một đường loopback và số fixture hữu hạn; KEM chưa thành giao thức peer; TRNG chưa được chứng nhận entropy; HKDF theo epoch chưa tạo PFS; chưa có đo công suất/energy per bit, BER qua RF, đồng bộ hai nút hoặc audio live. Các kết quả không dùng để nhận khả năng chống nhiễu, LPI/LPD hoặc phù hợp một chuẩn vô tuyến quân sự.

## 13. Đóng góp của đồ án và những gì kế thừa

**C1 — Triển khai và kiểm chứng phối hợp hệ thống.** Đã nối đường audio, AES-CCM/RX gating, khóa theo epoch, rekey theo slot và DMA SG trên ZC702; xây điều kiện công bố file và dừng lỗi. Minh chứng là UART, ILA, negative control, EOF và WAV, thay vì chỉ có sơ đồ khối hoặc mô phỏng riêng lẻ.

**C2 — Tái dựng và đánh giá thành phần trên cùng nền tảng.** Đã dựng lõi tham chiếu theo bài báo với giả thiết rõ ràng; đo đồng thời với DDS hệ thống; bổ sung đối chứng cùng độ rộng để tránh gán lợi ích cấu hình thành lợi ích kiến trúc. Kết quả có cả trường hợp production tốt hơn phổ số và matched không tốt hơn ở các tone đã thử.

**C3 — Bộ minh chứng có khả năng kiểm lại.** Có nguồn, model độc lập, test chèn lỗi, raw capture/UART, CSV, WAV backup, receipt phục hồi và hash. Giữ riêng simulation, fixture công khai, phiên production và từng cohort; giữ cả attempt lỗi và điểm đo chậm.

AES, CCM, HKDF, ML-KEM, ADPCM và DDS Compiler là các giải pháp đã có; không nhận là thuật toán mới của đồ án. Tính mới học thuật của toàn kiến trúc cần đối chiếu thêm với nghiên cứu liên quan và xác nhận của người hướng dẫn. Cách phát biểu phù hợp hiện tại là đóng góp triển khai, thực nghiệm và đánh giá đánh đổi trên một hệ thống tích hợp.

## 14. Mức hoàn thành và công việc còn lại

| Đầu việc | Trạng thái tại mốc số liệu sử dụng |
|---|---|
| Hệ thống số SD–codec–CCM–RX–FIR–SD | Đã triển khai và kiểm chứng trong các cấu hình nêu trên |
| Rekey/hopping có quan sát epoch/slot | Đã có dữ liệu board |
| Tái dựng một bài báo và hai đối chứng DDS | Đã thu đủ bộ số liệu đã định |
| Báo cáo kỹ thuật và flowchart | Đã có bản thảo, sơ đồ và báo cáo tổng hợp này |
| Biểu đồ số liệu cho bản cuối | Có dữ liệu; cần chọn và hoàn thiện bộ biểu đồ thống nhất |
| Slide, kịch bản demo và rà kết luận | Còn cần hoàn thiện trước bảo vệ |
| Đo PRF-off/replay nhân quả | Tùy chọn, chỉ cần nếu muốn kết luận overhead riêng |
| RF/audio live/bài báo thứ hai | Chưa triển khai thêm; không bắt buộc theo phạm vi hiện tại |

Thứ tự tiếp theo là: (1) chọn biểu đồ phổ và resource từ CSV thật, đồ thị worker theo cặp/cohort, sơ đồ rekey theo slot; (2) rà mọi nhận xét với nguồn và phân loại đo/tính/mô phỏng; (3) chốt đóng góp/giới hạn với người hướng dẫn; (4) hoàn thiện slide và demo baseline–rekey–kiểm kết quả; (5) đóng gói quy trình build/nạp/chạy cùng nguồn và dữ liệu. Không cần mở thêm thuật toán chỉ để tăng số lượng chức năng.

## 15. Dữ liệu và cách tra cứu minh chứng

| Mã | Hồ sơ gốc | Nội dung chính |
|---|---|---|
| E1 | Priority validation 19/11 (`reports/priority_validation_20261119/REPORT.md`) | File lớn/EOF, 13 WAV, lỗi driver/DMA, resource baseline |
| E2 | New image 25/11 (`reports/new_image_board_20261125_231625/REPORT.md`) | Bit mới, baseline/rekey/negative control và phục hồi |
| E3 | Hop capture 25/11 (`reports/hop_capture_20261125_233119/REPORT.md`) | PRF/epoch/slot, 1.024 event nguồn và đích mỗi lượt |
| E4 | Pilot và WAV 26/11 (`reports/integration_pilot_20261126/REPORT.md`) | Ba cặp, 16 WAV, engine PRF, số liệu worker |
| E5 | Paper BPSK board (`reports/paper_bpsk_board_20261126/REPORT.md`) | Tái dựng và kiểm lại 12.288 mẫu |
| E6 | DDS production đối chứng (`reports/dds_paired_board_20261126/REPORT.md`) | 16.384 cặp, P10/W10 so P28/W12 |
| E7 | DDS matched board (`reports/dds_matched_board_20261126/REPORT.md`) | 32.768 cặp, cùng P10/W10, baseline AR0121 |
| E8 | 30 cặp 19/11 (`reports/integration_measurement_20261119_resume/REPORT.md`) | Hai cohort, 60 lượt chính, mount failure và thống kê |
| E9 | [Kiểm chứng cuối 29/11](reports/final_validation_20261129/README.md) | Timing đúng bit/payload, CCM KAT, phạm vi DDS/rekey, host receipt và demo cuối |

Để kiểm lại một kết luận, mở báo cáo tương ứng rồi tra receipt/analysis và raw data được chỉ trong đó. Ví dụ số DDS matched có summary (`reports/dds_matched_board_20261126/summary.json`), CSV resource (`reports/dds_matched_board_20261126/comparison_resources.csv`), CSV tone (`reports/dds_matched_board_20261126/comparison_tones.csv`), raw replay (`reports/dds_matched_board_20261126/raw_replay.json`) và manifest hash 49 tệp (`reports/dds_matched_board_20261126/artifact_hashes.json`). Hồ sơ pilot có manifest dữ liệu đã chốt (`reports/integration_pilot_20261126/sealed_file_hashes.json`); không sửa raw evidence để khớp bản thảo.

Bit production dùng cho pilot có SHA-256 `046b2ea1632202718acf1f06eee7cac03d1f332323aeab10f9fb0cc2c06ff42d`; bit fixture matched là `c93dddce4187fd02503a2f784f75a53a97a8019a7e6ced83f0ceb0f486992da2`. Các hash định danh cấu hình thực nghiệm, không phải chứng nhận an toàn. Khi tái lập cần kiểm đúng artifact và phiên khóa mới; không dùng lại session/nonce của lần đo cũ.

## 16. Tài liệu tham khảo

[1] F. Beritelli, G. Capizzi, C. Rametta, C. Napoli, “FPGA Implementation of a BPSK Modulator with Frequency Hopping,” ICYRIME 2021, CEUR-WS Vol. 3118, 2022, tr. 40–44. [Bài báo](https://ceur-ws.org/Vol-3118/p06.pdf).

[2] AMD, *DDS Compiler LogiCORE IP Product Guide, PG141*, phần Hardware Parameters. [Tài liệu chính thức](https://docs.amd.com/r/en-US/pg141-dds-compiler/Hardware-Parameters). Trang trực tuyến được đối chiếu ngày 29/11/2026; không dùng phiên bản tài liệu web mới để thay artifact cấu hình Vivado 2020.2 của thực nghiệm.

[3] M. Dworkin, NIST SP 800-38C, *Recommendation for Block Cipher Modes of Operation: The CCM Mode for Authentication and Confidentiality*, 2004, cập nhật 2007. [NIST](https://csrc.nist.gov/pubs/sp/800/38/c/upd1/final).

[4] H. Krawczyk, P. Eronen, RFC 5869, *HMAC-based Extract-and-Expand Key Derivation Function (HKDF)*, 2010. [RFC Editor](https://www.rfc-editor.org/rfc/rfc5869).

[5] NIST, FIPS 203, *Module-Lattice-Based Key-Encapsulation Mechanism Standard*, 2024. [NIST](https://csrc.nist.gov/pubs/fips/203/final).

Các tài liệu chuẩn là cơ sở mô tả thuật toán; bằng chứng về triển khai cụ thể của đồ án nằm ở E1–E8. Báo cáo này không biến việc viện dẫn chuẩn thành tuyên bố đã được kiểm định hoặc chứng nhận.

## Phụ lục A. Thanh ghi V3 và điều kiện chuyển trạng thái

Bảng này theo đặc tả V3. Không dùng bảng thanh ghi V2 ngày 15/10 để cấu hình V3. Base address phải lấy từ XSA/HWH và BSP đúng bundle, không đoán từ tên IP.

| Offset | Đọc | Ghi |
|---|---|---|
| 0x00 | ID 0x53454333, SEC3 | Không chấp nhận |
| 0x04 | Status | INIT=1, ARM=2, CLEAR=4 |
| 0x08 | Active epoch | Không chấp nhận |
| 0x0c | TX current slot / RX last authenticated slot | TX hop period / RX pending timeout |
| 0x10–0x1c | Không đọc lại khóa | Pending encryption key, word0 là LSB |
| 0x20–0x2c | TX không đọc khóa; RX có counter | Pending hop key trên TX |
| 0x30, 0x34 | Không đọc session | Pending session low/high |
| 0x38 | Pending epoch | Pending epoch |
| 0x3c | Pending target slot | Pending target slot |

Status gồm valid bit0, armed/pending bit1, exhausted/fatal bit2, RX-seen-sequence bit3 và busy bit4. RX đọc 0x20/0x24/0x28/0x2c trả auth_ok/auth_error/last_seq/pending_age. Không suy có thể đọc lại khóa từ việc cùng offset có chức năng ghi. AXI-Lite có kênh đọc và chỉ chấp nhận full-word WSTRB khi ghi cấu hình theo đặc tả.

INIT chỉ khi chưa có phiên và staging đầy đủ, epoch đầu 1. ARM yêu cầu epoch tăng đúng một, session không đổi, target tương lai và staging bất biến khi armed. RTL yêu cầu target TX cách tối thiểu hai slot; driver có guard lớn hơn, mô tả V3 là ít nhất tám slot sau staging. Target cách nhau 16 slot trong thực nghiệm không thay thế các guard này.

TX chốt key/header từng frame; timer slot chạy độc lập. RX đòi sequence lớn hơn sequence cuối đã xác thực kể cả qua epoch. Timeout pending trước promote phải đóng phiên; CLEAR là abort, không phải bước rekey bình thường. Hết miền sequence/epoch phải dừng. Xóa bank/buffer và key schedule cần được đối chiếu RTL, không coi một lệnh clear là xóa tức thời mọi trạng thái vật lý.

Nguồn mô tả: `docs/features/rekey-v3.md`, `rtl/rekey_v3_axi.v`, `rtl/aes_ccm_stream_wrapper_v3.v`, `rtl/loopback_rx_wrapper_v3.v`, `firmware/src/rekey_v3_hw.c`. Đây là hợp đồng tóm tắt, chưa phải review độc lập từng dòng ngày 29/11.

## Phụ lục B. Bản đồ mã nguồn và công cụ

Đường dẫn tính từ `D:/XilinxProjects/project_3`. Tên file không tự bảo đảm file thuộc build đã đo; cần source hash và danh sách compile. Các đường dẫn sau đã được kiểm tồn tại ở thời điểm tổng hợp, nhưng chưa review lại toàn bộ nội dung.

| Phân hệ | File hoặc nhóm file | Trách nhiệm cần rà |
|---|---|---|
| AXI V3 | `rtl/rekey_v3_axi.v` | Handshake, quyền truy cập, WSTRB, staging |
| TX | `rtl/aes_ccm_stream_wrapper_v3.v` | CCM, frame latch, sequence, PRF, epoch/slot, switch |
| RX | `rtl/loopback_rx_wrapper_v3.v` | Buffer, tag/replay, release, pending/promote, timeout |
| TRNG | `rtl/security_trng_axi.v` | RO, sampling, giao diện/reset và điều kiện vận hành |
| Observer | `rtl/hop_test_observer.v` | Event, metadata, timestamp và overflow |
| Hopper/CDC | `project_3.srcs/sources_1/new/prf_hopper_top.v` | Đồng bộ bus và channel–FTW |
| BPSK | `project_3.srcs/sources_1/new/bpsk_mapper.v` | MSB trước, AXI stall, word đang phát và idle-zero |
| Session/KDF | `firmware/src/rekey_v3_session.c` / `firmware/include/rekey_v3_session.h` | Nhãn vai trò/direction/session/epoch, staging, clear |
| Driver crypto | `firmware/src/rekey_v3_hw.c` / `firmware/include/rekey_v3_hw.h` | RX arm trước TX, MMIO, deadline, ack, abort |
| Scheduler | `firmware/src/rekey_async.c` / `firmware/include/rekey_async.h` | Target cố định, poll, overflow, timeout và DMA kết thúc |
| DMA/audio SG | `firmware/src/rekey_sg_dma.c`, `firmware/src/rekey_sg_audio.c` | Ghép scheduler, descriptor và accounting/padding |
| SD worker | `firmware/src/sd_stream_worker.c` / `firmware/include/sd_stream_worker.h` | Streaming, EOF/tail, lỗi, sync/close/publish |
| Ownership | `firmware/src/sg_ownership.c` / `firmware/include/sg_ownership.h` | Reserve/commit/complete, duplicate/stale/reuse |
| Adapter DMA | `firmware/src/sg_xilinx.c` / `firmware/include/sg_xilinx.h` | SG/GIC, IRQ, cache, status/length, quiesce |
| File/audio | `firmware/src/audio_ram_file.c` / `firmware/include/audio_ram_file.h`, `firmware/src/audio_sd_loopback.c` / `firmware/include/audio_sd_loopback.h` | WAV, trim/CRC và các mode tương ứng |
| App | `firmware/src/rekey_v3_main.c`, `firmware/src/rekey_v3_audio.c` / `firmware/include/rekey_v3_audio.h` | Khởi tạo, mode và phối hợp crypto/audio |
| Cấu hình | `board_config.h`, `api.h`, `firmware/include/security_board_profile.h` | Board/profile, API và policy phòng thí nghiệm |
| Tái dựng | `research/paper_bpsk/` | RTL/ROM, model, fixture, giả thiết và checker |
| DDS matched | `research/dds_matched/` | Harness, vendor simulation, capture/checker, export/restore |
| Board runner | `scripts/run_streaming_hardened.py` | Guard artifact, phiên mới, parser/log và lỗi |

Các phụ thuộc AES, codec, KEM, SHA/HMAC/DRBG và IP phải xác định từ compile list/build manifest. README không chứa mã thư viện và chưa xác minh toàn bộ phụ thuộc. Không đoán vị trí lõi AES từ đường dẫn trong tài liệu cũ. `mlkem_src/` thuộc giới hạn đọc của AGENTS.md hiện tại; reviewer phải ghi phần không truy cập, không nhận đã audit thư viện.

Các đặc tả hiện hành cần đối chiếu là `docs/features/rekey-v3.md`, `streaming-rekey.md`, `sd-multibuffer.md`, `hop-prf.md`, `duc-chain.md`, `paper-bpsk.md`, `dds-matched.md`, `integration-measurement.md`; các tên rút gọn cùng thuộc `docs/features/`. `key-mgmt.md`, `pqc-kem.md`, `stream-cipher.md`, `loopback-dma.md` và `docs/interfaces/regmap.md` có nội dung lịch sử, phải kiểm phiên bản trước sử dụng.

## Phụ lục C. Phạm vi kiểm thử và cách kiểm lại

| Nhóm | Entry point | Phạm vi theo hồ sơ | Không được suy thành |
|---|---|---|---|
| Session/KDF | `tests/test_rekey_v3_session.py` | HKDF/model, staging, overflow, lỗi/clear | Chứng nhận mật mã hoặc PFS |
| MMIO | `tests/test_rekey_v3_hw.py` | Thứ tự arm, endian, ack, guard/abort bằng mock | Timing bus thực ở mọi tải |
| TX/RX/AXI | `tests/run_rekey_v3.py` | CCM/PRF, tag/header/key lỗi, replay, stall, timeout | Kiểm kênh RF hoặc tấn công vật lý |
| RTL loopback | Runner V3, unit loopback | 4.096 symbol, 128 frame, ba rekey; carry 255→256 bằng trạng thái đầu tăng tốc | Chạy đủ 256 epoch trên board hoặc đầy đủ audio/FIR |
| Scheduler | `tests/test_rekey_async.py` | Deadline, poll, overflow và xác nhận hai phía | Worst-case latency trên mọi thẻ SD |
| Ownership | `tests/test_sg_ownership.py` | Lifecycle, length, duplicate/reuse | Cache thực chỉ nhờ mock |
| Adapter/SG | `tests/test_sg_xilinx.py`, `tests/test_rekey_sg_dma.py` | Descriptor/cache/IRQ qua model và ghép driver | Mọi lỗi bus hoặc DMA tự hỏng |
| SD worker | `tests/test_sd_stream_worker.py` | Accounting/EOF, lỗi và điều kiện dừng | Audio live hoặc độ bền thẻ lâu dài |
| Hop metadata | `tests/test_hop_v3_observed.py` | Reset/abort và metadata đúng event | CDC delay tuyệt đối bằng 0 |
| DDS checker | `research/dds_matched/test_capture.py` | Bốn mode, tám nhóm lỗi chủ động trước đo | Mọi TW có cùng SFDR |
| Board | E1–E8 trong phần 15 | Receipt, UART/ILA, WAV và model | Chứng minh hình thức mọi trạng thái/input |

Các entry point phản ánh hồ sơ đã có; không khẳng định tất cả test được chạy lại ngày biên soạn. Khi review nguồn mới, lưu kết quả vào thư mục mới, ghi hash/tool/input và PASS/FAIL thực tế; không ghi đè checkpoint cũ. Các lệnh host gợi ý:

E9 có receipt host gắn source manifest của working tree mới, tách kết quả chức năng và LOC; base commit cũ không đại diện cho các test mới. Có riêng receipt RTL KAT và board demo, không gọi host PASS là board PASS. Danh sách nguồn/hash và dữ liệu còn local nằm trong gói bàn giao.

```powershell
Set-Location D:/XilinxProjects/project_3
python tests/test_rekey_v3_session.py
python tests/test_rekey_v3_hw.py
python tests/test_rekey_async.py
python tests/test_sg_ownership.py
python tests/test_sd_stream_worker.py
python research/dds_matched/test_capture.py
```

Kiểm dependency và tác dụng phụ trước khi chạy; danh sách lệnh không phải receipt lần chạy mới. Mô phỏng RTL cần đúng simulator/tool. Phân tích raw capture bằng checker/script và xem kết quả tổng hợp, không đưa toàn bộ dump ILA hoặc log/rpt Vivado vào ngữ cảnh AI.

## Phụ lục D. Tái lập và phân biệt phiên bản

Quy trình tái lập bắt đầu bằng khóa câu hỏi, fixture và protocol; kiểm bundle/manifest, bit nhúng XSA khớp bit nạp, BSP/driver và SG metadata. Kiểm public fixture/model trước, thu đúng lịch, giữ mọi attempt, phân tích độc lập rồi phục hồi baseline. Mỗi lượt production dùng KEM/session mới. Không cố định khóa hoặc xuất khóa bí mật chỉ để tạo hai chuỗi thử giống nhau.

Máy 8 GB chạy một tác vụ nặng; quy ước build mới jobs=1/maxThreads=1, người dùng tự build Vivado. Không nới clock hoặc thêm false-path để đạt timing. Không tự chạy lại vì tài liệu cũ còn pending. Nếu kiểm STA, dùng đúng run và giữ giới hạn RO/I/O/unconstrained trong kết luận.

Hồ sơ bổ sung theo nhu cầu review gồm: nguồn và dependency đúng hash; manifest/BSP/compile list/tool; resource/timing/DRC tổng hợp; raw UART/capture/checker/protocol; input/output WAV và model/PC comparison; bit/XSA/LTX/ELF nếu cần kiểm pairing hoặc chạy lại. Cache/generated project không thay được danh sách phụ thuộc rõ ràng.

Phân biệt ba tầng: README là mô tả/kết luận; JSON/CSV/receipt là kết quả máy đọc; nguồn/model/raw data mới cho phép kiểm độc lập. Hash khớp xác nhận tệp không đổi so manifest, không tự chứng minh thuật toán đúng. Dữ liệu chỉ được nêu đường dẫn nhưng chưa upload vẫn chưa có trong đầu vào của AI.

Giữ riêng V2/V3, Simple/SG, baseline ac8277…/production 046b2e…, fixture paired 44a697…/matched c93ddd…, simulation 599.934 mẫu/board 32.768 cặp và public master/KEM thật. Report ngày 25/11 ghi chưa so PC phải đọc cùng comparison ngày 26/11; riêng AR0121 vẫn chưa có so mẫu PC trong bộ này.
