# AES Mode Findings (Giai đoạn 0)

## Kết luận
Khối mã hóa AES hiện tại (`aes_stream_top_en.v` kết hợp `aes_top_en.v`) đang chạy ở chế độ **ECB (Electronic Codebook)**.

## Bằng chứng
Tại file RTL `project_3.srcs\sources_1\new\aes_stream_top_en.v`, luồng dữ liệu vào (ADPCM) được gom đủ 128-bit vào thanh ghi `buffer_plaintext` (trạng thái `STATE_PACK_IN`). Sau đó, thanh ghi này được đưa trực tiếp vào ngõ vào `plaintext` của IP lõi `aes_top_en.v`. Trong `aes_top_en.v`, dữ liệu đầu vào này được XOR thẳng với khóa AES ở trạng thái IDLE: `current_state_reg <= plaintext ^ key;`.
Không có bất kỳ cơ chế phản hồi (feedback) nào từ khối cipher trước đó, cũng không có thanh ghi bộ đếm (counter/nonce) nào được sử dụng. Mỗi khối 128-bit ADPCM được mã hóa độc lập hoàn toàn. Do đó, đây chính xác là chế độ ECB.

## Hành động tiếp theo
Chế độ ECB không an toàn cho truyền âm thanh vì nó làm lộ cấu trúc bản rõ. Đồng thời, ECB không thể dùng làm bộ sinh PRF (Pseudorandom Function) cho bộ nhảy tần. 
**Bắt buộc phải thay đổi khối `aes_stream_top_en.v` sang chế độ mã hóa xác thực (AEAD), cụ thể là CTR + CMAC hoặc CCM** như đã phân tích trong Giai đoạn 1. Việc chuyển sang CTR chỉ cần sử dụng chiều mã hóa (encrypt direction) của lõi AES. Mọi khối giải mã độc lập có thể bị gỡ bỏ để tiết kiệm tài nguyên.
