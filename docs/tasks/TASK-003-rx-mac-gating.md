# Task: TASK-003 Triển Khai Gating MAC Tại Phía Thu Loopback

## Mục tiêu
Khắc phục lỗi tại `loopback_rx_wrapper.v` (dòng 186 `ST_DROP_MAC`) khi bỏ qua Tag MAC và xuất bản rõ ra ngoài trước khi xác thực. Bổ sung hàng đợi FIFO lưu tạm bản rõ, thực hiện so khớp Tag 128-bit, và chỉ cho phép xuất bản rõ khi Tag hợp lệ.

## Tài liệu & Mã nguồn liên quan
- **Doc tính năng cần đọc:** `docs/features/stream-cipher.md`, `docs/features/framing.md`
- **File cần đọc (tối đa 5 file):**
  1. `project_3.srcs/sources_1/new/loopback_rx_wrapper.v`
  2. `project_3.srcs/sim_1/new/tb_aes_loopback.v`
- **File được phép sửa (tối đa 5 file):**
  1. `project_3.srcs/sources_1/new/loopback_rx_wrapper.v`

## Ngoài phạm vi
- Không thay đổi giao diện AXI-Stream ngõ ra sang bộ giải mã ADPCM.

## Tiêu chí hoàn thành (Done Criteria)
- Testbench RTL: Thử nghiệm truyền gói sai Tag MAC -> Kiểm tra không có bất kỳ mẫu dữ liệu nào được đẩy ra `m_axis_tdata` (`m_axis_tvalid` giữ 0).
- Giới hạn dòng: `python scripts/check_loc.py` -> 0 FAIL.

## Ràng buộc & Bất biến kỹ thuật
- Bản rõ phải bị giữ lại trong FIFO cho đến khi nhận đủ và kiểm tra khớp 16 byte MAC Tag.
- Nếu Tag không khớp, xóa sạch FIFO và kích hoạt cờ báo lỗi xác thực.

## Thủ tục sau khi xong
- Cập nhật `docs/features/stream-cipher.md`.
- Đánh dấu ERR-03 là RESOLVED trong `docs/status/STATUS.md`.
