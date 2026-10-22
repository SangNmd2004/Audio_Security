# Chỉ Mục Tài Liệu Lịch Sử & Kết Quả Thực Nghiệm Cũ (Legacy Docs)

Cập nhật lần cuối: 2026-10-15 | Dành cho tra cứu chuyên sâu (Agent làm việc thông thường không cần đọc)

## 1. Báo cáo Kiến trúc & Bàn giao Hệ thống
- [BAO_CAO_KIEN_TRUC_HE_THONG.md](BAO_CAO_KIEN_TRUC_HE_THONG.md): Báo cáo toàn diện đề tài tốt nghiệp về kiến trúc phần cứng và lý thuyết.
- [AI_HANDOVER_SPECIFICATION.md](AI_HANDOVER_SPECIFICATION.md): Đặc tả bàn giao chi tiết cho AI agent với các phát hiện lỗi mật mã ban đầu.
- [DOCS_AND_CONTEXT_GUIDE.md](DOCS_AND_CONTEXT_GUIDE.md): Bản hướng dẫn nguyên lý tổ chức tài liệu và quản lý context < 100K token.

## 2. Kết quả Đo Kiểm Thực Nghiệm Phần Cứng
- [SD_AUDIO_PASS_BASELINE.md](SD_AUDIO_PASS_BASELINE.md): Mốc kiểm thử thành công vòng lặp âm thanh thẻ nhớ SD qua DMA.
- [SD_AUDIO_REKEY_TEST.md](SD_AUDIO_REKEY_TEST.md): Kịch bản kiểm thử đổi khóa liên tục khi truyền âm thanh.
- [HOPPING_KIT_TEST_GUIDE.md](HOPPING_KIT_TEST_GUIDE.md): Hướng dẫn đo kiểm thực địa chuỗi nhảy tần trên kit ZC702.
- [ADPCM_LOOPBACK_FIX.md](ADPCM_LOOPBACK_FIX.md): Nhật ký sửa lỗi xung TLAST và giải mã ADPCM.

## 3. Khối TRNG & Đánh Giá Entropy NIST SP 800-90B
- [TRNG_NIST_RESULTS.md](TRNG_NIST_RESULTS.md): Kết quả đánh giá bộ Ring-Oscillator TRNG (0.853 bit/sample non-IID min-entropy).
- [TRNG_NIST_NEXT_STEPS.md](TRNG_NIST_NEXT_STEPS.md): Hướng dẫn cài đặt công cụ NIST SP 800-90B trên MSYS2/Windows.
- [SECURITY_ZC702_TRNG_GUIDE.md](SECURITY_ZC702_TRNG_GUIDE.md): Ràng buộc Pblock và thiết kế Ring-Oscillator trên chip XC7Z020.
- [TRNG_AUDIT_AND_LOOPBACK_GUIDE.md](TRNG_AUDIT_AND_LOOPBACK_GUIDE.md): Hướng dẫn kiểm tra và đọc thanh ghi TRNG từ UART/Vitis.
- `TRNG_CAPTURE_*.json`, `uart_sd.txt`: Log dữ liệu thô phục vụ kiểm chứng chéo.
