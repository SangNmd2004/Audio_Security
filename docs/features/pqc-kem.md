# Trao Đổi Khóa Hậu Lượng Tử (PQC ML-KEM-768 & KDF)
Cập nhật lần cuối: 2026-10-15 | Trạng thái: Đang chuẩn hóa (Tích hợp nguồn RO-TRNG & HKDF chuẩn)

## Mục đích
Thiết lập bí mật chia sẻ (Shared Secret - 32 bytes) an toàn trước các cuộc tấn công của máy tính lượng tử trong tương lai. Sử dụng thuật toán ML-KEM-768 (chuẩn NIST FIPS 203) chạy trên CPU ARM Cortex-A9 và dẫn xuất 2 khóa phiên độc lập bằng hàm HKDF.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `mlkem_src/kem.c` | 135 | Cài đặt thuật toán ML-KEM-768 (`crypto_kem_keypair`, `enc`, `dec`) |
| `mlkem_src/randombytes.c` | 45 | Nguồn cấp entropy cho KeyGen và Encaps (Đang chuyển từ LCG sang RO-TRNG) |
| `rtl/security_trng_axi.v` | 210 | Lõi IP phần cứng Ring-Oscillator TRNG trên PL (0.853 bit/sample) |
| `vitis_main_custom_board.c` | 573 | Gọi chu trình KEM, dẫn xuất khóa qua HKDF và nạp khóa xuống PL |

## Giao diện & Kích thước Mật mã
- Khóa công khai (`pk`): 1,184 bytes.
- Khóa bí mật (`sk`): 2,400 bytes (lưu trong RAM DDR của ARM).
- Bản mã đóng gói (`ct`): 1,088 bytes.
- Bí mật chia sẻ (`ss`): 32 bytes.
- Dẫn xuất khóa HKDF-Expand-SHA256:
  - $k_{\text{hop}} = \text{HKDF-Expand}(ss, \text{"TRANSEC\_HOP\_KEY/v2"}, 16)$
  - $k_{\text{enc}} = \text{HKDF-Expand}(ss, \text{"COMSEC\_PAYLOAD\_KEY/v2"}, 16)$

## Bất biến mật mã
1. **Entropy thật sự:** `randombytes()` không được dùng bộ sinh số giả ngẫu nhiên với hạt giống tĩnh cố định trong các bài đo kiểm cuối; phải lấy entropy từ lõi phần cứng RO-TRNG trên PL.
2. **Xóa bộ nhớ nhạy cảm:** Ngay sau khi giải nén và dẫn xuất khóa xong, các mảng bộ nhớ chứa `sk`, `ss`, `k_hop`, `k_enc` trên ARM phải được xóa sạch bằng hàm `security_zero()`.
3. **Phân biệt chuẩn:** Thuật toán là ML-KEM-768 (FIPS 203), không phải Kyber Round 3 cũ.

## Cách kiểm thử
- Kiểm tra tính ngẫu nhiên TRNG: `python scripts/run_nist_assessment.py` (Kỳ vọng: Đạt SP800-90B min-entropy $\ge 0.5$ bit/mẫu).
- Kiểm tra chu trình KEM: Chạy menu phím 6 trên Vitis (Kỳ vọng: `memcmp(ss_tx, ss_rx, 32) == 0`).
- Kiểm tra vector chuẩn: Đối chiếu với NIST ACVP Known Answer Tests (KAT).

## Lỗi đã biết & Việc dang dở
- File `randombytes.c` hiện dùng LCG với seed tĩnh `0xDEADBEEF`, làm khóa có thể đoán trước. (Đang sửa theo TASK-002).
- Thời gian KeyGen/Encaps/Decaps trong báo cáo cũ (< 50 ms) là ước lượng; cần đo thực nghiệm với bộ đếm chu kỳ `XTime_GetTime()`.

## Ngoài phạm vi
- Chưa tách 2 trạm phát và thu độc lập qua mạng (hiện đang kiểm chứng trên cùng 1 CPU ARM theo cơ chế Single-Node Loopback).
