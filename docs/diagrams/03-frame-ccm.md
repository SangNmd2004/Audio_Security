# 03. Khung số V3 và thuật toán AES-CCM

Nguồn: [TX RTL](../../rtl/aes_ccm_stream_wrapper_v3.v): 139–170,
[RX RTL](../../rtl/loopback_rx_wrapper_v3.v): 125–181. Đối chiếu 22/10/2026.

## Định dạng khung: 44 byte, 11 word32

| Offset byte | Độ dài | Trường |
|---|---: |---|
|0–3|4|epoch32, big-endian|
|4–7|4|sequence32, big-endian|
|8–11|4|slot32, big-endian|
|12–27|16|ciphertext của32 mã ADPCM4-bit|
|28–43|16|Tag CCM|

Header12 byte đi rõ và là AAD; TLAST ở word cuối của Tag. Session ID nằm trong context.
`N = session_id64 || sequence32`; `H = epoch32 || sequence32 || slot32`.

![Đường tạo ciphertext và Tag](svg/03-frame-ccm.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    P["P: 32 mã ADPCM = 16 byte"]
    H["H: epoch, sequence, slot = 12 byte"]
    N["N: session_id và sequence = 12 byte"]
    N --> B0["B0 = 0x7A, N, length 16"]
    B0 --> X1["X1 = AES k_enc của B0"]
    H --> B1["B1 = 0x000C, H, 2 byte zero"]
    X1 --> X2["X2 = AES k_enc của X1 XOR B1"]
    B1 --> X2
    X2 --> X3["X3 = AES k_enc của X2 XOR P"]
    P --> X3
    N --> S0["S0 = AES k_enc của counter 0"]
    N --> S1["S1 = AES k_enc của counter 1"]
    X3 --> T["Tag = X3 XOR S0"]
    S0 --> T
    P --> C["Ciphertext = P XOR S1"]
    S1 --> C
    H --> W["Wire: H + Ciphertext + Tag = 44 byte"]
    C --> W
    T --> W
```

</details>

- Hai counter block đều là `0x02 || N || counter24_be`; payload chỉ cần counter1.
- B0 có trường length24_be=16. CBC-MAC chạy trên B0, B1 và **plaintext P**, không trên ciphertext.
- RX cần giải mã P trong buffer nội bộ rồi tính lại Tag; chỉ RELEASE khi Tag/header hợp lệ.
- Không có FIR nội suy trước ADPCM trong đường đóng gói này; codec dự án chưa được xác nhận là IMA.
- Dữ liệu PCM16 từ SD được mở rộng thành word32 cho DMA; một BD 4096 word tương ứng 128 frame.

## Tách miền và số học

`PRF input = 0x80 || zero24 || epoch32 || slot32 || zero32` với khóa k_hop.
MSB khác nhau nằm ở **đầu vào AES**; không phải yêu cầu MSB của hai khóa có giá trị khác nhau.
Sequence tăng xuyên rekey; phải dừng trước khi tái sử dụng sequence dưới cùng key/nonce.

Tải số lý thuyết khi 48k mẫu/s: 48000 × 4 = 192 kb/s; thêm H/Tag thành 528 kb/s.
Chưa gồm pad cuối file, mã đường truyền, preamble, FEC, ARQ hoặc hiệu suất modem/RF.

Tham chiếu: [NIST SP800-38C](https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-38c.pdf).
Xem: [RX gating](05-rx-gating.md), [rekey](04-rekey.md).
