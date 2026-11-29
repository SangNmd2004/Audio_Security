# GIẢI THÍCH CHI TIẾT SƠ ĐỒ THUẬT TOÁN AES-CCM KHUNG WIRE 44-BYTE

*(Theo chuẩn NIST SP 800-38C & Triển khai RTL Phần cứng)*

**Tài liệu tham chiếu:** [docs/diagrams/03-frame-ccm.md](03-frame-ccm.md)
**Mã nguồn phần cứng:** [rtl/aes_ccm_stream_wrapper_v3.v](../../rtl/aes_ccm_stream_wrapper_v3.v) (TX), [rtl/loopback_rx_wrapper_v3.v](../../rtl/loopback_rx_wrapper_v3.v) (RX)
**Mức độ bằng chứng:** `[SIM/RTL]` (Mô phỏng phần cứng bit-exact) và `[BOARD]` (Đã chạy loopback trên kit ZC702).

---

## 1. SƠ ĐỒ DÒNG DỮ LIỆU (DATA FLOW DIAGRAM)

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

---

## 2. CÁC THÀNH PHẦN ĐẦU VÀO (INPUTS)

1. **P (Plaintext - 16 bytes / 128 bits):**

   - Chứa **32 mẫu âm thanh ADPCM** (mỗi mẫu nén 4-bit nibble: $32 \times 4\text{ bits} = 128\text{ bits} = 16\text{ bytes}$).
   - Tương ứng với một khối payload âm thanh cơ sở cần bảo vệ.
2. **H (Header - 12 bytes / 96 bits):**

   - Ghép từ 3 trường 32-bit theo định dạng Big-Endian:
     `H = epoch32 || sequence32 || slot32`
   - **Đặc tính:** Được gửi **công khai (đi rõ)** trên sóng truyền để bên thu đọc nhanh `epoch` (chọn khóa giải mã) và `sequence` (kiểm tra chống phát lại - Anti-Replay).
   - Đồng thời, toàn bộ 12 bytes này được đưa vào thuật toán đóng vai trò là **AAD (Additional Authenticated Data)** để bảo vệ tính toàn vẹn 100%.
3. **N (Nonce - 12 bytes / 96 bits):**

   - Ghép từ: `N = session_id64 || sequence32`
   - Khởi tạo ngẫu nhiên từ TRNG lúc bắt tay phiên (`session_id`) kết hợp với bộ đếm tăng đơn điệu (`sequence`).
   - Đảm bảo Nonce là duy nhất tuyệt đối cho mỗi khung truyền, không bao giờ lặp lại dưới cùng một khóa `k_enc`.
4. **k_enc (Khóa mã hóa COMSEC 128-bit):**

   - Khóa phiên phái sinh qua HKDF-Expand với nhãn `"PQFHSS/v3/COMSEC"`.

---

## 3. NGUYÊN LÝ HOẠT ĐỘNG CỦA HAI NHÁNH XỬ LÝ (AES-CCM)

Thuật toán AES-CCM theo chuẩn NIST SP 800-38C kết hợp hai chế độ hoạt động: **CBC-MAC** (để tạo Tag xác thực) và **CTR Mode** (để mã hóa dữ liệu).

### Nhánh 1: Sinh mã xác thực Tag qua CBC-MAC (Cột trái & giữa)

CCM theo nguyên lý **MAC-then-Encrypt** (tính MAC trên bản rõ P trước):

1. **Khối khởi tạo B0 (16 bytes):**

   - Cấu trúc: `Flags (1B) || Nonce N (12B) || Length P (3B)`
   - Byte Flags = `0x7A`:
     - Bit 6 (`Adata`) = 1: Báo hiệu có dữ liệu AAD (Header).
     - Bits 5-3 (`M`): Chỉ thị kích thước Tag là 16 bytes.
     - Bits 2-0 (`L`): Chỉ thị trường độ dài payload dùng 2-3 bytes.
     - Bit 7 (`MSB`) = 0: **Tách miền phần cứng** với PRF Hopper (có MSB=1).
   - Tính khối đầu tiên:
     $$
     X_1 = \text{AES}_{k\_enc}(B_0)
     $$
