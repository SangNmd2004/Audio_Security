# Task: TASK-001 Tách Khóa k_hop / k_enc & Thêm Nhãn Phân Tách Miền

## Mục tiêu
Khắc phục lỗ hổng va chạm đầu vào AES giữa PRF sinh hop và CTR mã hóa audio khi `epoch=0, slot=2*seq`. Tách riêng 2 khóa `k_hop` và `k_enc` trong thanh ghi phần cứng PL và thêm bit phân tách miền vào vector đầu vào AES.

## Tài liệu & Mã nguồn liên quan
- **Doc tính năng cần đọc:** `docs/features/key-mgmt.md`, `docs/features/stream-cipher.md`
- **File cần đọc (tối đa 5 file):**
  1. `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v`
  2. `vitis_main_custom_board.c`
  3. `security_registers.h`
- **File được phép sửa (tối đa 5 file):**
  1. `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v`
  2. `vitis_main_custom_board.c`
  3. `security_registers.h`

## Ngoài phạm vi
- Chưa thay đổi lõi `aes_top.v` hoặc thay đổi kiến trúc AXI DMA.

## Tiêu chí hoàn thành (Done Criteria)
- RTL simulation: `python tests/test_security_crypto.py` kiểm tra không còn bất kỳ va chạm nào giữa PRF và CTR -> PASS.
- Giới hạn dòng: `python scripts/check_loc.py` -> 0 FAIL.

## Ràng buộc & Bất biến kỹ thuật
- Đầu vào CTR: `{1'b0, 95'd0, seq_counter[31:0]}` dùng `k_enc`.
- Đầu vào PRF: `{1'b1, 95'd0, hop_slot_index[31:0]}` dùng `k_hop`.
- `k_hop` và `k_enc` phải nạp vào 2 ngân hàng thanh ghi Pending riêng biệt.

## Thủ tục sau khi xong
- Cập nhật `docs/features/key-mgmt.md` và `docs/features/stream-cipher.md`.
- Đánh dấu ERR-01 là RESOLVED trong `docs/status/STATUS.md`.
