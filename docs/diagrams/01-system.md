# 01. Kiến trúc hệ thống và ranh giới kiểm chứng

Đối chiếu 22/10/2026. Đây là luồng chức năng, không thay thế sơ đồ nối dây BD/pinout.
Nguồn: [worker SD](../../sd_stream_worker.c), [DMA](../../sg_xilinx.c),
[model audio](../../scripts/audio_reference.py), [DUC](../features/duc-chain.md).

## Đường dữ liệu

![Đường dữ liệu PS, DDR, PL và nhánh analog](svg/01-system-data.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    SD["SD: WAV PCM16"] --> READ["PS / ARM: đọc từng block, scale mẫu"]
    READ --> TX["DDR: pool TX riêng, 8 buffer"]
    TX --> ENC["PL: DMA MM2S → ADPCM encoder 4-bit"]
    ENC --> CCM["PL: TX AES-CCM, khung 44 byte"]
    CCM --> RX["Loopback số: RX kiểm header và Tag"]
    RX -- "Chỉ sau VERIFY thành công" --> DSP["PL: ADPCM decoder → FIR → DMA S2MM"]
    DSP --> POOL["DDR: pool RX riêng, 8 buffer"]
    POOL --> WRITE["PS / ARM: ghi TMP, kiểm điều kiện hoàn tất"]
    WRITE --> WAV["Đường thành công: rename sang WAV"]
    CCM -. "Nhánh phát, khác đường loopback" .-> DUC["PL: BPSK → RRC/CIC → trộn DDS → LVDS"]
    DUC -. "Cần phần cứng và phép đo riêng" .-> DAC["DAC3171 ngoài ZC702 → IF analog"]
    classDef ps fill:#eaf4ff,stroke:#4677a7,color:#17314d
    classDef mem fill:#e7f4ec,stroke:#528269,color:#214331
    classDef pending fill:#fff3dc,stroke:#a47a28,color:#614514
    class READ,WRITE ps
    class TX,POOL mem
    class DUC,DAC pending
```

</details>

DMA là IP trong PL; ARM quản lý descriptor, cache và file. DDR chứa dữ liệu, không xử lý codec.
ADPCM/FIR là các khối khác nhau: FIR thuộc đường phục hồi sau decoder trong loopback này.
Tên ADPCM ở đây chỉ codec dự án; chưa gắn nhãn tương thích IMA ADPCM.
Hai pool có ownership riêng; xem [lưu đồ streaming](06-streaming.md) để thấy nhánh lỗi hiện tại.

## Điều khiển, khóa và nhảy tần

![Điều khiển phiên, khóa và hopping](svg/01-system-control.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    ARM["PS / ARM: KEM cục bộ, HKDF, scheduler"]
    ARM --> ENC["k_enc active/pending → TX CCM và RX CCM"]
    ARM --> HOP["k_hop active/pending → PRF"]
    SLOT["Bộ đếm slot / epoch32"] --> ENC
    SLOT --> HOP
    HOP --> CDC["Chuyển điều khiển qua CDC"]
    CDC --> FTW["Hopper / FTW → DDS, miền 200 MHz"]
    FTW --> MIX["Trộn với tín hiệu baseband đã định hình"]
    ARM -. "AXI-Lite / DMA API" .-> CTL["Cấu hình PL; quản lý ring và cache"]
```

</details>

- Profile SG có FCLK0 = 20 MHz, FCLK1 = 200 MHz theo [receipt](../results/SG_BOARD_PASS_20261020.md).
  FCLK là clock cấp cho PL, không phải tần số chạy Cortex-A9.
- Clock 20 MHz dùng cho đường điều khiển/audio/CCM của profile này; hopper/DDS dùng miền 200 MHz.
  Không suy tốc độ audio hoặc tốc độ ký hiệu từ clock FCLK.
- Slot rekey trong cấu hình đo là 10 ms; lưới rekey 16 slot tương ứng 160 ms.
  Đây là cấu hình bài đo, không phải mọi chế độ đều cố định 100 hop/s.
- Quan hệ khóa/slot là logic, không khẳng định pin hoặc kết nối IP cụ thể.
- IF thiết kế 10–90 MHz chưa phải phép đo phổ analog của bộ SG hiện tại.

## Phần đã có và phần còn mở

| Phạm vi | Kết luận được phép dùng |
|---|---|
| Board một ZC702 | SD block streaming + loopback số + 3 rekey đã có receipt |
| Hai vai trò HOST | Có mô hình TX/RX trên cùng PC; chưa có transport live giữa hai thiết bị |
| RX phát ra DMA | Có gate theo Tag/header; plaintext trước VERIFY chỉ ở nội bộ RX |
| Xuất WAV khi lỗi | Còn GAP cleanup/sync/tail; không suy từ một ca PASS thành bảo đảm mọi lỗi |
| DAC/IF/OTA | Cần nối bo và phép đo; không suy từ CRC số sang chất lượng phổ hoặc liên kết RF |
| Audio 48 kHz | Là tốc độ mẫu tệp/mục tiêu pacing; burst nhanh hơn thời gian thực chưa chứng minh pacing |
