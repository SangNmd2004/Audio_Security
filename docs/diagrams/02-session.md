# 02. Thiết lập phiên và mô hình hai vai trò

Đối chiếu mã ngày 22/10/2026. Hai sơ đồ dưới thuộc hai đường thực thi khác nhau.
Nguồn: [main C](../../rekey_v3_main.c), [PC receiver](../../scripts/pc_receiver_node.py),
[test hai vai trò](../../tests/test_two_node_digital_link.py).

## Phiên trên ZC702: self-test trong một ARM

![Thiết lập phiên trên ARM](svg/02-session-local.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    A["Menu 6: yêu cầu tạo phiên"] --> B{"Chưa dùng phiên và SEC3 đúng ID?"}
    B -- "Không" --> X["Từ chối; yêu cầu nạp mới"]
    B -- "Có" --> C{"Nguồn RNG sẵn sàng theo policy?"}
    C -- "Không" --> F["Không cài khóa; báo lỗi"]
    C -- "Có" --> D["KeyGen: pk và sk trên cùng ARM"]
    D --> E["Encaps pk: ct và SS_tx"]
    E --> G["Decaps ct, sk: SS_rx"]
    G --> H{"SS_tx = SS_rx và có session_id mới?"}
    H -- "Không" --> F
    H -- "Có" --> I["HKDF: k_enc và k_hop; epoch 1"]
    I --> J["Khởi tạo TX/RX SEC3; chuẩn bị khóa kế tiếp"]
    J --> K{"Tất cả bước thành công?"}
    K -- "Không" --> L["Abort phần đã khởi tạo; clear context"]
    K -- "Có" --> M["SESSION_READY SINGLE_NODE"]
    M --> N["Xóa sk, SS tạm, id tạm, pk và ct tạm"]
    F --> N
    L --> N
    N --> O["Trả trạng thái cho menu"]
    classDef fail fill:#fde9e7,stroke:#b84a41,color:#63241e
    classDef pass fill:#e6f5ec,stroke:#28754b,color:#17472e
    class X,F,L fail
    class M pass
```

</details>

`rv3_session` vẫn giữ bản sao SS trong `master`; xóa biến tạm không xóa bản sao này.
Không có gửi pk/ct qua UART hoặc vô tuyến trong `setup_session()` hiện tại.

## Test hai vai trò: cùng chạy trên PC

![Trao đổi giữa hai vai trò trong test host](svg/02-session-host.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
sequenceDiagram
    autonumber
    participant A as Vai trò A - transmitter mô phỏng trên PC
    participant B as Vai trò B - PCReceiverNode
    Note over A,B: HOST test, không có kết nối ZC702 hoặc OTA trong bài test này
    B->>B: KeyGen tạo pk_B và sk_B
    B-->>A: pk_B 1184 byte qua biến bộ nhớ
    A->>A: Encaps tạo ct 1088 byte và SS_A
    A-->>B: ct và session_id 8 byte qua lời gọi hàm
    B->>B: Decaps bằng sk_B, giữ master_ss
    Note over A,B: Test so SS_A và SS_B, đây là assertion của test
    loop 256 khung qua 4 epoch và các ca kiểm bổ sung
        A->>A: HKDF theo role, direction, session_id, epoch
        A-->>B: Header 12 byte + ciphertext 16 byte + tag 16 byte
        B->>B: Kiểm replay sơ bộ, chọn/derive khóa theo header
        B->>B: AESCCM.decrypt thực hiện giải mã và xác thực
        alt Frame hợp lệ
            B->>B: Cập nhật last_seq, trả và lưu payload
        else Replay hoặc Tag sai
            B->>B: Từ chối, last_seq không đổi
        end
    end
```

</details>

- KEM.Decaps trả shared secret chưa tự chứng minh danh tính peer; chưa có bước xác thực pk/transcript.
- `PCReceiverNode` hiện không xóa sk ngay sau Decaps; sơ đồ cũ mô tả khác với mã.
- `export_wav()` chỉ ghép payload đã nhận, không ADPCM decode/FIR và không chặn export theo auth_err.
  Vì vậy không vẽ nó như một receiver audio/fail-closed hoàn chỉnh tương đương đường board.
- Khung 44 byte là framing số V3; preamble, sync, ARQ và slot alignment OTA chưa được định nghĩa ở đây.

Xem tiếp: [KDF và giới hạn ratchet](07-key-lifecycle.md), [wire/CCM](03-frame-ccm.md).
