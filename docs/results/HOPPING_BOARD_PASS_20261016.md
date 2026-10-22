# Hopping trên ZC702: checkpoint board PASS ngày 16/10/2026

Trạng thái: **BOARD_DIGITAL_PASS** cho mode 1, 4, 7. Đây là capture thật trên kit,
khác với các kiểm thử mock/RTL trước đó. Dùng khóa diagnostic công khai, không chạy audio/SD.

## Quy trình thực hiện
- Người dùng build bitstream; agent được ủy quyền tự sửa, reset và nạp lại kit.
- Nạp bit/ELF bằng XSCT 2020.2, PS init đúng platform, source Tcl ở global scope.
- Mỗi mode bắt đầu bằng reset/nạp sạch; UART COM3 115200/8N1.
- Launcher chờ READY, arm cả hai ILA, gửi G rồi thu và đối soát bằng mô hình AES độc lập.
- Không thay RTL, clock, pin, DAC/PLL hoặc codec trong đợt kiểm thử này.

## Kết quả
| Mode | Dải IF danh định | Hop/kênh | Chu kỳ nguồn / DDS | Hop/s quy đổi | DDS fit error |
|---|---|---|---|---|---|
| 1 | 10–30 MHz | 1024 / 64 | 200001 / 2000010 | 99.999500 | 0.048719% |
| 4 | 10–90 MHz | 1024 / 64 | 2001 / 20010 | 9995.002499 | 0.050214% |
| 7 | 10–90 MHz | 1024 / 64 | 261 / 2610 | 76628.352490 | 0.057394% |

- PRF, từng FTW, thứ tự/số lượng sự kiện và chu kỳ đều khớp tham chiếu.
- Độ lệch tương đối CDC theo checker bằng 0 chu kỳ trong cả ba capture.
- Mỗi mode có ít nhất một cửa sổ DDS 1024 mẫu hợp lệ, khớp sin tại FTW đang giữ.
- Mode7 loại đúng ba cửa sổ cắt ngang hop, dùng `dds_4.csv`; lịch sử loại được giữ nguyên.
- DDS sai số fit phải <=3%, RMS >=100; không nới tiêu chí để đạt PASS.
- Tốc độ và Hz suy từ clock danh định 20/200 MHz; chưa đo độ chính xác clock tuyệt đối.

## Kết quả gốc
- [Mode1 result.json](../../build/security/hop_test_runs/20261016_121513_38d0d85e/result.json)
- [Mode4 result.json](../../build/security/hop_test_runs/20261016_121626_03a1ee90/result.json)
- [Mode7 result.json](../../build/security/hop_test_runs/20261016_121729_fb721d63/result.json)

Các lượt FAIL trước đó giữ nguyên; không sửa kết quả cũ thành PASS.

## Sửa công cụ để capture được trên board
- Console diagnostic dùng UART1 trực tiếp, độc lập lựa chọn DCC trong BSP.
- Dùng `PROBE_PORT_BIT_COUNT`, chọn event bằng cổng/bit `probe1[0]`.
- ILA DDS cũ đã ở ALWAYS nhưng thuộc tính chỉ đọc: giữ nguyên, không ghi lại vô ích.
- Nhận tên cột đầy đủ `probe0_1`/`probe1_1`, vẫn từ chối cột mơ hồ và tên gần giống.
- Tcl contract test PASS; 24 ca DDS checker PASS, giữ nguyên ngưỡng waveform/count/FTW.

## Định danh bản nạp
| Thành phần | SHA-256 |
|---|---|
| hop_test.bit | `d5395fbad1addb342431577d1ab64a2bcc29dd3927beb00df673afe0a8eb4780` |
| hop_test.ltx | `9f0b83df9a4411e79a17a29b33fff43c44f9d16071ae57dc8054f90c6755f62a` |
| hop_diagnostic.elf | `7d8625e636937bdf62cff3e24ec860efa8504bb6d361b5d49cb5b4bff0434a9a` |
| ps7_init.tcl | `1887ec423b2be956ce4bfec8968d8fc5d368645e27731d58b8ef2d6824693f60` |

## Checkpoint
[ZIP đã lưu](../../archive/validated_runs/hopping_20261016_121859_2963f82c.zip)

SHA-256 ZIP: `4ebcd59d757e898aa57d55b3709b8b612d9be0abe4a4c2996640e8558ad079c7`.

Thư mục cùng tên có `summary.json`, `manifest.sha256.json`, ba run, bit/LTX/ELF,
PS init, bản chụp nguồn capture/checker/test và script nạp. Manifest có 62 file.

## Giới hạn và bước sau
- Chưa đo DAC, LVDS, LO/mixer, công suất hoặc phổ RF; chưa kiểm thử hai thiết bị độc lập.
- Runtime PASS không chứng minh STA timing closure của build hiện tại.
- Chưa chạy lại audio/SD/rekey trên bitstream này; checkpoint SD cũ được giữ riêng.
- Mode 2/3/8 chưa có kết luận board trong hồ sơ này.
- LTX có 44 cổng/ILA hop và 32 bản sao event trên probe1; nên rà cấu hình/tài nguyên trước build sau.
- Board kết thúc phiên này ở diagnostic mode7; dùng launch audio phù hợp khi quay lại kiểm thử audio.
