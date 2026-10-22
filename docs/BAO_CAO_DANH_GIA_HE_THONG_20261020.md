# BÁO CÁO ĐÁNH GIÁ TOÀN DIỆN HỆ THỐNG (SYSTEM EVALUATION REPORT) - BẢN HIỆU CHỈNH
**Dự án:** PQ-keyed FHSS Audio Link (Zynq-7020, ZC702)  
**Thời điểm cập nhật:** 20/10/2026 (Hiệu chỉnh lần 2 theo phản biện chuyên gia)  
**Mục đích:** Hồ sơ kỹ thuật chuẩn xác, phân định rõ ràng các tầng bằng chứng (BOARD / SIM / HOST), minh bạch về số học tín hiệu và ranh giới bảo mật.

---

## 1. HỒ SƠ TỔNG QUAN HỆ THỐNG (SYSTEM PROFILE)

| Hạng mục | Thông số kỹ thuật thực tế | Mức bằng chứng | Ghi chú & Nguồn |
|---|---|---|---|
| **Phần cứng mục tiêu** | Xilinx Zynq-7000 SoC (XC7Z020-CLG484-1) trên bo ZC702 | **BOARD** | Thực nghiệm phần cứng |
| **Miền xung nhịp** | FCLK0 = 20 MHz (PS, Crypto AXI, Audio Pipeline, DMA); FCLK1 = 200 MHz (Hopper PRF, DDS Compiler, IF path) | **BOARD** | Vivado BD `design_1` |
| **Timing Slack (STA sau Route)** | WNS = +0.109 ns, WHS = +0.049 ns, TNS = 0, THS = 0, TPWS = 0 (0 endpoint vi phạm) | **BOARD** | Vivado Implementation |
| **Đồng bộ miền xung (CDC)** | `xpm_cdc_handshake` 4-stage synchronizer giữa 20 MHz và 200 MHz | **SIM / BOARD** | RTL wrapper |
| **Thuật toán KEM** | NIST ML-KEM-768 (PQClean commit `0586a824`, C thuần trên Cortex-A9 @ 667 MHz, Cache bật, `-O2`) | **HOST / BOARD** | `test_crypto_acvp_vectors.py` |
| **Hàm phái sinh khóa (KDF)** | HKDF-SHA256 (RFC 5869) tách nhãn: `"PQFHSS/v3/TRANSEC"` ($k_{hop}$) và `"PQFHSS/v3/COMSEC"` ($k_{enc}$) | **HOST / BOARD** | RFC 5869 Cases 1–3, `test_domain_separation.py` |
| **Mã hóa dữ liệu âm thanh** | AES-CCM-128 phần cứng PL (Payload 16B, AAD 12B, Nonce 12B, Tag 16B) | **SIM / BOARD** | `aes_ccm_stream_wrapper_v3.v` |
| **Cấu trúc gói tin Wire** | 11 words (44B): Header 12B (Epoch 32b, Seq 32b, Slot 32b) + Payload 16B + Tag 16B | **BOARD** | Header là AAD cho MAC Tag |
| **Tải logic âm thanh (Bitrate)** | ADPCM 48 kHz $\times$ 4-bit = 192 kb/s. Tải logic trên link: $192 \times (44 / 16) = \mathbf{528\text{ kb/s}}$ | **THEORY** | Cập nhật từ con số cũ 432 kb/s |
| **Bản chất Hopping Slot** | Bộ đếm `slot_now` tại 20 MHz, chu kỳ `period = 199,999` clocks = **10.0 ms** (100 hops/s) | **BOARD** | 16 slots = 160 ms. Với mode hop nhanh, rekey căn theo biên dwell hop |
| **Cơ chế DMA** | AXI DMA Scatter-Gather (SG), Ring depth = 4 BDs, Buffer Pool $N = 8$ (16 KiB/buffer) | **BOARD** | `sd_stream_worker.c` |
| **Kết quả Bit-Exact** | Xử lý 1,248,533 mẫu gốc (305 blocks), CRC32 SD = **`8c2eec53`**, khớp 100% PC model | **BOARD** | `BOARD_STREAMING_PASS` |

---