2. **Khối nạp AAD B1 (16 bytes):**

   - Cấu trúc: `Len_H (2B) || Header H (12B) || Zero_Padding (2B)`
   - Trường độ dài 2 byte: `0x000C` (tương ứng 12 bytes của Header H).
   - Hòa trộn và tính khối thứ hai:
     $$
     X_2 = \text{AES}_{k\_enc}(X_1 \oplus B_1)
     $$
3. **Khối nạp Payload Plaintext P (16 bytes):**

   - Hòa trộn trực tiếp với bản rõ âm thanh P:
     $$
     X_3 = \text{AES}_{k\_enc}(X_2 \oplus P)
     $$
   - *Lưu ý quan trọng:* CBC-MAC chạy trên **bản rõ P**, không phải Ciphertext.
4. **Mặt nạ che giấu Tag (Tag Masking):**

   - Tạo khối Counter 0: `Flags (0x02) || Nonce N (12B) || Counter=0 (3B)`
   - Sinh dòng khóa: $S_0 = \text{AES}_{k\_enc}(\text{Counter 0})$
   - Tính Tag hoàn chỉnh:
     $$
     \text{Tag} = X_3 \oplus S_0 \quad (16\text{ bytes})
     $$

---

### Nhánh 2: Mã hóa âm thanh qua AES-CTR (Cột phải)

1. **Tạo khối Counter 1:**
   - Cấu trúc: `Flags (0x02) || Nonce N (12B) || Counter=1 (3B)`
2. **Sinh dòng khóa (Keystream):**
   $$
   S_1 = \text{AES}_{k\_enc}(\text{Counter 1})
   $$
3. **Mã hóa Payload:**
   Thực hiện phép XOR bit giữa bản rõ âm thanh P và dòng khóa S1:
   $$
   \text{Ciphertext} = P \oplus S_1 \quad (16\text{ bytes})
   $$

---

## 4. CẤU TRÚC KHUNG TRUYỀN WIRE (44 BYTES) VÀ GIAO DIỆN PHẦN CỨNG

Khung truyền cuối cùng trên đường truyền số được ghép nối nối tiếp:

$$
\text{Khung Wire} = \underbrace{H\ (12\text{ bytes})}_{\text{Header đi rõ}} \ +\  \underbrace{\text{Ciphertext}\ (16\text{ bytes})}_{\text{Âm thanh mã hóa}} \ +\  \underbrace{\text{Tag}\ (16\text{ bytes})}_{\text{Mã xác thực CCM}} = \mathbf{44\text{ bytes}}
$$

| Offset Byte | Độ dài | Tên trường  | Ý nghĩa / Chức năng                                                       |
| :---------: | :-------: | :------------- | :---------------------------------------------------------------------------- |
|   0 .. 3   |  4 bytes  | `epoch32`    | Chỉ số thế hệ khóa (dùng để tra cứu khóa`k_enc` tương ứng)     |
|   4 .. 7   |  4 bytes  | `sequence32` | Số thứ tự gói tin (dùng để chống tấn công phát lại - Anti-Replay) |
|   8 .. 11   |  4 bytes  | `slot32`     | Chỉ số thời gian slot TDMA/FHSS                                            |
|  12 .. 27  | 16 bytes | `Ciphertext` | 32 mẫu âm thanh ADPCM 4-bit đã mã hóa qua AES-CTR                       |
|  28 .. 43  | 16 bytes | `Tag`        | Chữ ký xác thực toàn vẹn NIST SP 800-38C                                |

- **Trên bus AXI4-Stream:** Khung 44 bytes tương ứng với **11 words 32-bit** (11 x 4B = 44B).
- Tín hiệu `m_axis_tlast` được kích hoạt ở word thứ 11 (word cuối cùng của trường Tag) để báo hiệu hoàn tất khung.
- **Tải logic:** Khi âm thanh là 48 kHz ADPCM (192 kb/s), tốc độ logic kèm Header và Tag trên wire là:
  $$
  192\text{ kb/s} \times \frac{44}{16} = \mathbf{528\text{ kb/s}}
  $$

