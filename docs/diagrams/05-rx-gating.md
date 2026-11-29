# 05. RX gating: giải mã nội bộ, xác thực, rồi mới RELEASE

Nguồn: [RX RTL](../../rtl/loopback_rx_wrapper_v3.v): 125–195.
Đây là logic phần cứng; việc hủy TMP/công bố WAV thuộc worker trên ARM.

![Luồng nhận và cổng xác thực](svg/05-rx-gating.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    A["Nhận epoch: latch active/pending frame_key"] --> C["Nhận seq và slot; latch header_ok"]
    C --> D["Nhận Ciphertext và Tag"]
    D --> B{"Đủ 11 word; TLAST đúng vị trí?"}
    B -- "Không" --> E["Bỏ frame; tăng auth_error; drain nếu cần"]
    B -- "Có" --> P["P = Ciphertext XOR AES counter1; giữ nội bộ"]
    P --> M["Tính CBC-MAC trên B0, AAD và P"]
    M --> T["Mask bằng AES counter0 để có expected Tag"]
    T --> V{"header_ok và Tag trùng khớp?"}
    V -- "Không" --> F["Xóa plaintext/frame_key; tăng auth_error"]
    F --> G["Không đổi last_seq, last_slot hoặc active epoch"]
    G --> A
    E --> A
    V -- "Có" --> R["Tăng auth_ok; cập nhật last_seq và last_slot"]
    R --> K{"Frame dùng pending key?"}
    K -- "Có" --> N["Promote pending sang active"]
    K -- "Không" --> O["Giữ active"]
    N --> U["RELEASE: m_axis_tvalid = 1"]
    O --> U
    U -- "từng code" --> Y["ADPCM decoder rồi FIR"]
    Y --> Z["S2MM DMA ghi word32 vào RX buffer"]
    U -- "hết 32 handshake" --> A
    classDef fail fill:#fde9e7,stroke:#b84a41,color:#63241e
    classDef pass fill:#e6f5ec,stroke:#28754b,color:#17472e
    class E,F,G fail
    class R,N,O,U pass
```

</details>

## Điều kiện header và ranh giới quan trọng

- Khi đã có seq: seq mới phải lớn hơn last_seq; slot không lùi.
- Epoch phải là active hoặc pending đã ARM; frame pending phải có slot>=target.
- Nếu pending còn giữ, frame active cũ phải có slot<target.
- Header check được latch dọc đường nhận; sơ đồ trình bày các bước logic, không đổi chu kỳ RTL.
- Khóa/frame_key được chọn khi nhận epoch; không derive HKDF tùy ý trong FPGA RX.
- `m_axis_tvalid` chỉ bật ở RELEASE; plaintext có thể tồn tại bên trong trước khi xác thực.
- Lỗi frame vào bộ đếm auth_error chung; RTL này không có replay_err_cnt riêng như PC model.
- Tag sai không tự gọi FATFS hoặc xóa file từ RTL. PS phải phát hiện lỗi và đi nhánh abort.
- RELEASE tuân thủ tready; frame đã xác thực có thể giữ trong buffer khi downstream stall.
- Pending timeout và lệnh CLEAR có nhánh riêng trong RTL; không coi timeout là một frame đã xác thực.

Điều kiện publish file và cleanup DMA xem [worker streaming](06-streaming.md).
