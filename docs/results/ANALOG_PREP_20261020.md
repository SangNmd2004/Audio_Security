# ELF SG cho bo analog cũ — 20/10/2026

Trạng thái:ARM_BUILD_PASS,HOST_PASS; chưa nạp/chưa xác nhận waveform hoặc PLL lock.
User xác nhận đúng bo DAC3171/8V97051/MAX2871,cáp/đầu nối cũ; chưa xác nhận đã cắm/cấp nguồn.

## Bundle riêng
- Manifest:build/security/streaming_sg_analog_deploy_20261020_152746/manifest.json.
- Loader JTAG đã tạo:program.tcl trong cùng thư mục; chưa thực thi.
- ELF SHA256:a6a2c8c34bd5b633759d53023f7a2624a42c635f0110922675c635456fdaee4e.
- Bit SHA256:ac82777b79deb3852ef90ebe724f2e45f770c6f1f06703fc54c860e006e7259a.
- Bit khớp bit nhúng XSA; giữ nguyên bit/PSinit/ELF/manifest của streaming_sg_probe_deploy.
- BSP:build/security/vitis_sg_20261020_fixed/streaming_sg_platform/export/streaming_sg_platform/sw/streaming_sg_platform/standalone_domain.

## Hành vi mới
- `--custom-analog` chỉ hợp lệ cùng --sg --stream; output rekey_sg_analog_firmware_nominal.
- Startup gọi analog_board_init trước menu/KEM/audio; lỗi in ANALOG_V1 FAIL rồi dừng.
- Init DAC AXI SPI0x41e00000,PS0e0006000,PS1e0007000; cùng options/prescaler như chương trình cũ.
- Giữ defaults DAC/PS0; không ghi0x46fc,không ATT_Init,không thêm bảng PLL chưa xác nhận.
- Gửi đúng5 word PLL1_2470MHz trên PS1 như startup cũ; tên bảng/header không dùng để tự đổi bus.
- Thành công in ANALOG_V1 SPI_PROFILE_APPLIED ... LOCK_UNVERIFIED.
- SDK PolledTransfer là lời gọi đồng bộ; timeout ở vòng ngoài không chặn được vòng chờ trong SDK.
  Driver kiểm mã trả về,cleanup lỗi trả về; chưa có fault injection treo SPI hoặc timeout phần cứng.
- Không xem log SPI success là xác nhận PLL lock,clock DAC,data alignment hoặc mức analog.

## Kiểm chứng
- Driver25 ca host PASS:route/5 word/error/cleanup/không retry cùng boot.
- App29 ca PASS:bao gồm analog lỗi trước menu/KEM/audio và các profile bare giữ hành vi.
- Build-plan PASS,driver ARM-Werror và full ELF SG stream analog PASS.
- tests/test_sd_stream_worker.py PASS; python scripts/run_tests.py6/6 PASS.
- Nhánh analog chưa kiểm trên board; chưa có số đo oscilloscope/FFT.

## Nạp sau khi bo đã nối/cấp nguồn đúng cấu hình cũ
Lệnh dưới tự reset/nạp rồi gọi KEM,không chạy audio; chỉ chạy sau xác nhận kết nối vật lý:

```powershell
python scripts/run_rekey_v3_board.py --bundle build/security/streaming_sg_analog_deploy_20261020_152746/manifest.json --mode session
```

- Kiểm UART có SPI_PROFILE_APPLIED và SESSION_READY; giữ cả raw log và receipt lỗi nếu có.
- Sau đó dùng UART menu T cho stream baseline,K cho3 rekey; mỗi audio run cần fresh PL/session.
- Profile audio hiện cấu hình hopping IF10–30MHz; chưa thêm chế độ đơn tần để hiệu chuẩn máy đo.
- Chốt model oscilloscope,cổng IF và tải theo sơ đồ bo trước đặt bandwidth/sampling/FFT.
- Không chạy scripts/run_streaming_board.py cho bundle mới:script đó cố định bundle cũ và ghi đè
  receipt STREAMING_REKEY_BOARD_20261020.json; không dùng nó để bảo toàn mốc PASS trong đợt này.

SDK tham chiếu:[Xilinx2020.2 SPI PS](https://github.com/Xilinx/embeddedsw/blob/xilinx-v2020.2/XilinxProcessorIPLib/drivers/spips/src/xspips.c).