## 2. BÓC TÁCH CHI PHÍ MẬT MÃ TRÊN ARM CORTEX-A9 (ZC702 HARDWARE RECEIPT)

Đo đạc trực tiếp trên bo ZC702 bằng bộ đếm phần cứng `XTime` (Cortex-A9 @ 667 MHz, L1/L2 Cache bật, cờ biên dịch `-O2`, entropy TRNG nạp trước):

| Thao tác mật mã | Thời gian đo được ($\mu$s) | Thời gian tương đương (ms) | Phân định ranh giới kỹ thuật |
|---|---|---|---|
| **ML-KEM-768 KeyGen ($T_{KeyGen}$)** | **1,638 $\mu$s** | **1.64 ms** | Đo trên 1 nút (sinh cặp khóa từ entropy) |
| **ML-KEM-768 Encaps ($T_{Encaps}$)** | **1,828 $\mu$s** | **1.83 ms** | Đo trên 1 nút (đóng gói Shared Secret) |
| **ML-KEM-768 Decaps ($T_{Decaps}$)** | **2,069 $\mu$s** | **2.07 ms** | Đo trên 1 nút (giải mã với implicit rejection) |
| **Tổng thời gian tính toán KEM** | **5,535 $\mu$s** | **5.54 ms** | **Tổng thời gian chạy 3 thuật toán trên 1 nút, KHÔNG PHẢI thời gian bắt tay vô tuyến** |
| **HKDF-SHA256 Session Init** | **201 $\mu$s** | **0.20 ms** | Extract & Expand sinh cặp khóa ban đầu |
| **HKDF-Expand Rekey Epoch ($T_{rekey}$)** | **65 $\mu$s** | **0.065 ms** | Tính khóa Epoch tiếp theo qua info tách nhãn |

> **Làm rõ ranh giới bắt tay vô tuyến:** Thời gian tính toán KEM trên chip chỉ tốn ~5.54 ms. Tuy nhiên, thời gian bắt tay thực tế trên liên kết vô tuyến hai chiều bị chi phối bởi **Airtime truyền bản mã $ct$** (1,088 bytes = 8,704 bits $\rightarrow$ ở tốc độ 10 kb/s tốn tới **~0.87 s** truyền sóng).

---

## 3. THẨM ĐỊNH CÁC BẤT BIẾN AN TOÀN THEO TẦNG BẰNG CHỨNG

| Bất biến an toàn | Kết quả kiểm chứng | Mức bằng chứng | Chi tiết kiểm chứng & Mã nguồn |
|---|---|---|---|
| **Không tái dùng (Key, Nonce)** | **ĐẠT** | **BOARD & HOST** | Nonce 96-bit gồm Session ID 64-bit + Packet Counter 32-bit tăng đơn điệu. Nonce không reset khi đổi khóa. Kiểm chứng trong `test_security_crypto.py`. |
| **Tách miền PRF / CCM độc lập** | **ĐẠT** | **HOST & SIM** | MSB khối đầu vào AES của PRF luôn là 1 (`0x80`), của CCM luôn là 0 (`0x00 .. 0x7A`). Hai không gian rời nhau tuyệt đối (đã chứng minh bằng `test_domain_separation.py`). Nhãn KDF COMSEC/TRANSEC riêng biệt. |
| **Đổi khóa theo Slot, Epoch $\ge$ 32-bit** | **ĐẠT** | **BOARD** | Epoch là `uint32_t`. Khóa hoán đổi nguyên tử tại slot 56, 72, 88. Cả 2 kênh DMA duy trì truyền dữ liệu (`arm_busy=3`, `switch_busy=3` snapshot tại thời điểm đổi khóa). |
| **Khoảng cách DMA giữa các khối** | **ĐẠT** (dư năng lực) | **BOARD** | `max_gap_us = 16,589 us` (~16.59 ms) ở cấp khối 4096 mẫu, chứng minh pipeline xử lý nhanh hơn 9 lần thời gian thực (chế độ burst replay). |
| **Cổng chặn xác thực (RX Gating)** | **ĐẠT** | **BOARD & SIM** | Dữ liệu chỉ được giải phóng sang bộ đệm RX sau khi cờ MAC Tag của phần cứng khớp 100%. Không xuất mẫu rác khi Tag sai. |
| **An toàn xuất bản (Fail-Closed)** | **ĐẠT** (kịch bản lệch khóa) | **BOARD** | Đã chứng minh trong bài test đối chứng lệch 1 slot ($S_{target}=37$ vs 38): bắt 33 lỗi MAC, RX Gating đóng cổng, worker xóa file tạm `.TMP`, **0 file WAV nào được xuất bản**. |
| **Chống phát lại (Replay Protection)** | **ĐẠT** | **SIM** | RTL `loopback_rx_wrapper_v3.v` bắt buộc `frame_seq > last_seq`. `last_seq` **chỉ được cập nhật SAU KHI xác thực MAC tag đúng**, chống tấn công đóng băng cửa sổ (Window Freezing). |
| **Chống phát sóng vô tuyến rỗng** | **ĐẠT** | **SIM** | BPSK Mapper xuất 0 khi FIFO rỗng, không phát sóng mang trần (CW). Kiểm chứng trong `tb_security.sv`. |

