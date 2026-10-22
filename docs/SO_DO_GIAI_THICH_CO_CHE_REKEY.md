# GIẢI THÍCH CHI TIẾT CƠ CHẾ ĐỔI KHÓA LIÊN TỤC (IN-FLIGHT REKEYING)
*(Hệ thống Bảo mật Âm thanh Nhảy tần Hậu lượng tử PQ-keyed FHSS Audio Link - ZC702)*

**Tài liệu tham chiếu:** [docs/diagrams/04-rekey.md](04-rekey.md), [docs/diagrams/07-key-lifecycle.md](07-key-lifecycle.md)  
**Mã nguồn phần mềm (PS):** [rekey_v3_session.c](../../rekey_v3_session.c), [rekey_v3_hw.c](../../rekey_v3_hw.c), [rekey_async.c](../../rekey_async.c)  
**Mã nguồn phần cứng (PL):** [rtl/aes_ccm_stream_wrapper_v3.v](../../rtl/aes_ccm_stream_wrapper_v3.v) (TX), [rtl/loopback_rx_wrapper_v3.v](../../rtl/loopback_rx_wrapper_v3.v) (RX)  
**Mức độ bằng chứng:** `[BOARD]` (Đã xác thực 38 lần rekey trên kit ZC702 thật, bit-exact 100%, CRC32 `8c2eec53`).

---

## 1. TẠI SAO HỆ THỐNG PHẢI REKEY LIÊN TỤC?

1. **Ngăn chặn cạn kiệt không gian Nonce & Giới hạn khối:**
   - Trong các thuật toán mã hóa dòng và AEAD (như AES-CCM, AES-CTR), việc tái dùng cặp `(Key, Nonce)` là lỗi bảo mật nghiêm trọng (thảm họa Two-Time Pad).
   - Việc đổi khóa định kỳ theo từng **Epoch** ($1, 2, 3, \dots$) giúp làm mới không gian mã hóa, đảm bảo hệ thống có thể truyền thông an toàn liên tục hàng giờ mà không lo đụng trần an ninh.
2. **Bảo mật chuyển tiếp (Forward Secrecy):**
   - Nếu toàn bộ cuộc gọi dùng chung 1 khóa duy nhất, khi thiết bị bị thu giữ hoặc lộ khóa tại một thời điểm, kẻ tấn công có thể giải mã toàn bộ dữ liệu âm thanh đã ghi lại từ trước đến nay.
   - Khi chia nhỏ phiên truyền thành nhiều Epoch với các cặp khóa độc lập: kẻ địch dù có phá vỡ được khóa của Epoch hiện tại cũng **không thể giải mã ngược lại các Epoch trong quá khứ**.
3. **Thách thức kỹ thuật (Bài toán Zero-Audio-Drop):**
   - Dữ liệu âm thanh 48 kHz truyền liên tục qua kênh DMA Scatter-Gather.
   - Nếu dừng phần cứng để tính toán và nạp khóa mới $\to$ DMA bị gián đoạn, FIFO rỗng $\to$ âm thanh bị nghẽn, nổ tiếng, rớt mẫu.
   - **Giải pháp:** Cơ chế **In-Flight Seamless Rekeying** — Tính trước khóa trên phần mềm và hoán đổi con trỏ phần cứng trong đúng **1 chu kỳ clock (50 ns @ 20 MHz)**.

---

## 2. SƠ ĐỒ TRÌNH TỰ ĐỔI KHÓA (REKEY SEQUENCE DIAGRAM)

