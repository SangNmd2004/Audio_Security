# Loopback WAV về thẻ SD qua các lần đổi khóa

> **Đã xác nhận trên ZC702:** 1248533 mẫu/48000 Hz, 38 lần đổi khóa, model khớp
> toàn bộ mẫu và baseline không đổi khóa giống nhau. Hồ sơ đóng gói và SHA256:
> [SD_AUDIO_PASS_BASELINE.md](SD_AUDIO_PASS_BASELINE.md). Những đoạn "chưa xác
> nhận trên bo" bên dưới mô tả giai đoạn chuẩn bị trước mốc PASS này.

Mục tiêu đã thống nhất: giữ ADPCM; đủ mẫu, đúng thứ tự, không mất đoạn vì tạm
dừng đổi khóa, và giữ thời lượng WAV. PCM sau ADPCM có sai số codec, không yêu
cầu giống PCM đầu vào từng bit.

## Những khác biệt đã xử lý

- Firmware `vitis_main_custom_board.c` trước đây chỉ phát tone và xem DMA;
  chưa lưu WAV xuống SD. Firmware SD cũ `vitis_main.c` dùng giao thức khóa cũ,
  thêm 1024 mẫu TX dư và chưa kiểm tra đầy đủ việc ghi file.
- `tb_aes_file_loopback.v` bỏ qua FIR, chưa nối `s_axis_tlast` của RX CCM v2,
  dùng cách commit khóa cũ và kết thúc sau thời gian cố định. File nghe được
  từ testbench đó chưa chứng minh DMA/FIR/SD trên bo nhận đủ mẫu.
- Decoder 1.0 mất hai output ở cuối stream hữu hạn. Bản 1.1 sửa số mẫu; bản
  **1.2** bổ sung sign extension: symbol `0xf` của codec là **−1**, không phải +15.
  RX vẫn chỉ nhả symbol sau khi MAC hợp lệ.
