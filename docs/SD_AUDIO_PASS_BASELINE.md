# Mốc PASS: loopback âm thanh ADPCM về SD qua đổi khóa

Lưu ngày **15/10/2026**, lúc **09:42:07 UTC+7**. Người dùng xác nhận tất cả
các bước thử đã PASS. Các file đã được sao lưu khỏi thẻ SD và kiểm tra lại từ
chính bản sao lưu.

| Hạng mục | Kết quả |
| --- | --- |
| Board | Zynq ZC702, loopback nội bộ |
| Định dạng | PCM16 mono, 48000 Hz |
| Số mẫu khôi phục | **1248533**, đủ số mẫu đầu vào |
| Số lần đổi khóa | **38** |
| Đối chiếu mô hình codec/FIR độc lập | Mọi mẫu PCM đầu ra khớp |
| Đối chiếu baseline không đổi khóa | **Giống nhau** (`baseline_equal: true`) |
| CRC32 PCM đầu vào | `91b24bc7` |
| CRC32 PCM đầu ra | `8c2eec53` |
| Clipping được firmware ghi nhận | 0 |
| Bitstream Vitis so với bitstream trong XSA | SHA256 khớp |

## Hồ sơ đã đóng gói

- [Thư mục hồ sơ: README](../archive/validated_runs/sd_loopback_20261015_094207_052314/README.md)
- [Gói ZIP](../archive/validated_runs/sd_loopback_20261015_094207_052314.zip)
- [Manifest: đường dẫn gốc, kích thước, SHA256](../archive/validated_runs/sd_loopback_20261015_094207_052314/manifest.json)
- [Báo cáo PASS chạy lại trên bản sao lưu](../archive/validated_runs/sd_loopback_20261015_094207_052314/evidence/verification.json)
- [Biên nhận lưu trữ](results/sd_loopback_20261015_094207_052314.json)

Gói chứa input WAV, output có đổi khóa, baseline WAV, log UART, XSA, bitstream,
ELF lab, cấu hình Vitis launch, thông tin build, bản chụp mã nguồn và kết quả
kiểm thử trên máy tính. `SHA256SUMS.txt` kiểm tra toàn bộ các file hồ sơ.

SHA256 ZIP:

```text
48faabde9e32bf96d95ec2a9c4025e36f4af428b4e9bb5f63ce79543b6df552c
```

SHA256 bitstream:

```text
ab1c7e454a5c1636180cdd1ff853b8b353cfb20fa69e474498d093d988c5cfec
```

SHA256 ELF đã chọn trong Vitis launch:

```text
e3bad5346d428dc860ef90772437f44a6b2d1d9cab5d4686706894c89b815a74
```

Đây là mốc kiểm chứng trên bo cho xử lý file với rekey tại ranh giới khối đã
drain cả hai DMA, giữ trạng thái ADPCM/FIR. ADPCM vẫn có sai số so với PCM gốc.
Mốc này không mở rộng thành xác nhận RF, đổi khóa tùy ý giữa frame, phục hồi
sau mất nguồn hay đánh giá TRNG trên toàn dải điều kiện vận hành. Bản chụp
source được lấy lúc lưu hồ sơ; không khẳng định build lại bitstream sẽ giống
nhau từng bit.

Không sửa các file trong hồ sơ đã đóng gói. Các lần thử sau dùng tên hồ sơ mới.
Thư mục `archive/` được `.gitignore` bỏ qua; tài liệu này và biên nhận JSON ở
`docs/results/` cung cấp chỉ mục lưu vết trong workspace. Không tạo git commit
hay chạy build/nạp bo trong bước lưu hồ sơ.

Hướng dẫn tái kiểm tra: [SD_AUDIO_REKEY_TEST.md](SD_AUDIO_REKEY_TEST.md).