```mermaid
sequenceDiagram
    autonumber
    participant PS as ARM Cortex-A9 (PS Scheduler)
    participant TX as PL TX (Bộ phát AES-CCM + Hopper)
    participant RX as PL RX (Bộ thu Gating + Giải mã)

    Note over PS,RX: Luồng DMA Scatter-Gather đang chảy liên tục ở Epoch N
    PS->>PS: 1. HKDF tính trước cặp khóa Epoch N+1 (~65 us)
    PS->>PS: 2. Chọn Slot mục tiêu: S_target = S_current + 16 (160 ms)
    PS->>RX: 3. Nạp PENDING_ENC, PENDING_EPOCH, PENDING_TARGET
    PS->>TX: 4. Nạp PENDING_ENC, PENDING_HOP, PENDING_EPOCH, PENDING_TARGET
    PS->>PS: 5. Đọc lại slot hiện tại, kiểm tra margin >= 8 slots
    PS->>RX: 6. Ghi lệnh ARM (chuyển RX sang trạng thái Armed)
    PS->>TX: 7. Ghi lệnh ARM (chuyển TX sang trạng thái Armed)
    
    Note over TX: Timer phần cứng đếm: slot_now + 1 == S_target
    rect rgb(240, 255, 240)
    TX->>TX: 8. ATOMIC SHADOW SWAP (Đúng 1 chu kỳ clock = 50 ns):<br/>active_enc <= pending_enc<br/>active_hop <= pending_hop<br/>epoch <= N+1, armed <= 0
    end
    
    Note over TX,RX: TX bắt đầu phát khung mang Header Epoch N+1
    TX-->>RX: Khung Wire 44B: [Header (Epoch N+1, Seq, Slot) | Ciphertext | Tag]
    
    RX->>RX: 9. Đọc Header thấy Epoch N+1 (khớp pending_epoch)
    RX->>RX: 10. Giải mã thử và tính lại CBC-MAC bằng pending_enc
    alt MAC Tag trùng khớp 100%
        rect rgb(230, 245, 230)
        RX->>RX: 11. PROMOTE PENDING SANG ACTIVE:<br/>active_enc <= pending_enc<br/>active_epoch <= N+1<br/>Cập nhật last_seq, mở cổng RELEASE
        end
        RX-->>PS: Cập nhật trạng thái xác nhận hoàn tất đổi khóa
    else MAC Tag sai hoặc dữ liệu giả mạo
        RX->>RX: 12. Khóa cổng RX Gating, giữ nguyên cấu hình cũ, hủy khung
    end
```

---

## 3. QUY TRÌNH 4 BƯỚC ĐỔI KHÓA CHI TIẾT

### Bước 1: Chuẩn bị khóa đón đầu (ARM Cortex-A9 - PS)
- Khi đồng hồ slot thời gian đang chạy ở Epoch $N$, bộ điều phối phần mềm (`rekey_async.c`) tính toán trước cặp khóa cho Epoch tiếp theo:
  $$\mathbf{k_{enc}^{(N+1)}} = \text{HKDF-Expand}(\text{Master}, \text{"PQFHSS/v3/COMSEC"}, \text{epoch } N+1)$$
  $$\mathbf{k_{hop}^{(N+1)}} = \text{HKDF-Expand}(\text{Master}, \text{"PQFHSS/v3/TRANSEC"}, \text{epoch } N+1)$$
- Thời gian thực thi hàm HKDF trên CPU ARM chỉ mất khoảng $\sim 65\ \mu\text{s}$.
- Bộ điều phối chọn slot mục tiêu: $S_{target} = S_{current} + 16$ (chu kỳ mỗi slot là 10 ms $\implies$ 16 slots = 160 ms trước khi chuyển đổi).

### Bước 2: Nạp vào Thanh ghi bóng (PL Shadow Registers qua AXI-Lite)
- ARM ghi các thông số khóa mới xuống dải địa chỉ AXI-Lite của module PL:
  - `0x10 .. 0x1C`: Ghi 128-bit `pending_enc`
  - `0x20 .. 0x2C`: Ghi 128-bit `pending_hop`
  - `0x38`: Ghi `pending_epoch = N+1`
  - `0x3C`: Ghi `pending_target = S_target`
- Đọc lại `slot_now` để đảm bảo thời gian an toàn còn lại ít nhất 8 slots ($\ge 80\text{ ms}$).
- ARM ghi giá trị `0x02` vào thanh ghi lệnh `0x04` để chuyển cờ `armed <= 1`.

