# 04. Rekey theo slot: TX switch và RX promote

Nguồn: [scheduler](../../rekey_async.c), [driver](../../rekey_v3_hw.c),
[TX](../../rtl/aes_ccm_stream_wrapper_v3.v): 120–145, [RX](../../rtl/loopback_rx_wrapper_v3.v): 125–181.

![Lập lịch và xác nhận rekey](svg/04-rekey.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
sequenceDiagram
    autonumber
    participant PS as ARM scheduler
    participant TX as PL TX SEC3
    participant RX as PL RX SEC3
    Note over PS,RX: DMA tiếp tục chạy, không reset codec, FIR hoặc sequence
    PS->>PS: HKDF chuẩn bị khóa epoch tiếp theo
    PS->>PS: Chọn target cố định, grid 16 slot
    PS->>RX: Stage k_enc, session, epoch, target
    PS->>TX: Stage k_enc, k_hop, session, epoch, target
    PS->>PS: Đọc lại slot, yêu cầu margin ít nhất 8 slot
    PS->>RX: ARM pending
    RX-->>PS: pending hợp lệ
    PS->>TX: ARM pending
    Note over TX: Timer tick làm slot mới đạt target
    TX->>TX: Chốt active enc, hop, epoch, bỏ armed
    Note over TX: Frame đã bắt đầu vẫn giữ frame_key/header cũ
    TX-->>RX: Frame epoch mới, header slot từ target
    PS->>TX: Poll epoch và trạng thái
    TX-->>PS: Đã switch, C activate khóa tương ứng
    RX->>RX: Chọn pending theo epoch, kiểm slot và CCM
    alt Tag và header hợp lệ
        RX->>RX: Promote pending, cập nhật replay state, RELEASE
        RX-->>PS: RX epoch mới, không pending
        PS->>PS: Confirm, chuẩn bị epoch kế tiếp nếu còn
    else Frame lỗi hoặc pending hết hạn
        RX->>RX: Không RELEASE dữ liệu chưa xác thực
        PS->>PS: Khi phát hiện lỗi/deadline: abort phiên
    end
```

</details>

- Stage hoàn tất rồi driver kiểm margin; không tự dời target để che trễ scheduler.
- TX đổi bank ở biên slot; RX promote khi nhận **frame epoch mới đã xác thực**, không cùng một tick chung.
- RX FPGA chỉ có active và pending; không vẽ cửa sổ ba khóa như một tính năng đã có.
- `ra_poll` xác nhận TX và RX bằng các lần đọc; thứ tự quan sát PS/RX có thể khác nhau.
- Dwell mặc định: (199999+1)/20 MHz = 10 ms; grid 16 slot tương ứng 160 ms.
- Deadline scheduler 2 s; lỗi/pending còn ở EOF thì không công nhận hoàn tất.
- busy_mask=3 được lấy tại ARM/lúc quan sát switch; không chứng minh DMA luôn busy mọi chu kỳ.
- RTL chốt thanh ghi active theo clock; không suy ra toàn bộ rekey/chuẩn bị AES mất đúng 50 ns.
- TX không tự xóa mọi pending bank tại switch; frame_key cũ chỉ xóa khi xử lý frame xong/abort.
- Mức gián đoạn cần timestamp/underrun measurement riêng; median 0.13% trong analyzer là mô hình.

Các số slot cụ thể phải gắn đúng receipt của lượt đo; không trộn 37/53/69 với 56/72/88.
