# TASK-006: Kiểm kê ILA và kiểm thử bổ sung probe

Ngày: 2026-10-15. Trạng thái: PASS; chuyển sang TASK-007 tích hợp project.

## Mục tiêu
Kiểm tra ILA cũ qua API Vivado, xác định tín hiệu còn thiếu cho hopping/DDS.
Thử thêm ILA trên bản sao trước khi áp dụng vào project người dùng sẽ build.

## File liên quan
- Feature: `docs/features/hop-prf.md`.
- Source đọc tối đa 5: `scripts/prepare_hop_ila.tcl`,
  `tests/prepare_hop_ila_smoke.tcl`, `rtl/hop_test_observer.v`,
  `scripts/hop_ila_common.tcl`, `scripts/security_bd_connect.tcl`.
- File sửa của task: test này, phiếu này; script prepare nếu kiểm thử phát hiện lỗi.
- Tích hợp project và cập nhật feature/status thuộc TASK-007 kế tiếp.

## Kiểm thử trước logic
- Bổ sung inventory ILA, cấu hình probe/clock và assertion không di chuyển endpoint cũ.
- Source prepare hai lần để kiểm tra idempotency trên bản sao độc lập.
- Kiểm tra không thao tác lên BD gốc trong smoke test.

## Phát hiện khi chạy test
- ILA cũ: `system_ila_0` audio 20 MHz, `system_ila_1` DDS/FTW 200 MHz,
  `system_ila_2` dữ liệu trước LVDS 200 MHz; đều depth 1024, chưa có storage qualifier.
- Dùng lại `system_ila_1` để kiểm tra DDS; cần probe hop/timestamp riêng cho chuỗi hop.
- Mở BD khi project read-only lỗi khởi tạo rule trong Vivado 2020.2.
- Save As giữ tham chiếu BD ngoài project: test cũ chưa bảo đảm cách ly.
  Test mới import BD vào thư mục riêng và assert đường dẫn trước mọi thay đổi.
- Snapshot phải lưu tên net/pin thành chuỗi thuần; handle Vivado cũ có thể thành
  `null` sau refresh. Assertion đã được sửa để so sánh kết nối, không so handle hết hạn.

## Giới hạn
- Không đọc BD/XCI, report/log Vivado thô hoặc dump ILA.
- Dùng API Vivado và xuất báo cáo kiểm kê ngắn, không phải báo cáo triển khai.
- Không chạy synthesis/implementation hoặc nạp board.

## Kết quả cuối
- Smoke test PASS, source prepare hai lần, cấu hình probe/clock và net cũ đều đúng.
- Báo cáo API: `build/security/hop_ila_review_1792045002_30596/before.txt`, `after.txt`.
- `python scripts/run_tests.py`: 6/6 PASS.
- `tests/test_hop_hw_scripts.tcl`: MOCK_PASS; dữ liệu giả lập có nhãn MOCK_ONLY.
- Đây là kiểm tra thiết lập, chưa phải capture phần cứng.