- Hệ số chuyển từ FIR về PCM được kiểm chứng bằng FIR IP thật và mô hình số
  nguyên độc lập: **chia 16**, không dùng phép nhân 8 trong firmware SD cũ.
  Coefficients thực là vector ×4, tổng 131072; output truncate 18 LSB.
  Cách tính bit growth/truncation theo [AMD PG149](https://docs.amd.com/r/en-US/pg149-fir-compiler/Output-Width-and-Bit-Growth).

## Luồng SD mới

Menu **S** đọc `0:/input.wav`, WAV **PCM16 mono**; từ chối định dạng khác thay
vì tự bỏ kênh. File đang có trong dự án `Measure/input.wav` là mono 48 kHz,
1.248.533 mẫu, phù hợp. Tần số lấy mẫu được đọc từ WAV và giữ nguyên.

Mỗi khối tối đa 32768 mẫu, là bội số của 32 symbol/CCM payload:

1. Đọc đúng phần PCM tiếp theo, chuẩn bị S2MM trước MM2S.
2. Đợi **cả hai** DMA có Idle + IOC, không error và S2MM actual length đúng.
3. Chuyển PCM và ghi file tạm; kiểm tra số byte ghi, `f_sync` mỗi khối.
4. Chỉ sau khi khối đã nhận đủ mới cài khóa RX rồi TX. Không reset ADPCM/FIR,
   không thêm zero ở ranh giới đổi khóa, không đọc bỏ mẫu trong lúc chờ KEM/SD.
5. Tiếp tục khối kế tiếp. Thời gian xử lý trên bo có thể dài hơn thời lượng audio;
   khoảng chờ không được chèn vào file WAV.

Chỉ cuối toàn bộ file mới thêm 64 mẫu để xả lịch sử codec/FIR và căn block32.
Bỏ trễ đầu 28 mẫu (decoder3 + group delay FIR25), rồi lưu đúng số mẫu gốc.
Không coi latency tính bằng chu kỳ clock là số mẫu padding giữa các khối.

Sau khi đủ dữ liệu, sửa WAV header, sync/close, mở đọc lại để kiểm tra header,
kích thước và CRC32. Chỉ khi đạt mới rename `LBnnnn.TMP` thành `LBnnnn.WAV`.
Chọn tên chưa tồn tại; không ghi đè file cũ. DMA/MAC làm thiếu mẫu, timeout,
rekey thất bại, đọc/ghi thiếu hoặc readback sai đều báo FAIL; không công bố WAV
hoàn tất. CRC32 kiểm tra lưu trữ, không thay thế CCM/MAC.

Menu **B** chạy cùng luồng file nhưng không đổi khóa để lấy baseline. Mỗi lần B/S
phải bắt đầu với PL vừa được nạp lại: FIR không có reset phần mềm; codec có
lịch sử thích nghi. Chỉ restart ELF không đủ để bảo đảm trạng thái PL sạch.
Firmware từ chối S/B sau khi đường audio đã được sử dụng trong lần chạy đó.

## Kiểm chứng đã thực hiện trên máy tính

| Kiểm chứng | Kết quả |
| --- | --- |
| IP decoder cũ: 64 input → 62 output, không TLAST | Tái hiện |
| Decoder1.2: số mẫu, TLAST, input gaps, output stalls, ID phần cứng | PASS |
| Encoder thật → CCM TX/RX thật → decoder1.2 → **FIR IP thật** | PASS |
| Không rekey so với 4 rekey, 5 gói DMA và các khoảng dừng/stall | **1120/1120 output giống nhau từng bit**, 0 lỗi MAC |
| Mô hình số nguyên độc lập so với cùng 1120 FIR output | **1120/1120 giống nhau** |
| C xử lý WAV/SD thật với FatFs và DMA giả lập trên PC | 21 ca PASS: count, tail, CRC, lỗi SD/DMA/rekey, không ghi đè |
| Công cụ đối chiếu SD: model/CRC và phát hiện file bị sửa | 4 ca PASS với fixture tổng hợp |
| Build ARM hai ELF mặc định/lab trên BSP hiện có | Thành công, không warning |
| Catalog/BD upgrade 1.0 → 1.2, kiểm tra cấu hình FIR, Generate Output Products | PASS trong project thử riêng |

Các bài PC không phải kết quả đo trên bo. Chưa chạy synthesis/implementation hay
nạp bo thay bạn. Những bài này kiểm chứng tạm dừng có kiểm soát tại ranh giới
khối; không khẳng định phục hồi gói bị mất ngoài đường RF hay sau mất nguồn.

Log và kết quả: `build/security/audio_rekey_sim/`, `adpcm_stream_sim/`,
`sd_audio_tests/`, `audio_verifier_tests/`, `adpcm_prepare_smoke.log`.
Testbench audio mới là `tests/tb_audio_rekey.sv`; runner `tests/run_audio_rekey.py`.

## Bạn chạy trên bo

1. Trong project Vivado TRNG đang dùng, chạy:

   ```tcl
   source D:/XilinxProjects/project_3/scripts/refresh_adpcm_stream_fix.tcl
   ```

   Cần thấy `SD_AUDIO_CONFIG_VERIFIED`, `ADPCM_STREAM_FIX_PREPARED` và decoder
   **1.2**. Script giữ clock20/200 và DAC/PLL, không chạy synth/impl.
2. Reset decoder OOC run và top synthesis/implementation phụ thuộc; chạy lại
   Synthesis → Implementation → Generate Bitstream, jobs1. Export XSA **Include
   bitstream**, cập nhật platform Vitis và kiểm tra launch trỏ đến bitstream mới.
3. ELF lab đã build tại:
   `D:/XilinxProjects/project_3/build/security/firmware_nominal/final1_nominal_loopback.elf`.
   Đã đồng bộ source/header vào `D:/VitisFinal/final1/src`; BSP hiện có `xilffs`.
   Nếu regenerate BSP, bật `xilffs` read/write rồi build lại:

   ```powershell
   python scripts/build_firmware_security.py --nominal-lab
   ```

4. Chép WAV PCM16 mono thành **input.wav** ở gốc thẻ FAT32. Dùng file dài hơn
   32768 mẫu để bài S thực sự có đổi khóa; có thể dùng `Measure/input.wav`.
5. **Nạp lại PL**, download ELF, Resume. Chọn **6**, đợi cài khóa thành công,
   rồi chọn **S**. Không chọn tone1/5 trước đó. Firmware kiểm tra hardware ID
   decoder `41443132` tại `0x4004000c`; bitstream cũ sẽ bị từ chối.
6. Ghi log UART đầy đủ đến dòng:

   ```text
   SDLOOP_V1 COMPLETE samples=... rate=... rekeys=... input_crc32=... output_crc32=... clips=... file=0:/LB0001.WAV
   ```

   Chỉ có `DMA_COMPLETE` hoặc một file `.TMP` chưa đủ để kết luận thành công.
   Với file có sẵn trong `Measure`, số mẫu cuối phải là **1248533**, rate48000,
   rekeys>0. Tên file thực tế có thể tăng số nếu thẻ đã có file trước đó.
7. Đọc file SD trên PC và đối chiếu, thay đường dẫn E: và tên log cho đúng:

   ```powershell
   python scripts/verify_sd_loopback.py --input Measure/input.wav --output E:/LB0001.WAV --log uart_sd.txt
   ```

   Công cụ yêu cầu đúng count/rate/CRC và mọi PCM sample đúng bằng mô hình
   codec/FIR đã đối chiếu RTL; UART phải chứng minh rekeys>0. Cần Python NumPy.
   Không có log UART thì chỉ báo audio khớp, chưa xác nhận rekey trên bo.
8. Nếu muốn đối chiếu thêm baseline thực: nạp lại PL và ELF, chạy6→B, giữ file đó;
   nạp lại PL/ELF một lần nữa chạy6→S. Thêm `--baseline E:/LB0001.WAV` khi
   kiểm tra file S, dùng đúng các tên UART báo. Hai file phải giống nhau từng bit.

Gửi lại log UART 6→S, WAV thu được, cùng báo cáo
`build/security/sd_board_verification.json`. Nếu FAIL, giữ `.TMP` và status lỗi;
không tiếp tục phiên đang dang dở bằng cách reset riêng DMA/codec.

## N?u g?p Decoder upgrade did not take effect

Script refresh ?? ???c b? sung `update_ip_catalog -rebuild` ?? ??c l?i c?c phi?n b?n IP v?a th?m trong phi?n Vivado ?ang m?, ki?m tra decoder1.2 c? trong catalog tr??c khi upgrade v? in VLNV tr??c/sau. Ch?y l?i c?ng l?nh source; kh?ng x?a decoder hay n?i l?i d?y. ?? ki?m tra n?ng1.1?1.2 v? source l?i khi ?? ?1.2 trong project th? ri?ng. N?u v?n l?i, gi? log t? ADPCM_CATALOG_TARGET ??n ADPCM_UPGRADE_AFTER c?ng c?c warning ngay tr??c ??.