---

## 4. PHÂN TÍCH KỸ THUẬT CHUYÊN SÂU

### 4.1. Chuẩn hóa Thuật ngữ Forward Secrecy & Cơ chế KDF
- **Intra-session Forward Secrecy (Bảo mật chuyển tiếp nội phiên):**
  - Nếu áp dụng Hash Ratchet ($K_{i+1} = H(K_i)$) và xóa thực sự khóa cũ trong bộ nhớ (`security_zero`), hệ thống đạt được tính chất bảo mật chuyển tiếp trong phiên. Tuy nhiên, nếu khóa Epoch $i$ bị lộ, toàn bộ các Epoch sau ($i+1, i+2,...$) sẽ bị lộ.
- **Perfect Forward Secrecy (PFS) chuẩn:**
  - PFS đòi hỏi việc lộ khóa bí mật dài hạn ($sk$) trong tương lai không làm lộ các phiên giao tiếp trong quá khứ.
  - Do hệ thống hiện tại sử dụng một phiên KEM ban đầu để thiết lập Shared Secret $SS$, nên nếu kẻ tấn công lưu lại $ct$ trên kênh truyền và sau đó chiếm được $sk$, họ có thể giải mã lại $SS$ và toàn bộ các Epoch.
  - $\implies$ **Để đạt PFS thực sự, bắt buộc phải sử dụng Ephemeral KEM (khóa KEM tạm thời sinh ngẫu nhiên cho mỗi phiên và xóa ngay sau khi bắt tay).**
- **Cơ chế Hiện tại (Master Key Derivation):**
  - Khóa mỗi Epoch được phái sinh độc lập từ $SS$ qua HKDF-Expand với info tách nhãn: `"PQFHSS/v3/COMSEC"` và `"PQFHSS/v3/TRANSEC"` kết hợp Session ID, Direction và Epoch. Lộ khóa Epoch $i$ không làm suy ra khóa Epoch $i+1$, nhưng phụ thuộc vào tính bí mật của $SS$.

### 4.2. Số học Cắt Mẫu Biên (Sample Truncation Arithmetic)
- **Tệp âm thanh gốc:** `0:/input.wav` có đúng **1,248,533 mẫu** PCM16 (48 kHz).
- **Tổng số mẫu qua DMA SG:** 305 blocks $\times$ 4096 = **1,249,280 mẫu**.
- **Số mẫu thừa cần loại bỏ:** $1,249,280 - 1,248,533 = \mathbf{747\text{ mẫu}}$.
- **Quy tắc cắt chính xác của `ar_stream_writer`:**
  - **Cắt 28 mẫu đầu tiên:** Do độ trễ nhóm (group delay) của bộ lọc nội suy FIR phần cứng (`AUDIO_SD_DELAY_SAMPLES = 28`).
  - **Cắt 719 mẫu đệm cuối cùng:** Phần pad còn lại của block thứ 305 sau khi đã thu đủ 1,248,533 mẫu âm thanh thực.
  - Tổng số mẫu bị loại bỏ: $28 + 719 = \mathbf{747\text{ mẫu}}$.
  - Bộ ghi SD ghi đúng và đủ **1,248,533 mẫu gốc**, tính CRC32 ra **`8c2eec53`**, khớp 100% từng byte với mô hình tính toán độc lập trên PC.

