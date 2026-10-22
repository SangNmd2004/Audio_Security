# TASK-008: Backend tự động thu ILA

Ngày: 2026-10-15. Trạng thái: MOCK_PASS; frontend thuộc TASK-009.

## Mục tiêu
Tạo backend Vivado batch dùng lại arm/export cũ, chọn đúng device và LTX,
báo ARMED cho bộ điều khiển UART, thu hop cùng DDS vào một thư mục lượt chạy.

## Phạm vi đọc
Feature: `docs/features/hop-prf.md`.
Năm source tham chiếu: `scripts/arm_hop_ila.tcl`, `scripts/export_hop_ila.tcl`,
`scripts/capture_dds_ila.tcl`, `scripts/hop_ila_common.tcl`, `tests/test_hop_hw_scripts.tcl`.

## File sửa (5)
- `scripts/capture_hop_auto.tcl`
- `tests/test_hop_hw_scripts.tcl`
- Phiếu này, `docs/features/hop-prf.md`, `docs/status/STATUS.md`.

## Kiểm thử trước logic
Mở rộng mock: thu đủ file, từ chối nhiều device phù hợp và báo lỗi timeout.
Mock cấm gọi program_hw_devices và đánh dấu dữ liệu giả lập MOCK_ONLY.

## Bất biến và giới hạn
Không nạp FPGA/ELF, không thay khóa/giao thức hoặc sửa đường audio.
Không kết nối board trong lượt phát triển này. Chỉ xác nhận contract bằng mock.
Frontend UART/kiểm chứng Python thuộc TASK-009 kế tiếp.

## Kết quả
- Test đỏ trước khi có backend; sau triển khai toàn bộ mock PASS.
- Thu đủ src/dst CSV/ILA và hai capture DDS; lỗi thiết bị không duy nhất và timeout đều fail.
- Không gọi program_hw_devices; chờ test trên board sau khi người dùng nạp firmware chẩn đoán.
