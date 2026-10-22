# Task: TASK-002 Thay Thế LCG Bằng Nguồn RO-TRNG Cho randombytes

## Mục tiêu
Loại bỏ thuật toán sinh số giả ngẫu nhiên LCG với hạt giống tĩnh cố định `0xDEADBEEF` trong `mlkem_src/randombytes.c`. Tích hợp nguồn entropy vật lý từ lõi IP Ring-Oscillator TRNG trên PL qua driver `pl_trng.c`.

## Tài liệu & Mã nguồn liên quan
- **Doc tính năng cần đọc:** `docs/features/pqc-kem.md`
- **File cần đọc (tối đa 5 file):**
  1. `mlkem_src/randombytes.c`
  2. `mlkem_src/pl_trng.h`
  3. `security_board_profile.h`
- **File được phép sửa (tối đa 5 file):**
  1. `mlkem_src/randombytes.c`
  2. `security_board_profile.h`

## Ngoài phạm vi
- Không sửa đổi mã nguồn thuật toán lõi ML-KEM-768 (`kem.c`, `indcpa.c`).

## Tiêu chí hoàn thành (Done Criteria)
- Biên dịch C: Thư viện `randombytes()` gọi thành công driver đọc thanh ghi TRNG `0x40050000`.
- Kiểm tra đơn vị: `python tests/test_pl_entropy_provider.py` -> PASS.
- Giới hạn dòng: `python scripts/check_loc.py` -> 0 FAIL.

## Ràng buộc & Bất biến kỹ thuật
- `randombytes()` phải trả về mã lỗi nếu phần cứng TRNG chưa sẵn sàng hoặc có báo động kiểm tra sức khỏe NIST SP 800-90B.
- Không được nạp hạt giống tĩnh trong chế độ vận hành thực tế.

## Thủ tục sau khi xong
- Cập nhật `docs/features/pqc-kem.md`.
- Đánh dấu ERR-02 là RESOLVED trong `docs/status/STATUS.md`.
