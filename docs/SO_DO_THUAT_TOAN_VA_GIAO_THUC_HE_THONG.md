# SƠ ĐỒ THUẬT TOÁN, GIAO THỨC BẮT TAY & CƠ CHẾ HỆ THỐNG

**Dự án:** PQ-keyed FHSS Audio Link (Zynq-7020, ZC702)
**Tài liệu tham chiếu:** Kiến trúc bảo mật, giao thức liên kết 2 nút, luồng truyền dữ liệu DMA Scatter-Gather và cơ chế đổi khóa In-Flight.

---

## 1. SƠ ĐỒ GIAO THỨC BẮT TAY MẬT MÃ 2 NÚT (TWO-NODE PROTOCOL HANDSHAKE)

Giao thức thiết lập phiên bảo mật giữa **Bên thu (Node B - PC / Independent Receiver)** và **Bên phát (Node A - ZC702 Board / Transmitter)** sử dụng cơ chế **Ephemeral ML-KEM-768** kết hợp **HKDF-SHA256**:

```mermaid
sequenceDiagram
    autonumber
    participant B as Node B: Bên Thu (Receiver / PC)
    participant A as Node A: Bên Phát (Transmitter / ZC702)
    participant TRNG as RO-TRNG Phần cứng (PL)

    Note over B,A: GIAI ĐOẠN 1: BẮT TAY KHÓA HẬU LƯỢNG TỬ (EPHEMERAL ML-KEM-768)
    B->>B: Sinh cặp khóa tạm thời: (pk_B, sk_B) ← KeyGen()
    B->>A: Gửi Public Key: pk_B (1,184 bytes) qua UART/Link
    A->>TRNG: Thu thập 32 bytes entropy ngẫu nhiên thực
    TRNG-->>A: Entropy hạt giống
    A->>A: Đóng gói: (ct, SS_A) ← Encaps(pk_B)
    A->>A: Sinh ngẫu nhiên Session ID: session_id (8 bytes)
    A->>B: Gửi Ciphertext ct (1,088 bytes) + Session ID (8 bytes)
    B->>B: Giải mã: SS_B ← Decaps(ct, sk_B) (hỗ trợ Implicit Rejection)
    B->>B: Xóa sạch bộ nhớ: security_zero(sk_B) [ĐẠT PERFECT FORWARD SECRECY]
    Note over B,A: XÁC NHẬN: SS_A == SS_B (Khóa bí mật chung 32-byte được đồng thuận)

    Note over B,A: GIAI ĐOẠN 2: PHÁI SINH KHÓA & TÁCH MIỀN ĐỘC LẬP (HKDF-SHA256)
    rect rgb(240, 248, 255)
    A->>A: Phái sinh k_hop_1 ← HKDF(SS_A, "PQFHSS/v3/TRANSEC") [MSB=1, PRF]
    A->>A: Phái sinh k_enc_1 ← HKDF(SS_A, "PQFHSS/v3/COMSEC") [MSB=0, CCM]
    B->>B: Phái sinh k_enc_1 ← HKDF(SS_B, "PQFHSS/v3/COMSEC") [COMSEC Bảng Khóa]
    end

    Note over B,A: GIAI ĐOẠN 3: TRUYỀN LUỒNG DỮ LIỆU ĐA EPOCH (WIRE FRAMING 44-BYTE)
    loop Từng khung âm thanh 44-byte (16B Payload ADPCM)
        A->>A: Mã hóa AES-CCM với k_enc_(epoch) + AAD Header 12B
        A->>B: Khung Wire 44B: [Header 12B | Ciphertext 16B | Tag 16B]
        B->>B: Đọc Epoch trong Header → Chọn k_enc_(epoch) tương ứng
        B->>B: Xác thực MAC Tag (NIST SP 800-38C)
        alt MAC Tag Khớp 100%
            B->>B: Kiểm tra & cập nhật last_seq = seq
            B->>B: Giải mã AES-CTR → ADPCM Decoder → Tái tạo mẫu PCM16
        else MAC Tag Sai
            B->>B: HỦY GÓI TIN (Gating), KHÔNG cập nhật last_seq (Chống Window Freezing)
        end
    end
```

---

## 2. SƠ ĐỒ ĐÓNG GÓI KHUNG WIRE 44-BYTE & LUỒNG MÃ HÓA PHẦN CỨNG

Mô hình chuyển đổi từ luồng mẫu âm thanh PCM16 sang khung vô tuyến 44 bytes và xử lý mã hóa AES-CCM-128:

