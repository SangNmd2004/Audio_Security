# Kiểm thử nhảy tần trên ZC702 bằng ILA, chưa cần DAC/LO

Thử ngay trên **project audio/TRNG vừa PASS**. Script bổ sung hai ILA thụ động
và một module đếm sự kiện; không sửa AES, hopper, DDS, codec, DMA, địa chỉ AXI,
clock20/200, pin hay cấu hình DAC/PLL. Mốc audio đã lưu trong
[SD_AUDIO_PASS_BASELINE.md](SD_AUDIO_PASS_BASELINE.md) vẫn giữ nguyên.

## Phạm vi xác minh

```mermaid
flowchart LR
  A[PRF AES tại 20 MHz] --> B[CDC handshake]
  B --> C[FTW tại 200 MHz]
  C --> D[DDS sine nội bộ]
  A -. chỉ số và timestamp .-> E[ILA nguồn]
  C -. FTW và timestamp .-> F[ILA đích]
  D -. 1024 mẫu liên tục .-> G[ILA DDS sẵn có]
```

- So sánh 1024 chỉ số hop với AES độc lập trên PC bằng **khóa kiểm thử công khai**.
- So sánh từng FTW tại chân DDS: `start_ftw + step_ftw × hop_index`.
- Phát hiện thiếu/lặp sự kiện, sai thứ tự và lỗi DDS không chấp nhận FTW.
- Đo số chu kỳ giữa các hop trong cả hai miền clock; so sánh CDC và 64 kênh.
- Tùy chọn: thu sine nội bộ, kiểm tra tần số từ FTW bằng khớp sin trên PC.

Đây là kiểm tra đường số. Tần số quy đổi ra Hz giả định clock đúng20/200MHz;
chưa thay thế đo DAC, LVDS, mixer, phổ RF hay kiểm tra hai thiết bị thu/phát.
Hai hop liên tiếp có thể trùng kênh; đó vẫn là hai sự kiện hop hợp lệ.

## Chuẩn bị trong Vivado hiện tại

Mở project vừa PASS, thường là
`D:/XilinxProjects/project_3/build/security/zc702_trng/zc702_trng.xpr`.
Trong Tcl Console:

```tcl
source D:/XilinxProjects/project_3/scripts/prepare_hop_ila.tcl
```

Cần thấy `HOP_ILA_PREPARED`. Script có thể chạy lại, không nối trùng dây.
Quan sát mới:

| Cell | Clock | Probe0 | Probe1 |
| --- | --- | --- | --- |
| hop_ila_src | FCLK0=20MHz | 128-bit: magic, event index, cycle, hop index | event |
| hop_ila_dst | FCLK1=200MHz | 128-bit: magic, event index, cycle, DDS FTW | event |

Mỗi ILA chứa1024 sự kiện. Capture qualification chỉ ghi khi event=1, tránh
đầy bộ nhớ bởi các chu kỳ chờ. Không có đường điều khiển ngược từ observer
vào pipeline. ILA thêm sử dụng BRAM/LUT và có thể ảnh hưởng placement/timing;
đối chiếu timing sau build.

Bạn tự chạy lại **Synthesis → Implementation → Generate Bitstream**, jobs1.
Không cần đổi BSP/memory map chỉ vì thêm các probe nội bộ. Cần bitstream và
LTX **cùng build**. Vivado thường tạo `debug_nets.ltx` trong run impl_1. Nếu
thiếu, sau implementation chạy:

```tcl
open_run impl_1
write_debug_probes -force D:/XilinxProjects/project_3/build/security/hop_diagnostic/hop_test.ltx
```

## ELF và Vitis launch riêng cho bài hop

ELF đã được build offline tại:

```text
D:/XilinxProjects/project_3/build/security/hop_diagnostic/hop_diagnostic.elf
```

Build lại khi cần bằng `python scripts/build_hop_diagnostic.py`.
ELF này giữ DMA halted, không chạy audio/SD hay KEM/TRNG; chỉ có menu chẩn đoán
và khóa cố định đã công khai. Không dùng nó để truyền dữ liệu bí mật. ELF audio
đã PASS và launch audio gốc được giữ nguyên.

**Sau khi có bitstream/LTX mới**, chạy trong terminal tại project root:

```powershell
python scripts/stage_hop_diagnostic.py
```

Mặc định lấy bit và `debug_nets.ltx` của project zc702_trng/impl_1. Nếu đã viết
LTX thủ công ở trên, dùng:

```powershell
python scripts/stage_hop_diagnostic.py --ltx build/security/hop_diagnostic/hop_test.ltx
```

Có thể chỉ định `--bit PATH` nếu run/project của bạn khác. Script từ chối LTX
chưa chứa đủ hai ILA mới; chép bit/LTX vào thư mục hop_diagnostic, ghi SHA256
và tạo launch mới:

```text
D:/VitisFinal/final1_system/_ide/launch/SystemDebugger_hop_diagnostic.launch
```

Refresh project trong Vitis, chọn cấu hình **SystemDebugger_hop_diagnostic**.
Launch này nạp đúng `hop_test.bit` và `hop_diagnostic.elf`. Dùng launch audio
cũ có thể nạp lại bitstream cũ làm mất các ILA hop.

## Lần đầu: mode1, 10–30MHz

1. Launch cấu hình hop mới; **Resume** nếu debugger dừng tại main. UART phải in
   `[LAB] HOP DIAGNOSTIC ONLY: PUBLIC TEST KEYS, NO AUDIO/SD`.
2. Chọn **1**. UART in `HOPTEST_V1 READY mode=1 ...`; chưa nhấn G.
3. Trong Vivado Hardware Manager mở target ZC702, chọn đúng device. Gán LTX mới:

   ```tcl
   set_property PROBES.FILE D:/XilinxProjects/project_3/build/security/hop_diagnostic/hop_test.ltx [current_hw_device]
   refresh_hw_device [current_hw_device]
   source D:/XilinxProjects/project_3/scripts/arm_hop_ila.tcl
   ```

