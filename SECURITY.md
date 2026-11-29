# Security Policy

## Phạm vi chia sẻ

Ngày 29/11/2026, chủ dự án xác nhận giữ `SangNmd2004/Audio_Security` public và cho phép push. Lựa chọn này thay yêu cầu private trước đó.

Chia sẻ nguồn, cấu hình, tài liệu, model/checker và bằng chứng văn bản. Không commit credential, khóa production hoặc bí mật phiên thực tế. Khóa/vector công khai của test phải được phân biệt với khóa production.

WAV, bitstream, XSA, checkpoint, ELF, waveform và build/cache được giữ local, loại khỏi lần upload nguồn. Manifest có thể tham chiếu artifact ngoài repo; cần nhận thêm artifact để tái lập đầy đủ. Public repo không phải chứng nhận an toàn mật mã, entropy, RF hoặc audio live.
