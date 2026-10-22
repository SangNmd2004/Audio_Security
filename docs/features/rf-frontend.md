# Khối Đầu Cuối Vô Tuyến RF (RF Frontend & MAX2871)
Cập nhật:2026-10-20. Chuẩn bị analog ELF riêng; số đo RF cũ chưa tái xác nhận trên bit SG.

## Mục đích
Trộn tín hiệu trung tần IF (10-90 MHz) từ DAC3171 với sóng mang dao động nội LO (2.47 GHz) tạo bởi chip tổng hợp tần số MAX2871 để đưa tín hiệu lên dải siêu cao tần RF phát ra môi trường.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `board_config.h` | 74 | Bảng mã Hex cấu hình thanh ghi chip PLL MAX2871 / 8V97051 |
| `vitis_main_custom_board.c` | 573 | Điều khiển SPI1 của Zynq PS nạp thanh ghi cấu hình cho MAX2871 |
| `analog_board.h/.c` | <=300 | Driver riêng: SPI DAC/PS0/PS1 và profile LO legacy; không link legacy main |
| `tests/test_analog_board.py` | <=200 | Mock routing/bytes/failure/cleanup; không xác nhận phần cứng |
| `Measure/` | N/A | Dữ liệu và hình ảnh đo phổ máy phân tích Keysight FieldFox N9934C |

## Giao diện & Cấu hình Phần cứng
- **Giao diện điều khiển:** Zynq PS SPI1 (`XPAR_PS7_SPI_1_DEVICE_ID`), Master Mode, Prescaler 16, Force SS.
- **Tần số sóng mang LO:** Mặc định nạp mảng `PLL1_2470MHz` -> Tần số LO = 2,470 MHz (2.47 GHz).
- **Bộ trộn (Mixer):** Mixer tương tự cân bằng kép (Double-Balanced Active Mixer) đơn kênh.

## Bản chất Phổ Vô Tuyến Đo Được
```text
IF Input (10-90 MHz) + LO (2470 MHz)
  -> RF Upper Sideband (USB): 2470 + (10..90) = 2,480 .. 2,560 MHz
  -> RF Lower Sideband (LSB): 2470 - (10..90) = 2,380 .. 2,460 MHz
  -> LO Leakage (Rò rỉ LO): Vạch cố định tại 2,470 MHz
```

## Bất biến & Số đo Thực nghiệm
1. Mixer thực có thể tạo hai biên tại2.38–2.46GHz và2.48–2.56GHz; mức từng biên phải đo.
   Hồ sơ hiện tại chưa xác nhận lại phổ analog trên bo gắn với bit SG; đo qua cáp tới máy đo.
2. Phiếu cũ ghi LO-44dBm và tín hiệu-48dBm; không coi là0dBc hoặc số đo của build SG mới.
3. **Cài đặt máy đo FieldFox N9934C:** Dải 1.5-4.0 GHz, RBW = 300 kHz, VBW = 300 kHz, Detector = Normal, Sweep Time = 347 ms, Atten = 0 dB.

## Cách kiểm thử
- Bật cấu hình PLL: Chạy phím tương ứng trên Vitis Console để gửi 5 thanh ghi SPI sang MAX2871.
- Kiểm tra khóa pha (PLL Lock): Đo chân LD (Lock Detect) của MAX2871 ở mức logic cao (3.3V).
- Đối soát ảnh chụp máy đo phổ trong thư mục `Measure/`.

## Lỗi đã biết & Việc dang dở
- Rò sóng mang LO mức $-44\text{ dBm}$ là điểm yếu TRANSEC nghiêm trọng làm lộ máy phát; cần thiết kế bộ lọc RF dải thông (BPF) hoặc mixer cân bằng tốt hơn trong phần cứng tương lai.

## Ngoài phạm vi
- Chưa có bộ khuếch đại công suất cao (PA) và anten phát xạ thực tế.

## TASK-016: dùng lại bo analog đã xác nhận
- User xác nhận đúng bo/cáp/đầu nối cũ. Bit SG giữ nguyên SHAac82777b...7259a.
- HWH/BSP: DAC AXI SPI0x41e00000,PS0e0006000,PS1e0007000; các ngõ SPI/DAC LVDS có mặt.
- API `analog_board_init()`:một lần/boot,return0 chỉ nghĩa bus/profile SPI đã được áp dụng.
  Lỗi lookup/base/init/options/prescaler/select/transfer thì cleanup controller đã init và return âm.
- Giữ nguyên5 word PLL1_2470MHz trên PS1; PS0 chỉ khởi tạo. Header bảng ghi8V97051,
  trong khi main cũ gọi PS1/MAX2871; không suy đoán thêm cấu hình hoặc đổi bus từ tên bảng.
- Không ghi DAC0x46fc/0x00,không ATT_Init,không thêm bảng8V97051 chưa có trong startup cũ.
- Test host25 ca PASS; driver ARM compile-Werror với BSP fixed SG PASS.
- Builder có `--sg --stream --custom-analog`:link driver riêng,output rekey_sg_analog_firmware_nominal;
  profile mặc định không link driver/không bật macro analog; test guard build-plan PASS.
- App analog gọi driver trước menu/KEM/audio; lỗi in ANALOG_V1 FAIL và dừng.
  Thành công chỉ in SPI_PROFILE_APPLIED/LOCK_UNVERIFIED; test app29 ca PASS,bare profile không gọi driver.
- Chưa có xác nhận clock DAC,readback,PLL lock hoặc dạng sóng analog; SPI success không thay phép đo.
- ELF/bundle riêng đã build/hash-verify; hướng dẫn `../results/ANALOG_PREP_20261020.md`.
- Runner streaming cũ hardcode bundle/ghi đè receipt PASS; không dùng nó cho thử analog mới.
