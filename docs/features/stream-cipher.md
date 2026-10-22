# Mã Hóa Luồng & Xác Thực Dữ Liệu (Stream Cipher & MAC)
Cập nhật lần cuối: 2026-10-15 | Trạng thái: Đang nâng cấp (Sửa lỗi phân tách miền & Gating phía thu)

## Mục đích
Bảo vệ tính bí mật và toàn vẹn của payload âm thanh ADPCM. Sử dụng thuật toán AES-128 chế độ Counter (CTR) để tạo dòng Keystream XOR với bản rõ, kết hợp khối tính MAC để chống giả mạo dữ liệu.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v` | 385 | Tạo Keystream AES-CTR, XOR bản rõ và sinh Tag MAC phía phát |
| `project_3.srcs/sources_1/new/loopback_rx_wrapper.v` | 240 | Nhận khung, giải mã AES-CTR và tách Tag MAC phía thu |
| `project_3.srcs/sources_1/new/aes_top.v` | 290 | Lõi mã hóa khối AES-128 phần cứng |

## Giao diện
- **Cổng tín hiệu:** `s_axis_tdata[31:0]`, `s_axis_tvalid`, `m_axis_tdata[31:0]`, `m_axis_tvalid` (miền 50 MHz).
- **Thanh ghi điều khiển:** `0x40020024-0x30` (Khóa Enc Pending), `0x40020034-0x38` (Session Nonce).

## Bất biến mật mã
1. Không bao giờ dùng lại cặp (Khóa, Nonce). Bộ đếm `seq_counter` tuyệt đối không được lặp lại hoặc reset về 0 khi vẫn dùng cùng một khóa mật.
2. **Phân tách miền (Domain Separation):** Khối đầu vào 128-bit của AES-CTR phải có nhãn định danh khác biệt với khối đầu vào của AES PRF (ví dụ: gán cứng bit MSB = 0 cho CTR và MSB = 1 cho PRF).
3. **Khóa ngõ ra phía thu (RX Gating):** Không được xuất bản rõ ra ngoài (kéo `m_axis_tvalid = 1`) trước khi kiểm tra Tag MAC thành công. Nếu Tag sai, toàn bộ gói phải bị hủy bỏ.

## Cấu trúc Khối Mã Hóa & Phân Tích Lỗ Hổng Va Chạm
```text
[Đầu vào CTR cũ]: { 96'd0, seq_counter[30:0], current_epoch }
[Đầu vào PRF cũ]: { 95'd0, current_epoch, hop_slot_index[31:0] }
-> Nguy cơ: Khi current_epoch = 0 và hop_slot_index = 2 * seq_counter, hai đầu vào TRÙNG NHAU 100%!
   Do dùng chung khóa, Keystream trùng Ciphertext của PRF -> Lộ 6-bit bản rõ qua tần số hop!

[Khắc phục mới]:
- Đầu vào CTR: { 1'b0, 95'd0, seq_counter[31:0] } cùng khóa k_enc
- Đầu vào PRF: { 1'b1, 95'd0, hop_slot_index[31:0] } cùng khóa k_hop
```

## Cách kiểm thử
- Kiểm tra tính độc lập Keystream: `python tests/test_security_crypto.py` (Kỳ vọng: 0 va chạm giữa PRF và CTR).
- Mô phỏng giải mã Loopback: `python tests/run_adpcm_stream.py` (Kỳ vọng: giải mã đúng 100% âm thanh).

## Lỗi đã biết & Việc dang dở
- Phía thu `loopback_rx_wrapper.v` tại dòng 186 (`ST_DROP_MAC`) bỏ qua MAC mà không so khớp và đẩy bản rõ ra trước khi kiểm tra tag. (Đang sửa theo TASK-003).
- Cấu trúc MAC hiện tại là ECB 1-block trên bản rõ, chưa phải CBC-MAC chuẩn CCM.

## Ngoài phạm vi
- Chưa hỗ trợ dữ liệu xác thực bổ sung ngoài (AAD - Additional Authenticated Data).
