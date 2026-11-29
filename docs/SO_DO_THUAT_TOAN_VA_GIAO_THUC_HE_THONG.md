# Sơ đồ thuật toán và giao thức hệ thống

PQ-keyed FHSS Audio Link — ZC702. Rà soát theo mã nguồn ngày **22/10/2026**.
Các hình SVG có thể mở trực tiếp; mỗi trang giữ mã Mermaid để sửa và tái tạo hình.
12 sơ đồ dùng chung [cấu hình render](diagrams/render-config.json); mỗi trang dưới 120 dòng.
Đợt này chỉ sửa tài liệu/hình, không thay RTL, firmware hay bitstream.

## Chọn sơ đồ cần xem

| Trang | Nội dung và điểm cần đọc đúng |
|---|---|
| [01. Kiến trúc hệ thống](diagrams/01-system.md) | PS/DDR/PL, đường loopback và nhánh DAC/IF |
| [02. Thiết lập phiên](diagrams/02-session.md) | KEM cục bộ trên ARM; mô hình hai vai trò HOST riêng biệt |
| [03. Khung và AES-CCM](diagrams/03-frame-ccm.md) | Offset 44 byte, AAD/nonce, CBC-MAC và CTR |
| [04. In-flight rekey](diagrams/04-rekey.md) | RX ARM trước TX; TX switch theo slot, RX promote sau frame hợp lệ |
| [05. RX gating](diagrams/05-rx-gating.md) | Giải mã nội bộ → kiểm Tag/header → RELEASE hoặc loại frame |
| [06. SD multi-buffer](diagrams/06-streaming.md) | Hai pool TX/RX, ownership, worker và nhánh lỗi còn thiếu cleanup |
| [07. Vòng đời khóa](diagrams/07-key-lifecycle.md) | HKDF firmware hiện tại và ratchet thử nghiệm trên PC |

![Tổng quan đường dữ liệu](diagrams/svg/01-system-data.svg)

## Quy ước và phạm vi

- **BOARD:** receipt thực nghiệm kit; **SIM:** mô phỏng RTL; **HOST:** test/mô hình trên PC.
- Mũi tên nét liền biểu diễn luồng hoặc quan hệ trong mã; nét đứt có nhãn giải thích phạm vi.
- Nhánh màu đỏ trong lưu đồ worker là đường lỗi và GAP, không biểu diễn xử lý đã hoàn chỉnh.
- Khung 44 byte là giao diện số V3; chưa bao gồm preamble, đồng bộ slot OTA, FEC hay ARQ.
- Không dùng mô hình hai vai trò PC làm bằng chứng đã truyền trực tiếp ZC702–PC hoặc hai board.
- Số liệu CRC/audio của loopback không xác nhận phổ DAC, chất lượng RF hay pacing 48 kHz.

## Các chỉnh sửa cốt lõi

1. Đặt AXI DMA trong PL; ARM điều khiển SD, ring, cache, phiên khóa và scheduler.
2. Vẽ đúng CCM: MAC trên plaintext; RX có plaintext nội bộ trước VERIFY nhưng không phát ra ngoài.
3. Tách thời điểm TX đổi khóa theo slot khỏi thời điểm RX nhận frame hợp lệ và promote pending.
4. Tách vòng đời TX buffer và RX buffer; không gộp thành một chu trình ownership.
5. C hiện giữ master HKDF; ratchet Python chưa chứng minh PFS của firmware/giao thức.
6. Bỏ cam kết chịu stall cố định và không gap khi chưa có timestamp thực nghiệm tương ứng.
7. Đánh dấu thiếu cleanup TMP, kiểm lỗi sync/close và trường hợp đuôi audio sát biên block.

Xem [bảng đối chiếu mã và các sai lệch](results/DIAGRAM_AUDIT_20261022.md),
[báo cáo kiến trúc](BAO_CAO_KIEN_TRUC_HE_THONG.md) và
[đánh giá theo mức bằng chứng](BAO_CAO_DANH_GIA_HE_THONG_20261020.md).
