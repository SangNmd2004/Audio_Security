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
   - Chứa **32 mẫu âm thanh ADPCM** (mỗi mẫu nén 4-bit nibble: 32 * 4 bits = 128 bits = 16 bytes).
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
     $$X_1 = \text{AES}_{k\_enc}(B_0)$$

2. **Khối nạp AAD B1 (16 bytes):**
   - Cấu trúc: `Len_H (2B) || Header H (12B) || Zero_Padding (2B)`
   - Trường độ dài 2 byte: `0x000C` (tương ứng 12 bytes của Header H).
   - Hòa trộn và tính khối thứ hai:
     $$X_2 = \text{AES}_{k\_enc}(X_1 \oplus B_1)$$

3. **Khối nạp Payload Plaintext P (16 bytes):**
   - Hòa trộn trực tiếp với bản rõ âm thanh P:
     $$X_3 = \text{AES}_{k\_enc}(X_2 \oplus P)$$
   - *Lưu ý quan trọng:* CBC-MAC chạy trên **bản rõ P**, không phải Ciphertext.

4. **Mặt nạ che giấu Tag (Tag Masking):**
   - Tạo khối Counter 0: `Flags (0x02) || Nonce N (12B) || Counter=0 (3B)`
   - Sinh dòng khóa: $S_0 = \text{AES}_{k\_enc}(\text{Counter 0})$
   - Tính Tag hoàn chỉnh:
     $$\text{Tag} = X_3 \oplus S_0 \quad (16\text{ bytes})$$

---

### Nhánh 2: Mã hóa âm thanh qua AES-CTR (Cột phải)

1. **Tạo khối Counter 1:**
   - Cấu trúc: `Flags (0x02) || Nonce N (12B) || Counter=1 (3B)`
2. **Sinh dòng khóa (Keystream):**
   $$S_1 = \text{AES}_{k\_enc}(\text{Counter 1})$$
3. **Mã hóa Payload:**
   Thực hiện phép XOR bit giữa bản rõ âm thanh P và dòng khóa S1:
   $$\text{Ciphertext} = P \oplus S_1 \quad (16\text{ bytes})$$

---

## 4. CẤU TRÚC KHUNG TRUYỀN WIRE (44 BYTES) VÀ GIAO DIỆN PHẦN CỨNG

Khung truyền cuối cùng trên đường truyền số được ghép nối nối tiếp:
$$\text{Khung Wire} = \underbrace{H\ (12\text{ bytes})}_{\text{Header đi rõ}} \ +\  \underbrace{\text{Ciphertext}\ (16\text{ bytes})}_{\text{Âm thanh mã hóa}} \ +\  \underbrace{\text{Tag}\ (16\text{ bytes})}_{\text{Mã xác thực CCM}} = \mathbf{44\text{ bytes}}$$

| Offset Byte | Độ dài | Tên trường | Ý nghĩa / Chức năng |
|:---:|:---:|:---|:---|
| 0 .. 3 | 4 bytes | `epoch32` | Chỉ số thế hệ khóa (dùng để tra cứu khóa `k_enc` tương ứng) |
| 4 .. 7 | 4 bytes | `sequence32` | Số thứ tự gói tin (dùng để chống tấn công phát lại - Anti-Replay) |
| 8 .. 11 | 4 bytes | `slot32` | Chỉ số thời gian slot TDMA/FHSS |
| 12 .. 27 | 16 bytes | `Ciphertext` | 32 mẫu âm thanh ADPCM 4-bit đã mã hóa qua AES-CTR |
| 28 .. 43 | 16 bytes | `Tag` | Chữ ký xác thực toàn vẹn NIST SP 800-38C |

- **Trên bus AXI4-Stream:** Khung 44 bytes tương ứng với **11 words 32-bit** (11 x 4B = 44B).
- Tín hiệu `m_axis_tlast` được kích hoạt ở word thứ 11 (word cuối cùng của trường Tag) để báo hiệu hoàn tất khung.
- **Tải logic:** Khi âm thanh là 48 kHz ADPCM (192 kb/s), tốc độ logic kèm Header và Tag trên wire là:
  $$192\text{ kb/s} \times \frac{44}{16} = \mathbf{528\text{ kb/s}}$$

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