```mermaid
flowchart TD
    subgraph Audio_Input["1. TẦNG XỬ LÝ ÂM THANH (AUDIO PLANE)"]
        A1["Tệp âm thanh WAV (PCM16, 48 kHz)"] --> A2["DMA MM2S đọc 4096 mẫu (16 KiB)"]
        A2 --> A3["Bộ lọc nội suy FIR Interpolator (x4)"]
        A3 --> A4["Bộ nén ADPCM IMA (Nén 16-bit sang 4-bit nibbles)"]
        A4 --> A5["Khối Payload: 32 mẫu ADPCM = 16 Bytes (128 bits)"]
    end

    subgraph Security_Assembly["2. ĐÓNG GÓI BẢO MẬT & TÁCH MIỀN (SECURITY PLANE)"]
        S1["Bộ đếm Seq (32-bit)"] & S2["Bộ đếm Epoch (32-bit)"] & S3["Bộ đếm Slot (32-bit)"] --> H1["Header Wire: 12 Bytes\n(frame_epoch || frame_seq || frame_slot)"]
        S1 & SID["Session ID (64-bit)"] --> N1["Nonce 96-bit:\n(session_id || frame_seq)"]
      
        H1 --> AAD["AAD (Associated Data): 12 Bytes"]
        A5 --> PL["Plaintext: 16 Bytes"]
    end

    subgraph AES_CCM_Core["3. LÕI MÃ HÓA PHẦN CỨNG AES-CCM-128 (NIST SP 800-38C)"]
        B0["Khối B0 (Flags 0x7a, Nonce 12B, Len 16B)"] --> CBC1["AES Core (CBC-MAC Round 1)"]
        AAD --> B1["Khối B1 (Len 0x000c, Header 12B, Pad 0x0000)"]
        CBC1 --> B1
        B1 --> CBC2["AES Core (CBC-MAC Round 2)"]
        PL --> B2["Khối B2 (Plaintext 16B)"]
        CBC2 --> B2
        B2 --> CBC3["AES Core (CBC-MAC Round 3)"] --> T_raw["Raw Tag (16B)"]

        CTR0["Khối A0 (Flags 0x02, Nonce 12B, Counter 0)"] --> AES_A0["AES Core (CTR Mode)"]
        AES_A0 --> XOR_T["XOR Mask"]
        T_raw --> XOR_T --> TAG["MAC Tag Đã Bảo Vệ (16 Bytes)"]

        CTR1["Khối A1 (Flags 0x02, Nonce 12B, Counter 1)"] --> AES_A1["AES Core (CTR Mode)"]
        AES_A1 --> XOR_P["XOR Mask"]
        PL --> XOR_P --> CT["Ciphertext (16 Bytes)"]
    end

    subgraph Wire_Frame["4. CẤU TRÚC KHUNG TRUYỀN WIRE (44 BYTES)"]
        H1 --> WF["[ Header: 12 Bytes ] [ Ciphertext: 16 Bytes ] [ MAC Tag: 16 Bytes ]\nTải logic: 192 kbps × (44/16) = 528 kbps"]
        CT --> WF
        TAG --> WF
    end

    Audio_Input --> Security_Assembly
    Security_Assembly --> AES_CCM_Core
    AES_CCM_Core --> Wire_Frame
```

---

## 3. SƠ ĐỒ CƠ CHẾ ĐỔI KHÓA IN-FLIGHT PHẦN CỨNG (ATOMIC SHADOW REKEYING)

Quy trình hoán đổi khóa nguyên tử (Atomic Pointer Swap) tại biên slot phần cứng mà không làm dừng DMA Scatter-Gather:

