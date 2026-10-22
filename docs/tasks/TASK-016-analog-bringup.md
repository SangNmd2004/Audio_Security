# TASK-016: Chuẩn bị ELF SG cho bo analog cũ

Ngày2026-10-20. User xác nhận đúng bo DAC3171/8V97051/MAX2871,cáp và đầu nối cũ.
Feature: docs/features/rf-frontend.md. Giữ nguyên bit SG SHA ac82777b...7259a.

## Bằng chứng đầu vào
- XSA streaming_sg.xsa có DAC SPI0x41e00000,PS SPI0/1 tại e0006000/e0007000 qua EMIO.
- HWH có DAC_DATA_P/N14-bit,CLK/DATACLK200MHz,SYNC/ALIGN100MHz và các ngõ SPI ra ngoài.
- BSP fixed SG khớp các base/ID trên; không suy pin vật lý hoặc PLL lock chỉ từ HWH.
- Legacy main:khởi tạo SPI DAC,PS0,PS1; gửi5 word PLL1_2470MHz trên PS1.
- Ghi DAC0x46fc/0x00 đang comment; không có bảng ghi8V97051 được dùng trong startup cũ.

## Đơn vị giới hạn
1. Audit: vitis_main_custom_board.c,board_config.h,xparameters.h và SDK SPI liên quan; không sửa logic.
2. Driver: đọc analog_board.h/.c,tests/test_analog_board.py,board_config.h và header SDK cần thiết.
   Sửa driver h/c+test+feature+status =5 file; test fail trước implementation.
3. Build: đọc/sửa scripts/build_rekey_v3.py,tests/test_rekey_v3_build.py,feature/status <=4 file.
   Flag --custom-analog chỉ cho SG stream; output riêng,không đè ELF/bundle PASS.
4. App: đọc/sửa rekey_v3_main.c,tests/test_rekey_v3_app.py,feature/status <=4 file.
   Analog init failure dừng trước menu/KEM/audio; bare board giữ mặc định.
5. Receipt/bundle/hướng dẫn: artifact riêng và feature/status; không tự nạp khi bo chưa xác nhận đã nối/cấp nguồn.

## Tiêu chí
- Test các lỗi lookup/init/options/prescaler/CS/transfer; stop ngay,cleanup controller đã init.
- Xác nhận5 word/đúng thứ tự/đúng bus; không ghi DAC hoặc thêm cấu hình clock suy đoán.
- ARM compile/link đúng fixed SG BSP; fast runner PASS,LOC0FAIL,C<=300/doc<=120.
- SPI PASS không đồng nghĩa DAC waveform/clock/PLL lock PASS; đo thực nghiệm sau khi nối bo.
- Nếu cần thay bit/pin/clock vì khác phần cứng,báo chênh lệch trước,không sửa bit PASS.