4. Sau `HOP_ILAS_ARMED`, nhấn **G** trên UART. Cả hai ILA bắt đầu từ event0.
   Đợi khoảng11 giây để lấy1024 hop mode1; cả hai buffer phải đầy.
5. Trong Vivado Tcl Console:

   ```tcl
   source D:/XilinxProjects/project_3/scripts/export_hop_ila.tcl
   ```

   Script in `HOP_CAPTURE_EXPORTED: ...`, lưu `src.csv`, `dst.csv` và file ILA
   nhị phân trong thư mục riêng dưới `build/security/hop_captures/`.
6. Tại terminal project root, thay đường dẫn bằng thư mục vừa xuất:

   ```powershell
   python scripts/verify_hop_ila.py --capture-dir "D:/XilinxProjects/project_3/build/security/hop_captures/THU_MUC_VUA_XUAT" --mode 1
   ```

   Cần `status: PASS`, events1024, channels_seen64. Báo cáo
   `hop_verification.json` nằm cùng các CSV và ghi hash hai capture.

Không arm ILA sau G: sẽ mất event0 và bị bộ kiểm tra từ chối. Để làm lại, nạp
lại PL và ELF rồi lặp lại quy trình. Dùng log UART để ghi lại mode/READY/BEGIN.

## Kiểm tra thêm các tốc độ

Mỗi mode bắt đầu bằng nạp lại PL/ELF để reset counter và slot. Sau khi mode1
PASS, làm tương tự mode4 rồi mode7; có thể mở rộng cả sáu mode.

| Mode | IF danh nghĩa | Dwell ghi vào hopper200MHz | Chu kỳ PRF20MHz thực dự kiến | Hop/s quy đổi |
| --- | --- | --- | --- | --- |
| 1 | 10–30MHz | 2000000 | 200001 | 99.9995 |
| 2 | 30–60MHz | 125000 | 12501 | 1599.872 |
| 3 | 60–90MHz | 1000000 | 100001 | 199.998 |
| 4 | 10–90MHz | 20000 | 2001 | 9995.002 |
| 7 | 10–90MHz | 2600 | 261 | 76628.352 |
| 8 | 20–80MHz | 125000 | 12501 | 1599.872 |

Timer RTL hiện tại thêm1 chu kỳ do kiểm tra `>= period` trên giá trị trước cạnh
clock. Không sửa timer trong bài quan sát này. Bộ kiểm tra đòi source period
đúng và cho phép jitter CDC±2 chu kỳ200MHz. Kênh63 có thể thấp hơn stop một
lượng nhỏ do làm tròn FTW.

## Xem DDS nội bộ khi chưa có oscilloscope

Khi mode1 đang chạy sau G, dùng **ILA DDS đã có** (`system_ila_1`):

```tcl
source D:/XilinxProjects/project_3/scripts/capture_dds_ila.tcl
```

Lấy đường dẫn `dds.csv` được in ra rồi chạy:

```powershell
python scripts/verify_dds_ila.py --capture "DUONG_DAN/dds.csv"
```

Công cụ đọc sine signed16 trên AXIS (DDS hiện native12-bit sign-extend16), bỏ
64 mẫu đầu để tránh transient9-cycle, yêu cầu FTW không đổi trong cửa sổ1024
mẫu và khớp waveform với sin của FTW. Nếu cửa sổ cắt ngang hop, thu lại mode1.
Mở waveform ILA để xem đường sin; `expected_IF_Hz` là tần số suy ra từ FTW.
Đây không phải đo phổ analog hay xác nhận công suất RF.

## Kiểm thử đã chạy trước khi giao

- Read-only mở project thật rồi tạo bản sao tạm cho kiểm thử script; thêm hai
  ILA, Validate BD và Generate Output Products thành công, chạy script hai lần.
  Tất cả kết nối cũ được giữ nguyên. Project GUI của bạn chưa bị sửa tự động.
- RTL PRF thật + XPM CDC + hopper + observer:128 hop mode7 khớp AES/FTW;
  period261/2610 clock, không mất sự kiện. Không coi128 mẫu là chứng minh đủ64 kênh.
- Bộ kiểm tra CSV:12 ca tổng hợp cho6 mode, wrap counter, jitter và các lỗi;
  DDS waveform checker:7 ca tổng hợp; firmware C/MMIO:6 mode PASS.
- Tcl arm/export/capture chạy với mock API; chưa chạy trên Hardware Manager thật.
- ELF ARM build thành công. Chưa chạy synthesis/implementation hay nạp bo thay bạn.

Log ở `build/security/hop_prepare_smoke.log`, `hop_observer_sim/`,
`hop_checker_tests/`, `dds_checker_tests/`, `hop_firmware_tests/`.

Các API capture qualification/export theo
[AMD UG908](https://docs.amd.com/r/en-US/ug908-vivado-programming-debugging/Configuring-Capture-Mode-Settings),
[UG835 write_hw_ila_data](https://docs.amd.com/r/2023.2-English/ug835-vivado-tcl-commands/write_hw_ila_data).
Timeout của `wait_on_hw_ila` tính theo **phút**; script dùng0.25=15 giây.

Gửi lại UART mode1, `src.csv`, `dst.csv`, `hop_verification.json`; sau đó làm
mode4/7 và DDS capture. Chỉ khi có các capture trên bo mới lưu mốc PASS hopping.
Muốn quay về audio đã xác nhận, nạp lại bitstream và ELF trong hồ sơ audio
đã lưu; không dùng ELF public-key chẩn đoán cho bài audio.