---

## 5. BA NGUYÊN TẮC AN NINH CỐT LÕI

1. **Bảo toàn vẹn toàn Header (Chống Replay & Spoofing):**
   - Mặc dù Header H đi rõ, nhưng vì nằm trong khối $B_1$ của CBC-MAC, nếu kẻ tấn công thay đổi bất kỳ bit nào của Header (như hạ thấp sequence hoặc đổi epoch), Tag tính ra sẽ sai lệch hoàn toàn $\to$ bên thu hủy gói tin ngay lập tức.
2. **Tách miền phần cứng tuyệt đối (Domain Separation):**
   - Các khối đầu vào của AES ở CCM ($B_0, B_1, \text{Counter } 0, \text{Counter } 1$) luôn có byte cờ đầu tiên mang $MSB=0$ (`0x7A` và `0x02`).
   - Lõi PRF Hopper nhảy tần phần cứng (TRANSEC) luôn có byte đầu vào mang $MSB=1$ (tiền tố `0x80`).
   - Điều này đảm bảo tính độc lập toán học hoàn toàn, triệt tiêu nguy cơ tấn công tương quan giữa TRANSEC và COMSEC.
3. **Cơ chế Cổng chặn RX Gating (Fail-Closed):**
   - Tại bên thu ([rtl/loopback_rx_wrapper_v3.v](../../rtl/loopback_rx_wrapper_v3.v)), dữ liệu Ciphertext được giải mã nội bộ trước thành $P = \text{Ciphertext} \oplus S_1$ $\to$ tính lại CBC-MAC trên P $\to$ so sánh với Tag nhận được.
   - **Chỉ khi Tag trùng khớp 100%**, mạch mới chuyển sang trạng thái `RELEASE` (`m_axis_tvalid = 1`) để đẩy âm thanh ra DMA/DAC. Nếu Tag sai, dữ liệu bị khóa cổng và xóa sạch khỏi thanh ghi tạm.

---

## 6. PHÂN TÁCH CHI TIẾT TỪNG BIT TRONG RTL (BIT-LEVEL BREAKDOWN)

Đối chiếu trực tiếp từng dòng mã nguồn Verilog trong [rtl/aes_ccm_stream_wrapper_v3.v](../../rtl/aes_ccm_stream_wrapper_v3.v):

### 6.1. Cấu trúc Nonce 96-bit (`nonce = {session, frame_seq}`)

```verilog
// Dòng 51: wire [95:0] nonce = {session, frame_seq};
```

|  Dải bit  | Độ rộng | Tên tín hiệu     | Ý nghĩa                                                                   |
| :---------: | :--------: | :------------------ | :-------------------------------------------------------------------------- |
| `[95:32]` |  64 bits  | `session[63:0]`   | Session ID ngẫu nhiên do TRNG sinh ra khi thiết lập phiên              |
| `[31:0]` |  32 bits  | `frame_seq[31:0]` | Bộ đếm Sequence tăng đơn điệu ($0, 1, 2, \dots$) của từng khung |

---

### 6.2. Phân tách 5 Khối Đầu vào Lõi AES 128-bit (`aes_input[127:0]`)

Toàn bộ 5 khối đầu vào AES đều có kích thước cố định **128 bits (16 Bytes)** được máy trạng thái nạp qua biến `operation` (dòng 148–154):

#### 🔹 Khối 1: Khởi tạo CBC-MAC $B_0$ (`operation = 0`)

```verilog
aes_input <= {8'h7a, nonce, 24'd16};
```

