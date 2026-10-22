# TASK-009: Một lệnh điều khiển UART, thu ILA và đối soát

Ngày: 2026-10-15. Trạng thái: MOCK_PASS; chờ build/nạp và capture thực.

## Mục tiêu
Sau khi người dùng nạp PL mới và firmware chẩn đoán, tự chọn mode qua UART,
chờ READY, arm ILA rồi gửi G, thu dữ liệu và ghi báo cáo kiểm chứng.

## Tài liệu/source đọc (<=5)
Feature: `docs/features/hop-prf.md`.
`hop_diagnostic_main.c`, `scripts/verify_hop_ila.py`, `scripts/verify_dds_ila.py`,
`scripts/stage_hop_diagnostic.py`, `tests/test_hop_ila_checker.py`.

## File sửa (5)
`scripts/run_hop_capture.py`, `tests/test_hop_capture.py`, phiếu này,
`docs/features/hop-prf.md`, `docs/status/STATUS.md`.

## Kiểm thử trước logic
Synthetic pipeline: đúng thứ tự G sau arm, sai READY/mode, firmware đã chạy,
timeout/cleanup, sai LTX, backend lỗi, thiếu ARMED, nonzero exit,
capture thiếu mẫu, DDS sai và thử lại khi cửa sổ DDS qua ranh giới hop.

## Điều kiện sử dụng
Người dùng xác nhận COM3 / 115200 baud; có thể đổi bằng tham số CLI.
Mỗi lượt/mode phải nạp PL mới và chạy ELF chẩn đoán riêng.
Script không nạp FPGA/ELF, không chạy syn/impl và không dùng khóa production.
Kết quả phát triển chỉ là mock; capture board thực còn chờ người dùng.

## Kết quả
- Kiểm thử viết trước khi có launcher; sau triển khai có 14 ca synthetic pipeline.
- READY kiểm tra đầy đủ mode/FTW/period/epoch/session; G chỉ gửi một lần sau ARMED.
- Lưu UART, CSV/ILA, console, trạng thái và SHA-256 trong thư mục mới riêng từng lượt.
- Dry-run xác nhận không truy cập UART/hardware; LTX staged mới chưa có vì chờ người dùng build.
- Cảnh báo đóng file DDS phát hiện qua pipeline được xử lý trong TASK-010.
