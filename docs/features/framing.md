# Cấu Trúc Khung Truyền & Định Thời (Framing, Nonce & Timing)
Cập nhật lần cuối: 2026-10-15 | Trạng thái: Đang chuẩn hóa (Đang giảm overhead và thêm Preamble)

## Mục đích
Định dạng dữ liệu âm thanh số nén và mã hóa thành các khung truyền (frames) có thể nhận dạng, tách gói và bảo vệ toàn vẹn qua kênh truyền vô tuyến.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v` | 385 | Đóng gói Header, Ciphertext và MAC Tag vào khung phát |
| `project_3.srcs/sources_1/new/loopback_rx_wrapper.v` | 240 | FSM tách khung: `ST_UNPACK_HDR`, `ST_UNPACK_DAT`, `ST_UNPACK_MAC` |

## Cấu Trúc Khung Hiện Tại (Mã Nguồn Thực Tế)
```text
|--- 4 Bytes (32b) ---|--- 16 Bytes (128b) ---|--- 16 Bytes (128b) ---|
|     HEADER          |      PAYLOAD          |       MAC TAG         |
| [Epoch 1b, Seq 31b] |   Bản mã ADPCM        |    Xác thực ECB-MAC   |
```
- **Tổng kích thước khung:** 36 Bytes (9 words 32-bit).
- **Phần dư thừa (Overhead):** $(4 + 16) / 36 = \mathbf{55.5\%}$ (lãng phí hơn nửa băng thông cho Header và Tag 128-bit trên mỗi 16-byte dữ liệu).

## Cấu Trúc Nonce Mã Hóa
$$\text{ctr\_nonce} = \{ 96\text{'d0}, \text{seq\_counter}[30:0], \text{current\_epoch}[0] \}$$
- `seq_counter`: Tự động tăng sau mỗi khối 16 bytes.
- Rủi ro hiện tại: `seq_counter` bị reset về 0 khi mất nguồn khởi động lại hoặc khi đổi epoch, gây nguy cơ tái sử dụng Nonce (Two-Time Pad).

## Phân Tích Lệch Tốc Độ Dữ Liệu (Burst-and-Stall)
- **Tốc độ truyền ký hiệu BPSK:** $1.25\text{ Msym/s}$ (nội suy lên 200 MSPS qua RRC x4 và CIC x40).
- **Tốc độ dữ liệu âm thanh ADPCM:** 4-bit @ 44.1 kHz $\approx 176.4\text{ kbps}$ (chênh lệch gấp ~7.1 lần so với tốc độ điều chế).
- **Cơ chế truyền hiện tại:** Dữ liệu đẩy từ ARM qua DMA theo từng chùm tốc độ cao (burst) khi FIFO có dữ liệu, sau đó đứng chờ (stall). Hệ thống chưa đồng bộ luồng liên tục (continuous streaming).

## Bất biến giao thức
1. Nonce không bao giờ lặp lại khi dùng cùng một khóa mật.
2. Hop không được cắt ngang giữa chừng một khối ký hiệu; ranh giới hop phải căn theo ranh giới khung hoặc ranh giới ký hiệu.
3. Bên thu phải có từ mã đồng bộ (Sync Word / Preamble) để định vị đầu khung trên kênh vô tuyến thực.

## Lỗi đã biết & Việc dang dở
- Khung hiện tại CHƯA CÓ Preamble (chuỗi Barker/m-sequence) và CHƯA CÓ mã kiểm tra lỗi CRC-16/32.
- Hop timer kích hoạt độc lập với ranh giới khung và ranh giới ký hiệu BPSK.

## Ngoài phạm vi
- Chưa tích hợp mã sửa sai kênh truyền (FEC - Forward Error Correction).
