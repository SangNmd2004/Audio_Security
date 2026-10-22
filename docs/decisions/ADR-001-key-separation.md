# ADR-001: Phân Tách Khóa TRANSEC và COMSEC

## Trạng thái
Đã chấp thuận (Accepted) | Ngày: 2026-10-15

## Ngữ cảnh
Trước đây, hệ thống chỉ ghi 1 khóa `k_hop` xuống thanh ghi PL và dùng chung khóa này cho cả bộ sinh chỉ số hop (TRANSEC) và bộ mã hóa dòng audio AES-CTR (COMSEC). Đồng thời, khi `epoch = 0` và `slot = 2 * seq`, đầu vào của PRF và CTR trùng nhau, dẫn tới 6-bit LSB của Keystream bị lộ trực tiếp ra tần số sóng phát RF ngoài không gian.

## Quyết định
1. Phân chia Shared Secret 32-byte của ML-KEM thành 2 khóa 128-bit độc lập thông qua HKDF-Expand-SHA256 với hai nhãn ngữ cảnh khác biệt: `"TRANSEC_HOP_KEY/v2"` và `"COMSEC_PAYLOAD_KEY/v2"`.
2. Mở rộng thanh ghi PL thành 2 ngân hàng khóa Pending riêng: `SEC_TX_HOP_PENDING` (offset `0x10`) và `SEC_TX_ENC_PENDING` (offset `0x24`).
3. Gán cứng nhãn phân tách miền (Domain Separation Bit) tại bit MSB của khối đầu vào AES 128-bit: MSB = `1` cho PRF Hop, MSB = `0` cho CTR Payload.

## Hệ quả
- Triệt tiêu hoàn toàn khả năng va chạm đầu vào và rò rỉ Keystream qua tần số hop.
- Tăng thêm 128-bit thanh ghi trong PL, nhưng tài nguyên tiêu tốn không đáng kể (< 0.2% LUT/FF).