|   Dải bit   | Độ rộng | Giá trị / Trường      | Chức năng chi tiết theo NIST SP 800-38C                                                                                                                                                                                                                                                      |
| :-----------: | :--------: | :------------------------ | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `[127:120]` |   8 bits   | `8'h7A` (`01111010`b) | Byte cờ CCM Flags:• Bit 7 = `0`: **MSB=0** (Tách miền với PRF Hopper)• Bit 6 = `1`: $Adata=1$ (Báo hiệu có dữ liệu AAD Header)• Bits [5:3] = `111`b: Tag size $M=16$ bytes ($(16-2)/2 = 7$)• Bits [2:0] = `010`b: Payload length field $L=3$ bytes ($q=3$) |
| `[119:24]` |  96 bits  | `nonce[95:0]`           | Nonce duy nhất 12 bytes (`session_id` 64b + `frame_seq` 32b)                                                                                                                                                                                                                               |
|  `[23:0]`  |  24 bits  | `24'd16` (`0x000010`) | Độ dài của bản rõ Payload$P$ = đúng 16 bytes (128 bits)                                                                                                                                                                                                                               |

---

#### 🔹 Khối 2: Đóng gói AAD Header $B_1$ (`operation = 1`)

```verilog
aes_input <= tag ^ {16'h000c, frame_epoch, frame_seq, frame_slot, 16'd0};
```

Trước khi XOR với `tag` (kết quả $X_1$ từ vòng trước), khối $B_1$ được định dạng 128-bit như sau:

|   Dải bit   | Độ rộng | Giá trị / Trường   | Chức năng chi tiết                                                |
| :-----------: | :--------: | :--------------------- | :------------------------------------------------------------------- |
| `[127:112]` |  16 bits  | `16'h000C`           | Độ dài của trường AAD Header = 12 bytes theo chuẩn SP 800-38C |
| `[111:80]` |  32 bits  | `frame_epoch[31:0]`  | Chỉ số Epoch (thế hệ khóa đang dùng)                          |
|  `[79:48]`  |  32 bits  | `frame_seq[31:0]`    | Chỉ số Sequence của khung truyền                                 |
|  `[47:16]`  |  32 bits  | `frame_slot[31:0]`   | Chỉ số Slot thời gian TDMA/FHSS                                   |
|  `[15:0]`  |  16 bits  | `16'd0` (`0x0000`) | Padding 2 bytes số 0 để làm tròn đủ khối 128 bits            |

---

#### 🔹 Khối 3: Hòa trộn Payload Bản rõ $P$ (`operation = 2`)

```verilog
aes_input <= tag ^ payload;
```

Biến `payload[127:0]` được gom từ 32 mẫu âm thanh ADPCM 4-bit qua AXI-Stream:

|                                                               Dải bit                                                               | Độ rộng | Trường dữ liệu           |
| :-----------------------------------------------------------------------------------------------------------------------------------: | :--------: | :--------------------------- |
|                                                             `[127:124]`                                                             |   4 bits   | Mẫu âm thanh ADPCM thứ 1  |
|                                                             `[123:120]`                                                             |   4 bits   | Mẫu âm thanh ADPCM thứ 2  |
|                                                                  ...                                                                  |    ...    | ...                          |
|                                                               `[3:0]`                                                               |   4 bits   | Mẫu âm thanh ADPCM thứ 32 |
| Khối`payload[127:0]` được XOR trực tiếp với `tag` (kết quả $X_2$) rồi đưa vào lõi AES để sinh ra khối $X_3$. |            |                              |

---

#### 🔹 Khối 4: Khối Counter 0 che Tag (`operation = 3`)

```verilog
aes_input <= {8'h02, nonce, 24'd0};
```

|                          Dải bit                          | Độ rộng | Giá trị / Trường      | Chức năng chi tiết                                                                                                                       |
| :---------------------------------------------------------: | :--------: | :------------------------ | :------------------------------------------------------------------------------------------------------------------------------------------ |
|                        `[127:120]`                        |   8 bits   | `8'h02` (`00000010`b) | Byte cờ CTR Flags:• Bit 7 = `0`: **MSB=0** (Tách miền với PRF)• Bits [2:0] = `010`b: Trường bộ đếm 3 bytes ($q-1=2$) |
|                        `[119:24]`                        |  96 bits  | `nonce[95:0]`           | Nonce duy nhất 12 bytes                                                                                                                    |
|                         `[23:0]`                         |  24 bits  | `24'd0` (`0x000000`)  | Chỉ số Counter = 0 (khối đặc thù dùng sinh mặt nạ$S_0$ che Tag)                                                                  |
| *Kết quả:* $\text{Tag} = X_3 \oplus \text{AES}(S_0)$. |            |                           |                                                                                                                                             |