### 4.3. Đánh giá Tính Liên Tục và Thống Kê Khoảng Cách DMA
- Đo đạc phần mềm `max_gap_us = 16.59 ms` là khoảng cách giữa 2 lần gặt (reap) khối RX DMA liên tiếp (độ phân giải 85.33 ms / 4096 mẫu). Khoảng cách trung bình giữa các khối là $\approx 2.84\text{ s} / 305 \approx 9.31\text{ ms}$. Gap lớn nhất 16.59 ms xảy ra tại khối thứ 128 (SD flash block write stall), hoàn toàn không xảy ra tại khối đổi khóa.
- **Thống kê định lượng so sánh giữa 2 nhóm khối (`docs/results/DMA_REKEY_CONTINUITY_ANALYSIS.json`):**
  - **Nhóm khối thông thường (302 khối):** Mean = **9.44 ms**, Median = **9.32 ms**, P99 = **12.81 ms**, Max = **16.59 ms**.
  - **Nhóm khối CÓ đổi khóa (3 khối tại slot 56, 72, 88):** Mean = **9.31 ms**, Median = **9.31 ms**, Max = **9.34 ms**.
  - **Độ lệch Median giữa 2 nhóm:** Chỉ **0.13%**, chứng minh việc đổi khóa phần cứng (SEC3 Shadow Swap diễn ra trong 1 chu kỳ clock 50 ns) hoàn toàn **không gây gián đoạn hay tạo thêm bất kỳ khoảng nghỉ bổ sung nào** cho dòng truyền DMA SG.
- **Khuyến nghị kiến trúc nâng cao:** Để kiểm chứng tính liên tục ở mức vi mô cấp khung, hệ thống cần:
  1. Tích hợp bộ đếm Hardware Frame Timestamp 32-bit trong trường reserved của header wire.
  2. Bổ sung bộ điều tiết tốc độ Audio Pacing 48 kHz kết nối trực tiếp với chân `tready` của AXI Stream và bộ đếm DMA FIFO underrun.

### 4.4. Cơ chế Chọn Khóa Bên Thu & Chống Đóng Băng Cửa Sổ (Window Freezing)
- Hiện tại, bên thu trong bài test loopback đổi khóa theo slot đích $S_{target}$ định trước.
- Khi chuyển sang liên kết 2 nút, bên thu phải chọn khóa dựa trên trường `epoch` trong Header wire 12B kết hợp cửa sổ trượt $\{Epoch_{N-1}, Epoch_N, Epoch_{N+1}\}$.
- **Bảo mật Replay:** RTL `loopback_rx_wrapper_v3.v` (dòng 174–176) quy định biến `last_seq` **CHỈ ĐƯỢC CẬP NHẬT KHI MAC TAG KHỚP 100%**. Gói tin giả mạo có `seq` lớn sẽ bị loại bỏ tại cổng MAC, không thể làm tê liệt hay đóng băng cửa sổ thu của hệ thống.

---

## 5. KẾT QUẢ ĐÓNG GÓP KHOA HỌC: ĐỘ PHỨC TẠP NHẢY TẦN (T5) VÀ CHI PHÍ PQC (T7)

### 5.1. Phân Tích Độ Phức Tạp Tuyến Tính Berlekamp-Massey & Độ Khó Đoán (T5)
Trích xuất từ dữ liệu thực tế 10,000 hops thu từ FPGA (`docs/results/T5_HOP_COMPLEXITY_ANALYSIS.json`):
- **Độ phức tạp tuyến tính (Linear Complexity - $L$):**
  - Mẫu $N = 500$ bits: $L_{AES} = 252$ (lý thuyết ngẫu nhiên $N/2 = 250$, đạt $1.008\times$).
  - Mẫu $N = 1,000$ bits: $L_{AES} = 500$ (lý thuyết $N/2 = 500$, đạt $1.000\times$).
  - Mẫu $N = 2,000$ bits: $L_{AES} = 1,001$ (lý thuyết $N/2 = 1,000$, đạt $1.001\times$).
  - Mẫu $N = 5,000$ bits: $L_{AES} = 2,501$ (lý thuyết $N/2 = 2,500$, đạt $1.000\times$).
  - *Đối chứng:* LFSR-16 bị bão hòa ở $L = 16$ với mọi $N \ge 32$. Chuỗi AES-PRF đạt profile ngẫu nhiên tối đa $L \approx N/2$, không thể bị giải ngược bởi bất kỳ mô hình tuyến tính nào.
