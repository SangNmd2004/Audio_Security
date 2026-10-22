# Kết quả security v2 — kiểm chứng offline

Phần sửa mã và kiểm thử offline đã hoàn tất. Theo yêu cầu người dùng, không chạy
thêm synthesis, implementation hay build Vitis. Các lượt dưới đây đã hoàn thành
trước khi bàn giao lại việc build cho người dùng; chưa kết nối hoặc nạp bo.

| Đầu việc | Kết quả |
|---|---|
| HKDF, hai khóa riêng, phân tách PRF/CTR | Đã sửa và kiểm thử |
| CCM cố định 16-byte, AAD header, RX gating | PASS đối chiếu AESCCM độc lập |
| Tag/header/ciphertext/khóa sai, replay, khung cụt, timeout | PASS, không xuất bản rõ |
| Rekey TX tại biên khung, nonce không quay vòng | PASS |
| HMAC-DRBG, lỗi entropy/reseed truyền tới ML-KEM | PASS |
| HMAC/HKDF vector, ML-KEM loopback và implicit rejection | PASS; chưa phải ACVP/FIPS certification |
| BPSK 32 bit/word, zero idle, backpressure | PASS |
| FTW 28-bit, 64 kênh phủ dải, dwell theo clock thực | PASS |
| PRF và XPM CDC với pha clock thay đổi tương đối | 10.000 mẫu PASS |
| Vivado synthesis/implementation/XSA | Hoàn thành |
| Timing sau route | WNS +0,136 ns; WHS +0,021 ns; 0 endpoint vi phạm |
| DRC | 0 lỗi; còn cảnh báo DSP/IP trong report |
| CDC | 0 Unsafe, 0 Unknown, 0 thiếu ASYNC_REG; các endpoint được phân loại Safe |
| Vitis platform/BSP và clean-build final1 | Log kết thúc SECURITY_VITIS_BUILD_PASS |

Tài nguyên sau route: 15.907 LUT (29,90%), 20.778 FF (19,53%), 31 DSP, 9,5 BRAM tile.
Clock BD thực tế: FCLK0=20 MHz, FCLK1=200 MHz. Không nâng FCLK0 lên 50 MHz.

Artifact:

- `build/security/security_v2.xsa`
- `build/security/vivado/security_v2.runs/impl_1/design_1_wrapper.bit`
- `D:/VitisFinal/final1/Debug/final1.elf`
- `build/security/firmware/final1_security_v2.elf` (build ARM GCC riêng)
- `build/security/vivado/timing_summary.rpt`, `cdc_details.rpt`, `drc.rpt`
- `build/security/crypto_results.json`, `rtl/simulation.log`, `frequency/results.txt`

Nguồn entropy/TRNG Zynq thực **chưa được tích hợp/đánh giá**. Provider mặc định
trên bare-metal trả lỗi và hệ thống từ chối tạo khóa. Cần nguồn đã đánh giá và
health tests trước khi dùng trên bo; không dùng provider deterministic của test.
Chưa kiểm chứng RF, DMA/DSP thật, DAC idle settling hoặc truyền hai node.

Hướng dẫn chạy lại và thanh ghi: [SECURITY_V2_BUILD_GUIDE.md](SECURITY_V2_BUILD_GUIDE.md).
