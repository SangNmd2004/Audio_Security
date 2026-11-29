# 06. Streaming N=8: hai pool và worker cooperative

Nguồn: [worker](../../sd_stream_worker.c), [ledger](../../sg_ownership.c),
[adapter](../../sg_xilinx.c), [file I/O](../../audio_ram_file.c). Rà soát22/10/2026.
Pool TX và RX độc lập, mỗi pool 8 × 16 KiB = 128 KiB; ring tối đa 4 BD/kênh.

## Vòng đời buffer: không gộp TX với RX

![Vòng đời buffer TX](svg/06-buffer-tx.svg)

<details><summary>Mã Mermaid TX</summary>

```mermaid
stateDiagram-v2
    [*] --> FREE
    FREE --> SD_READING: Acquire TX
    SD_READING --> TX_READY: Read và commit vào FIFO
    TX_READY --> DMA_ACTIVE: Pop FIFO và submit MM2S
    DMA_ACTIVE --> FREE: Reap TX completion
```

</details>

![Vòng đời buffer RX](svg/06-buffer-rx.svg)

<details><summary>Mã Mermaid RX</summary>

```mermaid
stateDiagram-v2
    [*] --> FREE
    FREE --> DMA_ACTIVE: Post S2MM
    DMA_ACTIVE --> RX_VERIFIED: Reap BD hợp lệ và invalidate cache
    RX_VERIFIED --> SD_WRITING: Pop FIFO rx_write_queue
    SD_WRITING --> FREE: Ghi block vào TMP xong
```

</details>

`RX_VERIFIED` là tên trạng thái ledger; MAC được phần cứng gate, PS còn kiểm auth_error riêng.
TX completion trả TX buffer ngay, không đợi RX/SD ghi xong. RX chỉ FREE sau writer.
FIFO lưu thứ tự ready/write; buf_idx được quay vòng, không đồng nghĩa với sequence của wire.

## Vòng điều phối

![Khởi tạo và vòng worker](svg/06-worker.svg)

<details><summary>Mã Mermaid worker</summary>

```mermaid
flowchart TD
    A["Mount; mở WAV/TMP; tạo pool"] --> B["Prime; post RX trước TX; start SG và scheduler"]
    B --> C["Đọc SD; reap TX rồi RX"]
    C --> D{"DMA/MAC lỗi hoặc timeout?"}
    D -- "Không" --> E["Poll rekey; post RX rồi TX; ghi TMP; sleep 50 us"]
    E --> F{"Đủ số block đã ghi?"}
    F -- "Chưa" --> C
    F -- "Đủ" --> G["Sang kiểm hoàn tất ở sơ đồ dưới"]
    D -- "Có" --> X["Sang failed ở sơ đồ dưới"]
    B -. "Lỗi khởi tạo" .-> X
    C -. "Lỗi I/O hoặc reap" .-> X
    E -. "Lỗi rekey, submit hoặc ghi" .-> X
    classDef fail fill:#fde9e7,stroke:#b84a41,color:#63241e
    class X fail
```

</details>

## Kiểm hoàn tất và cleanup hiện tại

![Hoàn tất, commit và GAP trên nhánh lỗi](svg/06-commit.svg)

<details><summary>Mã Mermaid hoàn tất</summary>

```mermaid
flowchart TD
    A["Kiểm ra_finish và số rekey nếu có"] --> B{"auth_err = 0 và auth_ok > 0?"}
    B -- "Có" --> C{"sgx_close thành công?"}
    C -- "Có" --> D["worker_finish: đóng reader; kiểm count, size, CRC; rename"]
    D -- "Thành công" --> E["COMPLETE; unmount SD"]
    A -. "Lỗi" .-> X["failed"]
    B -- "Không" --> X
    C -- "Không" --> X
    D -. "Lỗi" .-> X
    X --> Y["Thử sgx_close; abort_flag; abort crypto"]
    Y --> Z["Unmount; in FAIL; trả về"]
    Z -. "GAP trong mã" .-> Q["Thiếu finish/close/unlink TMP ở nhánh này"]
    classDef fail fill:#fde9e7,stroke:#b84a41,color:#63241e
    class X,Y,Z,Q fail
```

</details>

## Những giới hạn không được che bằng sơ đồ

- Worker ARM gọi read/write đồng bộ theo vòng lặp; không phải hai SD task chạy song song/FreeRTOS.
- Backpressure ngừng cấp TX mới khi RX free<2; các BD đã giao phần cứng vẫn có thể đang chạy.
- `8×85.333ms=682.667ms` chỉ là thời lượng audio danh nghĩa, không phải bảo đảm chịu stall.
- Test stall hiện bỏ qua writer theo số vòng, không tiêm sleep 85–512 ms vào SD thật.
- Cleanup orphan được định nghĩa trong harness test, chưa có lời gọi startup tương ứng trong main C.
- Nhánh lỗi bỏ qua kết quả sgx_close, không gọi worker_finish; chưa bảo đảm DMA quiesce/TMP sạch.
- `writer_finish` hiện bỏ qua mã trả về f_sync/f_close; lưu đồ không tuyên bố đã xử lý lỗi đó.
- Final guard chưa đối chiếu auth_ok với số frame kỳ vọng hoặc last_seq với đích; cần task riêng.
- Số block hiện là ceil(N/4096); writer bỏ 28 mẫu đầu rồi trim về N. Cần kiểm file sát biên block:
  nếu N chia hết 4096, mã chưa tạo thêm block để bù 28 mẫu đầu đã bỏ.
- Fixture N=1,248,533 có 747 mẫu pad: 28 mẫu đầu +719 mẫu cuối bị loại, không phải số mẫu bị mất.

Đây là lưu đồ mã hiện tại kèm GAP, không phải bản sửa firmware.