```mermaid
stateDiagram-v2
    [*] --> PREPARE_EPOCH : ARM Cortex-A9 phát hiện sắp tới biên rekey
  
    state PREPARE_EPOCH {
        [*] --> COMPUTE_KDF : Tính K_(N+1) bằng HKDF-Expand (~65 us)
        COMPUTE_KDF --> LOAD_SHADOW : Nạp K_(N+1) vào SEC3_PENDING_ENC & HOP
        LOAD_SHADOW --> SET_TARGET : Lập trình S_target = S_current + Delta (16 slots = 160 ms)
        SET_TARGET --> ARM_COMMAND : Ghi lệnh ARM (wa=4, wd=2)
    }

    PREPARE_EPOCH --> DMA_STREAMING_ACTIVE : Thanh ghi bóng đã nạp sẵn sàng

    state DMA_STREAMING_ACTIVE {
        [*] --> DMA_MM2S_RUNNING : Kênh phát MM2S truyền dữ liệu
        [*] --> DMA_S2MM_RUNNING : Kênh thu S2MM nhận dữ liệu
        note right of DMA_STREAMING_ACTIVE : Cả 2 kênh DMA duy trì busy=3 liên tục
    }

    DMA_STREAMING_ACTIVE --> ATOMIC_SWAP : Phần cứng phát hiện slot_now == S_target

    state ATOMIC_SWAP {
        [*] --> SWAP_POINTERS : Đổi con trỏ Active Key sang Pending Key\n(Thời gian thực thi: ĐÚNG 1 CHU KỲ CLOCK = 50 ns @ 20 MHz)
        SWAP_POINTERS --> UPDATE_EPOCH : Epoch tăng lên N+1, cờ armed tự xóa về 0
        UPDATE_EPOCH --> CLEAR_SHADOW : Zeroize bộ đệm pending trong RTL
    }

    ATOMIC_SWAP --> NEXT_EPOCH_ACTIVE : Tiếp tục streaming với khóa Epoch mới

    state NEXT_EPOCH_ACTIVE {
        [*] --> CONTINUOUS_FLOW : Không drop sample, không rỗng FIFO, độ lệch gap chỉ 0.13%
    }
```

---

## 4. SƠ ĐỒ BÊN THU: CỔNG CHẶN RX GATING & CHỐNG WINDOW FREEZING

Lưu đồ thuật toán xác thực, cơ chế khóa cổng Fail-Closed và bảo vệ bộ đếm chống tấn công đóng băng cửa sổ thu:

```mermaid
flowchart TD
    Start["Nhận Khung Wire 44 Bytes từ Kênh"] --> Parse["Phân tách Khung Wire:\n- Epoch (4B), Seq (4B), Slot (4B)\n- Ciphertext (16B)\n- Received Tag (16B)"]
  
    Parse --> CheckReplay{"Kiểm tra sơ bộ:\nSeq > last_seq ?"}
    CheckReplay -- "Không (Seq ≤ last_seq)" --> DropReplay["TỪ CHỐI GÓI TIN:\n- Tăng replay_err_cnt\n- Hủy khung, không xử lý"]
  
    CheckReplay -- "Có" --> SelectKey["Đọc trường 'Epoch' trong Header 12B\n→ Tra cứu hoặc tính khóa k_enc_(epoch)"]
  
    SelectKey --> ComputeCCM["Tính toán AES-CCM MAC Tag độc lập:\n- Nonce = (Session_ID || Seq)\n- AAD = Header 12B (Epoch || Seq || Slot)\n- Payload = Ciphertext"]
  
    ComputeCCM --> VerifyTag{"So khớp MAC Tag:\nExpected Tag == Received Tag ?"}
  
    VerifyTag -- "SAI (Lệch khóa / Giả mạo)" --> AuthFail["PHÁT HIỆN LỖI XÁC THỰC (AUTH FAIL):\n1. Cổng RX Gating KHÓA CHẶT (Valid out = 0)\n2. Tăng auth_err_cnt\n3. BẢO VỆ: last_seq GIỮ NGUYÊN (Chống Window Freezing)\n4. Kích hoạt Fail-Closed: Hủy worker, xóa tệp .TMP"]
  
    VerifyTag -- "ĐÚNG (Xác thực 100%)" --> AuthPass["XÁC THỰC THÀNH CÔNG:\n1. CẬP NHẬT: last_seq = Seq, last_slot = Slot\n2. Mở cổng RX Gating (State = RELEASE)\n3. Giải mã AES-CTR → 16B ADPCM Payload\n4. Đưa qua ADPCM Decoder → Lọc FIR Decimation\n5. Đẩy mẫu PCM16 vào DMA S2MM → Ghi tệp WAV"]
  
    AuthFail --> EndFail["DỪNG LUỒNG & BÁO LỖI"]
    AuthPass --> EndSuccess["TIẾP TỤC KHUNG TIẾP THEO"]
```

---

## 5. SƠ ĐỒ VÒNG ĐỜI BỘ ĐỆM POOL N=8 & CƠ CHẾ HẤP THỤ STALL THẺ SD