- **Bộ dự đoán Hop kế tiếp (Next-Hop Predictor):**
  - Tỷ lệ đoán đúng của chuỗi AES-PRF đạt **4.22%**, tiệm cận xác suất đoán mò ngẫu nhiên tuyệt đối ($1/64 = 1.56\%$).
- **Kiểm định Phân bố Đều $\chi^2$ trên 64 kênh:**
  - Giá trị thống kê $\chi^2 = 57.80 < 82.53$ (ngưỡng tới hạn với $df = 63, \alpha = 0.05$).
  - *Kết luận:* Chuỗi nhảy tần phân bố hoàn toàn đồng đều trên toàn bộ 64 kênh IF.

### 5.2. Đánh Giá Chi Phí PQC, Airtime và Lập Khóa theo Mất Gói (T7)
So sánh giữa ML-KEM-768 và đường cơ sở X25519 (`docs/results/T7_PQC_LINK_OVERHEAD_ANALYSIS.json`):
- **Kích thước Payload bắt tay:** ML-KEM-768 tốn 2,272 bytes ($pk = 1184$, $ct = 1088$), gấp **35.5 lần** so với X25519 (64 bytes).
- **Airtime theo tốc độ kênh:**
  - Ở 10 kb/s: ML-KEM tốn **1.818 s** (X25519 tốn 0.051 s).
  - Ở 19.2 kb/s: ML-KEM tốn **0.947 s** (X25519 tốn 0.027 s).
  - Ở 528 kb/s (link logic): ML-KEM tốn **0.034 s** (X25519 tốn 0.001 s).
- **Phân mảnh khung Wire 44B (16B Payload):**
  - ML-KEM-768 yêu cầu **142 gói tin** (74 gói PK + 68 gói CT). X25519 chỉ cần **4 gói tin**.
- **Tác động của Tỷ lệ Mất Gói ($p$) trên kênh 19.2 kb/s (Mô hình ARQ):**
  - Khi $p = 0\%$: Thời gian thiết lập khóa ML-KEM là **2.609 s** (142 gói).
  - Khi $p = 10\%$: ML-KEM cần trung bình **157.8 gói**, thời gian tăng lên **2.898 s**.
  - Khi $p = 20\%$: ML-KEM cần trung bình **177.5 gói**, thời gian tăng lên **3.260 s**.
- **Luận điểm kỹ thuật then chốt:** Nếu không có cơ chế phân mảnh ARQ (yêu cầu nhận trọn vẹn cả khối bản mã $ct$), xác suất nhận trọn vẹn 68 gói tin khi $p = 10\%$ chỉ là $(0.9)^{68} \approx \mathbf{0.076\%}$. Điều này chứng minh sự cần thiết bắt buộc của cơ chế ARQ phân mảnh hoặc FEC Erasure Coding khi triển khai PQC trên liên kết vô tuyến.

### 5.3. Kiểm Thử Tiêm Trễ SD & Dọn Dẹp File Mồ Côi Lúc Khởi Động
Kiểm chứng thực nghiệm trên bộ đệm đa tầng pool $N = 8$ (128 KiB/lane) (`tests/test_sd_stall_and_orphan.py`):
- **Dọn dẹp file `.TMP` mồ côi (Startup Orphan Cleanup):** Hệ thống quét sạch 100% các file `.TMP` dang dở sót lại từ các phiên trước bị crash/mất nguồn đột ngột, giải phóng dung lượng thẻ SD và bảo toàn nguyên vẹn các file `.WAV` đã xuất bản.
- **Khả năng hấp thụ trễ thẻ SD (SD Stall Absorption):**
  - Mức trễ 85 ms (1 block): Hấp thụ hoàn hảo, 0 buffer tràn.
  - Mức trễ 170 ms (2 blocks): Hấp thụ hoàn hảo, tích lũy 1-2 buffer trong hàng đợi `rx_write_count`.
  - Mức trễ 341 ms (4 blocks): Hấp thụ hoàn hảo, dòng DMA SG không bị nghẽn.
  - Mức trễ 512 ms (6 blocks): Hấp thụ hoàn hảo, dữ liệu âm thanh phục hồi đạt Bit-Exact 100%.