---

#### 🔹 Khối 5: Khối Counter 1 mã hóa Payload (`operation = 4`)

```verilog
aes_input <= {8'h02, nonce, 24'd1};
```

|                             Dải bit                             | Độ rộng | Giá trị / Trường      | Chức năng chi tiết                                                       |
| :--------------------------------------------------------------: | :--------: | :------------------------ | :-------------------------------------------------------------------------- |
|                          `[127:120]`                          |   8 bits   | `8'h02` (`00000010`b) | Byte cờ CTR Flags (MSB=0)                                                  |
|                           `[119:24]`                           |  96 bits  | `nonce[95:0]`           | Nonce duy nhất 12 bytes                                                    |
|                            `[23:0]`                            |  24 bits  | `24'd1` (`0x000001`)  | Chỉ số Counter = 1 (dùng sinh dòng khóa$S_1$ mã hóa khối payload) |
| *Kết quả:* $\text{Ciphertext} = P \oplus \text{AES}(S_1)$. |            |                           |                                                                             |

---

### 6.3. Khối Đầu vào PRF Hopper 128-bit (`hop_input`) — Tách Miền TRANSEC

```verilog
// Dòng 127: hop_input <= {8'h80, 24'd0, (switching?pending_epoch:epoch), (slot_now+32'd1), 32'd0};
```

|                                                          Dải bit                                                          | Độ rộng | Giá trị / Trường                | Ý nghĩa an ninh                                                                                                                                                                           |
| :-------------------------------------------------------------------------------------------------------------------------: | :--------: | :---------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
|                                                        `[127:120]`                                                        |   8 bits   | **`8'h80`** (`10000000`b) | **MSB=1: TIỀN TỐ TÁCH MIỀN TRANSEC TUYỆT ĐỐI**.Đảm bảo đầu vào của lõi AES nhảy tần không bao giờ trùng với các khối AES của CCM (`0x7a`, `0x02`, MSB=0). |
|                                                        `[119:96]`                                                        |  24 bits  | `24'd0`                           | Zero padding                                                                                                                                                                                |
|                                                         `[95:64]`                                                         |  32 bits  | `epoch[31:0]`                     | Chỉ số thế hệ Epoch hiện tại / kế tiếp                                                                                                                                              |
|                                                         `[63:32]`                                                         |  32 bits  | `(slot_now + 1)`                  | Chỉ số Slot thời gian mục tiêu kế tiếp cần nhảy                                                                                                                                    |
|                                                         `[31:0]`                                                         |  32 bits  | `32'd0`                           | Zero padding làm tròn 128 bits                                                                                                                                                            |
| *Đầu ra tần số:* `hop_index <= hop_output[5:0];` (Lấy 6 bit thấp làm chỉ số kênh $0 \dots 63$ cho bộ DDS). |            |                                     |                                                                                                                                                                                             |

---

### 6.4. Phân bổ Bit trên Bus AXI4-Stream (`m_axis_tdata[31:0]`) Cho Khung Wire 44B

Khung 44 bytes được phát ra lần lượt qua 11 chu kỳ xung nhịp (`out_word` từ 0 đến 10) trên bus dữ liệu 32-bit:

```verilog
// Dòng 62-63:
assign m_axis_tdata = out_word == 0 ? frame_epoch :
                      out_word == 1 ? frame_seq :
                      out_word == 2 ? frame_slot :
                      out_word <= 6 ? (ciphertext >> ((6 - out_word) * 32)) :
                                      (tag >> ((10 - out_word) * 32));
assign m_axis_tlast = (state == SEND && out_word == 10);
```