Máy trạng thái vòng đời buffer trong bộ đệm đa tầng pool $N = 8$ (128 KiB/lane) và khả năng hấp thụ độ trễ ghi thẻ SD:

```mermaid
stateDiagram-v2
    [*] --> FREE : Khởi tạo Pool N=8 buffers (16 KiB / buffer)

    state "VÒNG ĐỜI BUFFER (BUFFER LIFECYCLE)" as Cycle {
        FREE --> SD_READING : Worker acquire buffer TX từ thẻ SD
        SD_READING --> TX_READY : Đọc xong 4096 mẫu PCM16 từ input.wav
        TX_READY --> DMA_ACTIVE : Queue vào Ring DMA MM2S (Depth = 4)
        DMA_ACTIVE --> RX_VERIFIED : DMA hoàn tất, giải mã CCM & Tag khớp
        RX_VERIFIED --> SD_WRITING : Đẩy vào hàng đợi rx_write_queue
        SD_WRITING --> FREE : FatFS ghi xong khối flash → Trả buffer về pool
    }

    state "CƠ CHẾ HẤP THỤ STALL THẺ SD (SD STALL ABSORPTION)" as StallHandling {
        note right of SD_WRITING
            Khi thẻ SD bị stall ghi Flash (150 ms - 512 ms):
            - Thao tác SD_WRITING bị tạm giữ.
            - Các buffer RX hoàn tất DMA tiếp tục tích lũy trong rx_write_queue.
            - Với N=8, dung lượng hấp thụ cực đại: 8 × 85.33 ms = 682.7 ms.
            - Hàng đợi DMA SG không bị nghẽn (No starvation, No overrun).
            - Khi thẻ SD hết stall, worker xả toàn bộ queue, CRC32 khớp 100% Bit-Exact!
        end note
    }
```

---

## 6. SƠ ĐỒ BẢO MẬT CHUYỂN TIẾP: HASH RATCHET NỘI PHIÊN & EPHEMERAL KEM

Mô hình bảo vệ quá khứ khi xảy ra xâm nhập thiết bị (Forward Secrecy Architecture):

```mermaid
graph TD
    subgraph Handshake_Phase["1. BẮT TAY NGOÀI PHIÊN (EPHEMERAL KEM - PFS CHUẨN)"]
        EPK["Cặp khóa tạm thời (pk_eph, sk_eph)"] -->|Encaps/Decaps| SS["Shared Secret SS (32 Bytes)"]
        SK_DEL["security_zero(sk_eph)"] -.->|Hủy khóa bí mật ngay lập tức| EPK
        SS --> CK0["Khởi tạo Chain Key: CK_0 = SS"]
    end

    subgraph Intra_Session_Ratchet["2. RATCHET NỘI PHIÊN (INTRA-SESSION HASH RATCHET)"]
        CK0 -->|HKDF Step| CK1["Chain Key CK_1"]
        CK0 -->|HKDF Key| K1["Khóa Mã Hóa K_1 (Epoch 1)"]
        DEL_CK0["Zeroize CK_0 & K_1"] -.->|Xóa sau khi qua Epoch 1| CK0

        CK1 -->|HKDF Step| CK2["Chain Key CK_2"]
        CK1 -->|HKDF Key| K2["Khóa Mã Hóa K_2 (Epoch 2)"]
        DEL_CK1["Zeroize CK_1 & K_2"] -.->|Xóa sau khi qua Epoch 2| CK1

        CK2 -->|HKDF Step| CK3["Chain Key CK_3"]
        CK2 -->|HKDF Key| K3["Khóa Mã Hóa K_3 (Epoch 3)"]
    end

    subgraph Attack_Scenario["3. KỊCH BẢN XÂM NHẬP (ATTACKER COMPROMISE AT EPOCH 3)"]
        ATK["Kẻ tấn công chiếm đoạt RAM tại Epoch 3:\nCó CK_3 và K_3"]
        ATK -->|Được phép| FWD["Tính K_4, K_5,... (Các Epoch Tương Lai)"]
        ATK -.->|BỊ CHẶN BỞI HÀM BĂM 1 CHIỀU SHA-256| PAST["KHÔNG THỂ tính ngược lại CK_2, CK_1, K_2, K_1\n=> TOÀN BỘ DỮ LIỆU QUÁ KHỨ ĐƯỢC BẢO VỆ TUYỆT ĐỐI!"]
    end

    Handshake_Phase --> Intra_Session_Ratchet
    Intra_Session_Ratchet --> Attack_Scenario
```
