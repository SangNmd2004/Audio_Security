# TASK-011: Hướng dẫn xử lý vi phạm timing sau thêm ILA

Ngày: 2026-10-15. Trạng thái: đã chuẩn bị cấu hình; chờ người dùng chạy implementation.

## Bằng chứng
Ảnh người dùng: setup path miền clk_fpga_1, chu kỳ 5 ns, slack -0.267 ns,
data delay 5.153 ns (logic 1.138, routing 4.015), fanout tới 529, skew -0.064 ns.
Nguồn/đích bị ẩn; ảnh sau chỉ có Source Clock Path FCLK1 -> BUFG.
Chưa xác định path thuộc ILA hay datapath; chưa gọi -0.267 ns là WNS toàn thiết kế.

## Phạm vi
Feature: `docs/features/hop-prf.md`.
File sửa: script configure, feature, STATUS.md và phiếu này (4 file).
Giữ clock 20/200 MHz và cấu trúc capture; chưa sửa RTL hoặc constraint.

## Chuẩn bị/kiểm chứng
- Đọc help của phys_opt_design/route_design từ Vivado 2020.2 cài tại máy.
- Tạo project tạm rỗng để kiểm tra bốn thuộc tính run; TIMING_RUN_SETTINGS_VALID.
- Script cấu hình in 10 setup path và một hold path từ netlist đang mở qua API.
- Bật pre-route AggressiveFanoutOpt và post-route AggressiveExplore, maxThreads=1.
- Script không reset/launch run; người dùng tự chạy impl_1, jobs=1.
- Đã sửa lệnh hướng dẫn sai: tên step thực tế từ lỗi Vivado là
  `{phys_opt_design (Post-Route)}`, không phải `post_route_phys_opt_design`.
- Script chỉ in lệnh đúng để người dùng chạy; không gọi launch_runs.

## Tiêu chí tiếp theo
Người dùng cung cấp path endpoint/hierarchy và summary sau tối ưu.
Xem WNS/TNS, WHS/THS và các mục unconstrained/check_timing trước khi chốt timing.
Nếu vẫn fail, quyết định sửa placement/ILA/pipeline theo đúng path, không suy đoán từ ảnh clock.