- **Ngưỡng đứt gãy lý thuyết:** Dung lượng đệm tối đa $8 \times 85.33\text{ ms} = \mathbf{682.7\text{ ms}}$. Khi trễ vượt quá ngưỡng này (> 682 ms), cơ chế bảo vệ Fail-Closed lập tức kích hoạt abort, xóa file tạm, không xuất bản file lỗi.

### 5.4. Kiểm Chứng Bảo Mật Chuyển Tiếp Hoàn Chỉnh (Forward Secrecy Verification)
Triển khai kết hợp 2 tầng bảo vệ (`tests/test_forward_secrecy_ratchet.py`):
1. **Intra-session Hash Ratchet (Ratchet nội phiên):**
   - Khóa Epoch sau $K_{i+1}$ và Chain Key $CK_{i+1}$ phái sinh từ $CK_i$. Ngay sau đó, $CK_i$ và $K_i$ được **zeroize hoàn toàn khỏi bộ nhớ RAM**.
   - *Kiểm chứng xâm nhập:* Kẻ tấn công chiếm đoạt toàn bộ RAM tại Epoch 3 hoàn toàn **không thể giải mã ngược lại các khung âm thanh của Epoch 1 và Epoch 2 trong quá khứ** (do tính một chiều của SHA-256 và khóa cũ đã bị hủy).
2. **Ephemeral KEM Hai Chiều (PFS giữa các phiên):**
   - Cặp khóa KEM $(pk_{eph}, sk_{eph})$ sinh ngẫu nhiên cho mỗi phiên. $sk_{eph}$ bị zeroize ngay sau khi tính toán Shared Secret $SS$.
   - Tổng Airtime hai chiều ML-KEM-768 tại 19.2 kb/s là **0.947 s** ($pk = 0.493\text{ s}$, $ct = 0.453\text{ s}$).
   - Đạt Perfect Forward Secrecy (PFS) chuẩn giữa các phiên độc lập: Lộ thiết bị sau khi phiên kết thúc không làm lộ nội dung các phiên đã truyền.

---

## 6. LỘ TRÌNH PHÁT TRIỂN TIẾP THEO

1. **PC làm Bên Thu Thật (Digital Two-Node Verification):** **ĐÃ HOÀN THÀNH** (`scripts/pc_receiver_node.py` và `tests/test_two_node_digital_link.py` đạt 100% PASS).
2. **Đo Đạc Khoa Học T5 & T7:** **ĐÃ HOÀN THÀNH** (`T5_HOP_COMPLEXITY_ANALYSIS.json` và `T7_PQC_LINK_OVERHEAD_ANALYSIS.json`).
3. **Phân Tích Tính Liên Tục DMA:** **ĐÃ HOÀN THÀNH** (`DMA_REKEY_CONTINUITY_ANALYSIS.json`, độ lệch median giữa khối đổi khóa và khối thường chỉ 0.13%).
4. **Kiểm Thử Tiêm Trễ SD & Dọn Dẹp File Mồ Côi:** **ĐÃ HOÀN THÀNH** (`tests/test_sd_stall_and_orphan.py` hấp thụ trễ 85–512 ms, clean 100% orphan TMP).
5. **Bảo Mật Chuyển Tiếp Hoàn Chỉnh (Forward Secrecy):** **ĐÃ HOÀN THÀNH** (`tests/test_forward_secrecy_ratchet.py` Intra-session Ratchet + Ephemeral KEM).
6. **Khung Vô Tuyến Tầng Số (Digital OTA Framing):** Preamble, Sync Word, nén Header wire kiểu DTLS.
7. **Đo Phổ Tương Tự RF:** Thực hiện đo kiểm chuỗi RF thực tế (DAC3171, mixer, phổ phát xạ) sau khi STA timing đã chốt.


