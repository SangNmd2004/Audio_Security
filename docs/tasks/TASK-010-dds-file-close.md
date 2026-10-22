# TASK-010: Đóng file CSV DDS rõ ràng

Ngày: 2026-10-15. Trạng thái: PASS.

## Mục tiêu
Loại bỏ ResourceWarning phát hiện khi launcher tự kiểm tra nhiều cửa sổ DDS.
Giữ nguyên thuật toán xác minh và ngưỡng kiểm tra.

## Source đọc
Feature: `docs/features/hop-prf.md`.
`scripts/verify_dds_ila.py`, `tests/test_dds_checker.py`.

## File sửa (5)
Checker DDS, test DDS, phiếu này, feature hop và STATUS.md.

## Kiểm thử trước logic
Test bọc verify và bắt ResourceWarning cả nhánh thành công lẫn lỗi waveform.
Yêu cầu bảy ca DDS hiện có và pipeline tự động tiếp tục PASS, không còn cảnh báo đóng file.

## Kết quả
Test đỏ xác nhận ResourceWarning với code cũ. Đổi mở CSV sang context manager.
Bảy ca DDS, 14 ca pipeline và runner gọn 6/6 đều PASS, không còn cảnh báo đóng file.
Không thay cách tính tần số, ngưỡng sai số hoặc giao diện CLI.
