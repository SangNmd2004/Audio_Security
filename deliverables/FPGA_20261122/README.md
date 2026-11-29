# Task FPGA 17–22/11/2026 — Nguyễn Minh Sang

Phạm vi: thu hai phiên vật lý ≥1 Mbit trên ZC702 qua MMIO TRN1, kiểm fault/SIM,
đo thời gian và lưu source/build/log/raw/metadata. Không nghiệm thu DMA TRN2 cũ.
Kết quả chỉ được xác nhận bằng metadata của phiên hoàn tất và bảng results.csv.

## Kết quả board ngày 22/11/2026

| Phiên | Bit nguồn | Thời gian thu PS | Bit/s, gồm startup | Fault | One / zero |
|---|---|---|---|---|---|
| run01 | 1.000.000 | 100,102 giây | 9.989,81 | 0 | 499.780 / 500.220 |
| run02 | 1.000.000 | 100,102 giây | 9.989,81 | 0 | 499.520 / 500.480 |

Hai phiên độc lập; STATUS=0x11, samples=1.001.024 gồm 1.024 mẫu startup mỗi phiên.
Tổng thời gian host có reset/nạp/dump: khoảng 134,33 và 134,53 giây.
Raw/packed khớp từng bit khi giải mã lại; hash/size/count được đối chiếu riêng trước đóng gói.
Kết luận: đạt phần capture MMIO và test lỗi của phạm vi 17–22/11; ảnh chụp cần bổ sung như cuối note.
Không nhận DMA ping-pong vật lý, zero loss tại nguồn hoặc đạt NIST/entropy.

## Bộ cấu hình

- XSA: build/security/streaming_sg/streaming_sg.xsa.
- Bit/PS init: build/security/streaming_sg_deploy_v2/rekey_v3.bit, ps7_init.tcl.
- BSP: platform riêng đã tạo từ đúng XSA trong build/security/trng_week1/board_probe.
- Firmware mới: capture_main.c → capture.elf; build_info.json chứa hash các đầu vào.
- HWH: TRNG base 0x40050000, SIM_MODE=0, SAMPLE_DIV=2000; PS FCLK0 thực khai báo 20 MHz.
- RO profile: tám neoTRNG cell XOR theo source hiện có; số RO không có thanh ghi đọc lại.
- Giữ nguyên bitstream đã kiểm chứng; không sửa cấu hình nguồn, ngưỡng health hoặc timing.

## Thu và kiểm tra dữ liệu

Firmware khởi tạo một lần sau reset/nạp, kiểm ID 0x54524e31, SIM/fault/divider trước start.
Thu 31.250 word vào RAM, kiểm status/fault trước và sau mỗi DATA read, timeout hữu hạn 180 giây.
Sau thu, lưu chẩn đoán và dừng nguồn trước khi xuất UART; không công bố buffer khi lỗi.
Không tự retry, restart che fault hoặc dùng PRNG bù dữ liệu.
Mỗi phiên có reset/nạp riêng; dữ liệu hai phiên không được ghép để đạt dung lượng.

- raw_bits.bin: 1.000.000 byte, mỗi byte là một bit 0/1; tương ứng 1.000.000 bit nguồn.
- packed.bin: 125.000 byte, tương ứng cùng một chuỗi; word big-endian, bit đầu ở MSB.
- uart.txt: log bytes thật; jtag.txt: log nạp/chạy; metadata.json: hash/thời gian/counters.
- Capture_ms đo trên PS từ trước start đến sau khi nhận word cuối, gồm startup và polling.
- Throughput không gồm UART dump; host_seconds_including_reset_dump gồm reset/nạp và UART.
- Fault=0 chỉ nói health/FIFO không báo lỗi tại các điểm kiểm tra, không chứng minh chất lượng entropy.
- Mất mẫu tại nguồn chưa đo độc lập bằng sequence counter; không nhận zero loss.
- UART dump kiểm framing/số word/trạng thái, chưa có CRC truyền từng frame; SHA-256 dùng kiểm file lưu.

## Test lỗi

host_tests.txt: kiểm thử firmware bằng fake MMIO trên PC, gồm ID sai, SIM, fault sau DATA,
timeout và ca đủ 31.250 word; kiểm dữ liệu lỗi không xuất BEGIN/raw.
health_logic_test.txt: behavioral simulation RTL production, kiểm AXI/stall/startup/packing,
RCT chuỗi hằng, APT mẫu lệch, overflow, đọc DATA empty/fault và stop/flush.
Các test lỗi là MOCK/SYNTHETIC, không phải ép lỗi RO vật lý trên board.
Ngưỡng RCT/APT hiện có được giữ nguyên, không dùng PASS test để nhận đạt NIST.

## Lệnh tái lập

Từ D:/XilinxProjects/project_3, với kit đã nối nguồn/JTAG/COM3 và được phép reset/nạp:
```powershell
python deliverables/FPGA_20261122/test_capture.py
python tests/run_trng_logic.py
python deliverables/FPGA_20261122/run_capture.py
python deliverables/FPGA_20261122/run_capture.py --run --port COM3
```
Lệnh không --run chỉ đối chiếu bundle và build. --run tạo hai thư mục timestamp mới.
Cần hw_server chạy localhost:3121; COM3 115200 8N1 không bị terminal khác giữ.
Mọi hash trong bundle phải đúng; dừng nếu khác, không cập nhật digest để bỏ qua kiểm tra.
Đường dẫn build trong gói là đường dẫn workspace hiện tại; ZIP có bản source và dependency để đối chiếu.
Bit/PS/BSP/ELF cũ không được dùng để tuyên bố đã triển khai lõi TRN2 mới.

## Hồ sơ nộp và ảnh cần bổ sung

Xem [hướng dẫn nộp Jira từng bước](HUONG_DAN_NOP_JIRA.md) và [phương pháp đo/capture](PHUONG_PHAP_DO.md).

results.csv và SUMMARY.json tổng hợp hai phiên; MANIFEST.json chứa hash file trong ZIP.
Nộp FPGA_20261122_submission.zip cùng ảnh terminal/log thật:
1. Mở log UART đầu phiên để chụp ID/status/divider.
2. Chụp results.csv hoặc metadata của hai phiên và receipt kết thúc PASS.
3. Chụp host_tests.txt và dòng TRNG_LOGIC_PASS trong health_logic_test.txt.
Không tạo ảnh terminal giả; có thể chụp log đã lưu, ghi rõ là lần chạy Codex ngày 22/11.
Sau thử, board giữ firmware capture thử, nguồn TRNG đã dừng; không ghi flash QSPI/SD.
Không tự upload/đổi trạng thái Jira trong phiên này.