|  Word index (`out_word`)  | Tín hiệu đưa ra    | Dải bit gốc | Thành phần trong Khung Wire 44B             |
| :--------------------------: | :--------------------- | :-----------: | :-------------------------------------------- |
|         **0**         | `frame_epoch[31:0]`  |  `[31:0]`  | Header Word 0: Epoch (Bytes 0 .. 3)           |
|         **1**         | `frame_seq[31:0]`    |  `[31:0]`  | Header Word 1: Sequence (Bytes 4 .. 7)        |
|         **2**         | `frame_slot[31:0]`   |  `[31:0]`  | Header Word 2: Slot (Bytes 8 .. 11)           |
|         **3**         | `ciphertext[127:96]` | `[127:96]` | Ciphertext Word 0 (Bytes 12 .. 15)            |
|         **4**         | `ciphertext[95:64]`  |  `[95:64]`  | Ciphertext Word 1 (Bytes 16 .. 19)            |
|         **5**         | `ciphertext[63:32]`  |  `[63:32]`  | Ciphertext Word 2 (Bytes 20 .. 23)            |
|         **6**         | `ciphertext[31:0]`   |  `[31:0]`  | Ciphertext Word 3 (Bytes 24 .. 27)            |
|         **7**         | `tag[127:96]`        | `[127:96]` | Tag Word 0 (Bytes 28 .. 31)                   |
|         **8**         | `tag[95:64]`         |  `[95:64]`  | Tag Word 1 (Bytes 32 .. 35)                   |
|         **9**         | `tag[63:32]`         |  `[63:32]`  | Tag Word 2 (Bytes 36 .. 39)                   |
| **10** *(TLAST = 1)* | `tag[31:0]`          |  `[31:0]`  | Tag Word 3: Kết thúc khung (Bytes 40 .. 43) |

---

### 6.5. Ánh xạ Bit trong Thanh ghi AXI4-Lite Quản lý Khóa (`wa` và `wd`)

Phần mềm PS (ARM) lập trình khóa và lệnh cho PL qua bus AXI-Lite 32-bit:

| Offset (`wa`) | Tên trường thanh ghi | Dải bit ghi (`wd`) | Ý nghĩa điều khiển                                                                                                                                       |
| :--------------: | :---------------------- | :-------------------: | :------------------------------------------------------------------------------------------------------------------------------------------------------------ |
|     `0x04`     | `CTRL_CMD`            |       `[2:0]`       | `1`: `INIT` (nạp Epoch 1, kích hoạt session)`2`: `ARM` (chuẩn bị đổi khóa pending tại target slot)`4`: `CLEAR` (xóa khẩn cấp / abort) |
|     `0x0c`     | `HOP_PERIOD`          |      `[31:0]`      | Chu kỳ slot thời gian (`period`, mặc định 200,000 tick = 10 ms)                                                                                        |
| `0x10 .. 0x1C` | `PENDING_ENC`         |    `4 x 32 bits`    | 128-bit khóa COMSEC kế tiếp ($k_{enc}$)                                                                                                                  |
| `0x20 .. 0x2C` | `PENDING_HOP`         |    `4 x 32 bits`    | 128-bit khóa TRANSEC kế tiếp ($k_{hop}$)                                                                                                                 |
|     `0x30`     | `PENDING_SESSION_L`   |      `[31:0]`      | 32 bit thấp của`session_id`                                                                                                                               |
|     `0x34`     | `PENDING_SESSION_H`   |      `[31:0]`      | 32 bit cao của`session_id`                                                                                                                                 |
|     `0x38`     | `PENDING_EPOCH`       |      `[31:0]`      | Chỉ số Epoch kế tiếp ($N+1$)                                                                                                                            |
|     `0x3c`     | `PENDING_TARGET`      |      `[31:0]`      | Slot thời gian mục tiêu hoán đổi khóa ($S_{target}$)                                                                                                 |