### Bước 3: Hoán đổi nguyên tử tại Phía Phát TX (Atomic Shadow Swap)
- Trong lúc này, dữ liệu âm thanh DMA vẫn chạy liên tục qua lõi AES-CCM bằng bộ khóa `active_enc`.
- Bộ đếm thời gian phần cứng của PL tăng dần theo từng chu kỳ xung nhịp.
- Đúng tại thời điểm chuyển giao: `slot_now + 1 == pending_target` và `armed == 1`, phần cứng thực thi lệnh gán song song trong RTL ([rtl/aes_ccm_stream_wrapper_v3.v dòng 128-130](../../rtl/aes_ccm_stream_wrapper_v3.v#L128-L130)):
  ```verilog
  if (switching) begin
      active_enc <= pending_enc;    // Tráo khóa mã hóa mới
      active_hop <= pending_hop;    // Tráo khóa nhảy tần mới
      epoch      <= pending_epoch;  // Epoch tăng lên N+1
      armed      <= 0;              // Tự động xóa cờ armed
      written    <= 0;
  end
  ```
- **Thời gian tráo con trỏ: ĐÚNG 1 CHU KỲ XUNG NHỊP (50 ns @ 20 MHz)!**
- Khung âm thanh nào bắt đầu trước biên slot sẽ hoàn tất trọn vẹn với khóa cũ; khung ngay sau biên slot lập tức được mã hóa với khóa mới. **Không có một mẫu âm thanh nào bị rơi.**

### Bước 4: Chấp nhận khóa tại Phía Thu RX (Promote via Authentication)
- Phía thu không tự tiện đổi khóa theo đồng hồ slot (để tránh rủi ro trôi pha hoặc mất đồng bộ trên kênh vô tuyến).
- Phía thu kiểm tra trường `epoch` trong Header 12B của từng khung nhận được:
  1. Khi phát hiện khung có `frame_epoch == pending_epoch`: Phía thu tạm giữ dữ liệu trong thanh ghi nội bộ và dùng `pending_enc` để giải mã CTR và tính lại MAC Tag.
  2. **CHỈ KHI MAC TAG KHỚP 100%:** Phía thu mới thực hiện thao tác **Promote** (`active_enc <= pending_enc`), cập nhật `epoch`, và mở cổng `m_axis_tvalid = 1` (RELEASE) để đẩy âm thanh ra DMA/DAC.
  3. Nếu MAC Tag sai: Cổng RX Gating khóa chặt, hủy bỏ toàn bộ khung và giữ nguyên cấu hình an toàn cũ.

---

## 4. CÁC BẤT BIẾN MẬT MÃ BẮT BUỘC (SECURITY INVARIANTS)

1. **Bộ đếm Sequence KHÔNG BAO GIỜ bị reset khi đổi Epoch:**
   - Bộ đếm `sequence32` tiếp tục tăng đơn điệu ($0, 1, 2, \dots$) xuyên suốt toàn bộ các Epoch trong cùng một phiên.
   - Tuyệt đối không reset `sequence` về 0 khi sang Epoch mới $\implies$ Triệt tiêu hoàn toàn nguy cơ trùng lặp Nonce (`session_id || sequence`).
2. **Độc lập 2 miền COMSEC và TRANSEC:**
   - Mỗi lần Rekey, cả khóa âm thanh (`k_enc`) và khóa nhảy tần (`k_hop`) đều được đổi đồng thời.
   - Đầu vào AES của hai luồng này được tách biệt bằng byte cao nhất: PRF Hopper mang $MSB=1$ (`0x80`), trong khi AES-CCM mang $MSB=0$ (`0x7A, 0x02`).
3. **Cơ chế Fail-Closed:**
   - Nếu vì lý do trễ mạng hoặc lỗi phần cứng mà quá thời hạn `pending_target` vẫn chưa kích hoạt thành công, hệ thống sẽ kích hoạt lệnh `CLEAR` (ghi `0x04` vào thanh ghi `0x04`) để xóa sạch các khóa đang chờ và hủy phiên an toàn.

---

## 5. KẾT QUẢ ĐO KIỂM THỰC NGHIỆM TRÊN KIT ZC702 THỰC TẾ

Dựa trên dữ liệu kiểm thử thực nghiệm trên phần cứng thật ([docs/status/STATUS.md](status/STATUS.md)):

| Chỉ số đo đạc | Giá trị thực nghiệm | Đánh giá |
|:---|:---:|:---|
| **Số lần Rekey thực hiện** | **38 lần liên tục** | Thành công 100% qua 39 Epochs |
| **Tổng số mẫu âm thanh truyền** | **1,248,533 mẫu** (48 kHz) | Không drop bất kỳ mẫu nào |
| **Tính toàn vẹn dữ liệu** | **CRC32 `8c2eec53`** | Trùng khớp 100% Bit-Exact với file gốc |
| **Trạng thái hai kênh DMA** | **`busy = 3` liên tục** | Cả kênh MM2S và S2MM không hề bị nghẽn hay rỗng FIFO |
| **Thời gian hoán đổi khóa phần cứng** | **50 ns** (1 clock tick @ 20 MHz) | Vô hình hoàn toàn đối với luồng truyền dữ liệu |
