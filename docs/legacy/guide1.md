
# AGENT BRIEF: POST-QUANTUM FREQUENCY HOPPING LINK (PQ-keyed FHSS Audio Link)

> Tài liệu này dành cho AI agent làm việc trong repo của dự án. Đọc toàn bộ trước khi sửa bất kỳ file nào. Người dùng là sinh viên làm đồ án tốt nghiệp trên Zynq-7000 (ZC702).

---

## 0. QUY TẮC LÀM VIỆC (đọc trước)

1. **Không bịa về code hiện có.** Mọi khẳng định về RTL/phần mềm hiện tại phải dựa trên việc đọc file trong repo. Không chắc thì ghi "chưa xác nhận" và hỏi người dùng.
2. **Giải quyết mục 2 (ẩn số) trước** khi thiết kế phần phụ thuộc vào chúng. Bước đầu tiên của dự án là **Giai đoạn 0**.
3. **Đo, không cam kết.** Mọi chỉ tiêu hiệu năng là giả thuyết cho tới khi có số đo. Báo cáo cả kết quả xấu.
4. **Mỗi mô-đun mới phải có kiểm thử tự động** (vector chuẩn hoặc so với mô hình Python) trước khi tích hợp.
5. **Làm từng bước nhỏ, commit nhỏ**, giữ chế độ cũ chạy được (cần làm baseline so sánh).
6. **Không in, log hay commit khóa bí mật thật.** Khóa thử nghiệm phải được đánh dấu rõ là khóa test.
7. **Không tuyên bố quá mức** (xem mục 8).
8. Khi có lựa chọn thiết kế ảnh hưởng tài nguyên/bảo mật, **nêu phương án, ưu nhược điểm, đề xuất**, rồi để người dùng chốt.

---

## 1. DỰ ÁN TRONG MỘT ĐOẠN

Hệ thống truyền thanh nhảy tần trên Zynq-7000. Baseline đã chạy: audio → ADPCM → AES-128 (khóa nạp cố định từ thẻ SD) → bộ hop → DAC3171 → LO → anten (quan sát phổ), kèm loopback số: giải mã AES → giải nén ADPCM → ghi âm thanh ra thẻ SD. Dự án **bổ sung lớp khóa hậu lượng tử**: khóa phiên thương lượng bằng **ML-KEM-768** làm gốc cho cả mã hóa dữ liệu (COMSEC) lẫn mẫu nhảy tần (TRANSEC), và **đánh giá thực nghiệm** (độ khó đoán của hop, chi phí PQC, rekey không gián đoạn).

**Đóng góp (mức tích hợp, không phải thuật toán mới):**

1. Khóa ML-KEM → HKDF → `k_enc`, `k_hop` (và `k_mac`).
2. Một lõi AES chia sẻ thời gian cho mã hóa payload và PRF hop.
3. So sánh độ khó đoán của hop: tuyến tính, LFSR, AES-PRF.
4. Chi phí PQC thực đo: thời gian trên ARM, airtime, lập khóa theo mất gói, so với X25519.
5. Rekey không gián đoạn, đo bằng file thu trên thẻ SD.

**Ngoài phạm vi (non-goals):** máy thu RF, đo chống nhiễu RF thật, đồng bộ RF thật, chứng minh bảo mật hình thức, chống side-channel, bảo vệ vật lý (xóa khóa khi tamper).

**Kịch bản ứng dụng minh họa:** liên lạc thoại nội bộ cho lực lượng bảo vệ hạ tầng trọng yếu (nội dung bí mật dài hạn, thiết bị sống lâu, nguy cơ nghe lén/gây nhiễu).

---

## 2. HIỆN TRẠNG VÀ ẨN SỐ CẦN XÁC NHẬN

### 2.1. Sự kiện người dùng đã cung cấp

- Nén ADPCM 4:1 (705,6 → 176,4 kbps), trễ đầu-cuối 2,947 ms; có lọc FIR.
- AES-128 phần cứng: 11 chu kỳ/khối 128-bit, 232,7 Mbps ở 20 MHz; entropy sau mã hóa 7,9999/8.
- DDS 200 MSPS, Radar Sweep đạt 10.000 hops/s, băng quét đến 90 MHz; các chế độ SINCGARS, Fast Hopping, Radar Sweep.
- Hai miền xung nhịp: Baseband 20 MHz (AES, ADPCM, FIR) và RF 200 MHz (FIFO, CIC, DDS, Mixer), nối bằng Async FIFO.
- Tài nguyên: 20,55% LUT, 12,86% FF, 18,93% BRAM, 12,27% DSP; WNS dương.
- Khóa AES nạp cố định từ thẻ SD. Có loopback số ghi ra thẻ SD.

### 2.2. Ẩn số (agent phải tự xác nhận bằng cách đọc repo, nếu không được thì hỏi)

| ID | Ẩn số                                                                                                         | Cách xác nhận                 |
| -- | --------------------------------------------------------------------------------------------------------------- | -------------------------------- |
| U1 | **Chế độ AES hiện tại: ECB hay CTR (người dùng chưa chắc)**                                     | Giai đoạn 0 (bên dưới)      |
| U2 | Dữ liệu được điều chế vào DDS bằng cách nào (FSK/PSK trên DDS hay cách khác)                     | Đọc RTL khối điều chế      |
| U3 | Lõi AES mở rộng khóa trực tiếp (on-the-fly) hay lưu sẵn round key; có đường giải mã riêng không | Đọc RTL lõi AES               |
| U4 | Cấu trúc khung hiện có (nếu có), kích thước khung ADPCM                                                | Đọc RTL/ C                     |
| U5 | Nguồn entropy sẵn có (TRNG?)                                                                                 | Đọc dự án Vivado/ phần mềm |
| U6 | Cách trích chuỗi hop ra ngoài (ILA, UART, AXI)                                                              | Đọc block design               |

---

## 3. GIAI ĐOẠN 0: XÁC ĐỊNH CHẾ ĐỘ AES (làm đầu tiên)

**Vì sao quan trọng:** ECB làm lộ cấu trúc của âm thanh (hai khối bản rõ giống nhau cho hai khối mã giống nhau), không có xác thực, nên không được dùng cho lớp khóa PQC. Entropy 7,9999/8 **không phân biệt** được ECB với CTR.

**Thử nghiệm xác định (dùng khóa test cố định):**

1. Mã hóa một thông điệp 32 byte toàn 0x00 (hai khối giống nhau). Hai khối mã **giống nhau** → ECB.
2. Mã hóa cùng thông điệp hai lần ở hai thời điểm khác nhau (không đổi khóa). Hai kết quả **khác nhau** → có bộ đếm tiến triển (CTR hoặc tương tự); **giống nhau** → ECB, hoặc CTR có bộ đếm/nonce đặt lại về giá trị cũ.
3. Đọc RTL: tìm thanh ghi bộ đếm/IV, tín hiệu nonce, và đường giải mã.

| Kết quả              | Kết luận                                              | Hành động                                                                                              |
| ---------------------- | ------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| (1) giống, (2) giống | ECB                                                     | Thay bằng CTR/AEAD (mục 5.4); lõi chỉ cần chiều mã hóa                                            |
| (1) khác, (2) khác   | CTR với bộ đếm tiến triển                         | Kiểm tra cấu trúc nonce/bộ đếm; bảo đảm không đặt lại khi khởi động lại với cùng khóa |
| (1) khác, (2) giống  | CTR với bộ đếm/nonce đặt lại về cùng giá trị | **Lỗi bảo mật**: dùng lại keystream với cùng khóa; sửa nonce theo mục 5.4                 |

**Ghi kết quả vào `docs/aes_mode_findings.md`** (kết luận, bằng chứng, vị trí file RTL) và báo người dùng.

**Ghi chú thiết kế:** CTR và PRF hop chỉ cần AES **chiều mã hóa**. Nếu lõi hiện có cả mã hóa lẫn giải mã (do ECB), sau khi chuyển sang CTR có thể bỏ đường giải mã; đây là nguồn tiết kiệm tài nguyên cần đo.

---

## 4. KIẾN TRÚC ĐÍCH

### 4.1. Phân chia PS/PL

- **PS (ARM Cortex-A9):** ML-KEM-768 (PQClean), HKDF-SHA256, key confirmation, điều khiển khóa/epoch qua AXI-Lite, giao tiếp PC (GCS) qua UART/Ethernet, FATFS và DMA như hiện tại.
- **PL (FPGA):** ADPCM, FIR, **một lõi AES chia sẻ thời gian**, bộ PRF hopper, khung hóa, DDS/DAC, thanh ghi khóa đôi.
- **GCS (PC, Python):** giữ khóa riêng ML-KEM, Decaps, tính chuỗi hop dự đoán, phân tích file SD.

### 4.2. Phân cấp khóa và giao thức (một chiều, KEM tĩnh)

1. GCS sinh cặp khóa ML-KEM-768 tĩnh; thiết bị phát ghim sẵn `pk` (1184 B).
2. Thiết bị phát chạy Encaps(`pk`) → `ct` (1088 B) và `SS`; GCS chạy Decaps(`ct`) → `SS`.
3. **HKDF-SHA256**(`SS`, hash transcript, ID thiết bị, tham số thuật toán) → `k_enc`, `k_hop`, `k_mac` (mỗi khóa 128-bit, nhãn miền khác nhau). Gắn tham số để chống hạ cấp.
4. **Key confirmation**: MAC trên transcript hai chiều (ML-KEM giải mã sai vẫn trả về khóa ngẫu nhiên, không báo lỗi).
5. Trong phạm vi hiện tại `ct` đi qua UART/Ethernet; gửi trên khung rendezvous của link chỉ để đo airtime.

### 4.3. Bộ hop PRF

- `ChannelIndex = 6 bit thấp của AES(k_hop, epoch(32b) ‖ slot(32b) ‖ nhãn miền 64b)`. 64 kênh, không thiên lệch vì 64 là lũy thừa của 2.
- **Phi trạng thái**: chỉ số kênh là hàm của (khóa, epoch, slot), nên tái đồng bộ chỉ cần biết slot hiện tại.
- Giữ lại các chế độ hop cũ (Radar Sweep tuyến tính, SINCGARS-like, Fast Hopping) và thêm **chế độ LFSR** (ghi rõ độ dài thanh ghi) làm baseline. Chọn chế độ qua thanh ghi cấu hình.

### 4.4. Khung truyền

- Header: `epoch` (32b), `seq` (32b khuyến nghị; nếu 16b thì phải đổi epoch trước khi quay vòng).
- Payload: gộp nhiều khung ADPCM để giảm overhead của tag.
- **Tag bắt buộc**, tối thiểu 64-bit (ưu tiên 128-bit nếu airtime cho phép). Header nằm trong dữ liệu được xác thực.
- Bên nhận có cửa sổ chống phát lại.

### 4.5. Chế độ mã hóa xác thực (chọn một, người dùng chốt)

| Phương án                                      | Ưu                                                                                                 | Nhược                                                      |
| ------------------------------------------------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| **AES-CCM** (CTR + CBC-MAC)                 | Chỉ cần chiều mã hóa của một lõi AES, không cần khối nhân GHASH, chuẩn NIST SP 800-38C | Hai lượt tính, nhưng tải thấp nên chấp nhận được |
| **CTR + AES-CMAC** (khóa `k_mac` riêng) | Chỉ cần chiều mã hóa; đơn giản, tái dùng cùng lõi                                       | Phải ghép đúng thứ tự mã-hóa-rồi-MAC                |
| **AES-GCM**                                 | Chuẩn phổ biến                                                                                   | Cần thêm khối GHASH (nhân GF(2^128)), tốn tài nguyên  |

Khuyến nghị: CCM hoặc CTR + CMAC vì khớp với mục tiêu một lõi AES dùng chung. Đây là đề xuất cần được đánh giá, không phải kết luận.

**Nonce/bộ đếm:** `epoch ‖ hướng ‖ seq ‖ chỉ số khối`, đơn điệu, **không bao giờ đặt lại** khi cùng khóa; không dùng lại giữa lần khởi động.

### 4.6. Chia sẻ thời gian lõi AES

- Làm **hai bản**: (A) hai lõi riêng (baseline), (B) một lõi dùng chung với FSM.
- Vấn đề phải xử lý ở (B): lưu round key của cả `k_enc`/`k_mac` và `k_hop` (hoặc nạp lại khóa mỗi lần chuyển); **hop có hạn chót cứng** (chỉ số kênh phải sẵn sàng trước ranh giới slot) trong khi audio có đệm, nên ưu tiên hop hoặc tính trước vài slot vào FIFO; chuyển chỉ số kênh từ miền 20 MHz sang 200 MHz bằng cơ chế qua miền xung nhịp.
- Ước lượng tải (cần kiểm chứng): 20 MHz / 11 chu kỳ ≈ 1,8 triệu khối/s; hop 10.000/s cộng audio 176,4 kbps (≈ 1.400 khối/s) chỉ chiếm ≈ 0,6%.

### 4.7. Rekey không gián đoạn

- Thanh ghi **ACTIVE/PENDING cho tất cả các khóa** (`k_enc`, `k_mac`, `k_hop`), chuyển **cùng lúc** ở ranh giới khung theo bit `epoch`, để hop và mã hóa không lệch nhau.
- ARM chạy ML-KEM nền; giữ khóa cũ tới khi nhận khung xác thực đầu tiên bằng khóa mới (có trần thời gian cỡ vài giây); rồi xóa khóa cũ.
- Rủi ro cần xử lý: hai bên lệch epoch nếu mất bản tin cuối; cần commit hoặc thử cả hai epoch.

### 4.8. Entropy

Zynq-7000 không có TRNG sẵn. Chọn (a) ring-oscillator TRNG trên PL kèm kiểm tra sức khỏe, hoặc (b) nguồn tạm **có ghi chú rõ**. Không dùng hạt giống cố định cho các phép đo cuối. Nêu lựa chọn trong báo cáo.

---

## 5. KẾ HOẠCH THỰC THI

Mức ưu tiên: **[M1]** bắt buộc, **[M2]** đóng góp chính, **[M3]** nếu còn thời gian. Mỗi giai đoạn khoảng 2 tuần (điều chỉnh theo thời gian người dùng còn).

### Giai đoạn 0: Xác nhận hiện trạng [M1]

- [ ] Xác nhận U1–U6 (mục 2.2); thử nghiệm xác định chế độ AES (mục 3).
- [ ] Ghi `docs/aes_mode_findings.md` và `docs/baseline_inventory.md` (cấu trúc repo, khối RTL, giao diện AXI, cách trích hop).

- **Xong khi:** người dùng xác nhận kết luận về chế độ AES và kiến trúc hiện có.

### Giai đoạn 1: Hop PRF và khung dữ liệu [M1]

- [ ] Chuyển lõi AES về CTR + xác thực (mục 4.5) nếu Giai đoạn 0 yêu cầu.
- [ ] Thêm bộ PRF Hopper (khóa tĩnh test) và chế độ LFSR; giữ các chế độ cũ.
- [ ] Định nghĩa khung (mục 4.4) và bộ đếm nonce.
- [ ] Luồng loopback ghi file **tham chiếu chỉ qua ADPCM** (không mã hóa) để so sánh.
- [ ] Script PC tính chuỗi hop tham chiếu từ khóa test.

- **Xong khi:** chuỗi hop trích từ FPGA (10.000 slot) khớp tham chiếu PC (0 sai khác); khóa sai cho chuỗi khác; giải mã đúng với khóa đúng; mọi kiểm thử KAT qua.

### Giai đoạn 2: ML-KEM và quản lý khóa [M1–M2]

- [ ] Port PQClean ML-KEM-768 lên A9 (bare-metal hoặc FreeRTOS/Linux); ghi nhận bộ nhớ và stack.
- [ ] HKDF-SHA256, key confirmation, giao tiếp PC qua UART/Ethernet (GCS thực hiện Decaps).
- [ ] Nguồn entropy (mục 4.8).
- [ ] Thanh ghi khóa đôi ACTIVE/PENDING qua AXI-Lite; rekey ở ranh giới khung (mục 4.7).

- **Xong khi:** hai bên ra cùng `SS` và cùng `k_hop`, `k_enc`; KAT của PQClean qua; rekey chạy mà audio liên tục (số khung mất được đo và báo cáo).

### Giai đoạn 3: Lõi AES dùng chung [M2]

- [ ] Bản (A) và bản (B) như mục 4.6.
- [ ] Báo cáo tài nguyên Vivado cho cả hai bản (phần trăm của lõi AES và phần trăm của tổng thiết kế); kiểm tra timing hai miền xung nhịp.

- **Xong khi:** bản (B) qua toàn bộ kiểm thử của Giai đoạn 1–2, và có bảng so sánh tài nguyên.

### Giai đoạn 4: Thực nghiệm [M1–M2]

Xem mục 6.

### Giai đoạn 5: Nhiễu giả lập, crypto-agility, tích hợp, báo cáo [M3 và hoàn thiện]

- [ ] Giả lập jammer số trong loopback (gọi đúng là giả lập).
- [ ] Crypto-agility: tham số hóa ML-KEM-512/768/1024 và AES-128/256, đo chi phí.
- [ ] Mở rộng nếu còn thời gian: ephemeral hai chiều qua UART (forward secrecy), hybrid X25519 + ML-KEM.
- [ ] Tích hợp, kiểm thử tổng hợp, hỗ trợ viết báo cáo.

---

## 6. THỰC NGHIỆM VÀ CHỈ SỐ

| ID      | Thực nghiệm                                           | Phương pháp                                                                                                                                                                                             | Chỉ số                                                                                                   |
| ------- | ------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| E0      | Đúng chức năng                                      | So chuỗi hop FPGA với tham chiếu PC; thử khóa sai                                                                                                                                                     | Số sai khác (kỳ vọng 0 với khóa đúng)                                                              |
| E1      | Độ khó đoán của hop (tuyến tính, LFSR, AES-PRF) | Trích 10.000 hop mỗi cơ chế, đổi thành bit (6 bit/hop); Berlekamp–Massey trên GF(2); bộ dự đoán hop kế sau n hop quan sát; chi-square 64 kênh; khoảng cách tối thiểu; tự tương quan | Độ phức tạp tuyến tính (PRF kỳ vọng gần N/2), tỷ lệ dự đoán đúng (PRF kỳ vọng gần 1/64) |
| E2      | Chi phí PQC                                            | Bộ đếm chu kỳ hoặc GPIO lên osilo cho KeyGen/Encaps/Decaps; lặp ≥ 100 lần; so X25519 và ML-KEM-512/1024                                                                                          | Trung bình ± độ lệch chuẩn (ms, chu kỳ)                                                             |
| E3      | Airtime và lập khóa                                  | Airtime của`ct` theo tốc độ net đo được; mô hình/mô phỏng phân mảnh, ARQ, mất gói 0/1/5/10/20%                                                                                           | Thời gian lập khóa và xác suất thành công theo mất gói                                           |
| E4      | Chất lượng audio và rekey                           | So hash/CRC ADPCM trước-sau; CRC32 từng khung; SNR so với file chỉ ADPCM; đếm khung mất/lặp, glitch quanh thời điểm đổi epoch                                                                | Số khung mất, SNR                                                                                        |
| E5      | Tài nguyên                                            | Báo cáo Vivado bản (A) và (B)                                                                                                                                                                          | LUT/FF/BRAM/DSP                                                                                            |
| E6      | Phổ                                                    | Spectrogram/persistence, thời gian xác lập DAC/DDS mỗi lần đổi tần                                                                                                                                 | Hình thái phổ, thời gian xác lập                                                                     |
| E7 [M3] | Nhiễu giả lập                                        | Trong loopback, đánh dấu tỷ lệ kênh bị nhiễu; so jammer bám đuổi (đoán hop kế, có độ trễ phản ứng) với jammer phủ ngẫu nhiên, trên hop tuyến tính và PRF                       | Chất lượng audio theo tỷ lệ kênh bị nhiễu                                                          |

**Lưu ý:** loopback số không có kênh truyền nên "BER" sẽ bằng 0 theo thiết kế; dùng nó như phép kiểm tính đúng, không như phép đo chất lượng link. Độ phức tạp tuyến tính cao một mình **không chứng minh** tính khó đoán; luôn kèm phép thử dự đoán.

---

## 7. QUY TRÌNH KIỂM CHỨNG BẮT BUỘC

- **AES/CTR/CCM/CMAC:** kiểm với vector chuẩn NIST; so với thư viện tham chiếu trên PC (ví dụ `cryptography`/`pycryptodome`).
- **ML-KEM và HKDF:** dùng KAT của PQClean và vector chuẩn HKDF (RFC 5869); so kết quả ARM với tham chiếu PC.
- **Verilog:** testbench tự kiểm (có thể dùng cocotb), so với mô hình Python, rồi kiểm trên phần cứng bằng ILA.
- **Mọi phép đo:** nêu điều kiện (xung nhịp, tối ưu hóa, cấu hình), số lần lặp, thống kê; lưu dữ liệu thô vào `data/` kèm script tạo bảng/đồ thị.

---

## 8. CHÍNH SÁCH TUYÊN BỐ

**Được phép nêu (có điều kiện):**

- "Khóa phiên được thương lượng bằng ML-KEM-768, một thuật toán hậu lượng tử chuẩn hóa (FIPS 203)."
- "Mẫu nhảy tần sinh từ AES-PRF theo khóa phiên; so sánh với hop tuyến tính và LFSR cho kết quả như đã đo."
- "Chi phí PQC đo được là ... trên ARM Cortex-A9."

**Không được nêu:**

- "Hệ thống chống lượng tử toàn bộ" (chỉ phần thiết lập khóa là hậu lượng tử).
- "Chống nhiễu đã được kiểm chứng" hay bất kỳ số J/S, PER, tầm hoạt động nào (chưa có máy thu RF); giả lập số phải gọi là giả lập.
- "LPI/LPD", "kẻ địch không thể phát hiện/bám theo" (dải nhảy nằm trong băng thông tức thời của máy thu SDR thông thường).
- "Zero-trust", "bảo mật tuyệt đối", "không thể bị phá".
- "Chưa có công trình nào" (chỉ được viết "trong các công trình khảo sát được ...").

**Giới hạn phải ghi trong báo cáo:** không có máy thu RF; đồng bộ thời gian mô phỏng; khóa PQC đi qua cáp; KEM tĩnh một chiều nên chưa có forward secrecy; AES-128 và ML-KEM-768 thấp hơn mức CNSA 2.0 (ML-KEM-1024, AES-256); không có TRNG sẵn; khóa nằm trong bộ nhớ hệ thống, chưa có xóa khóa khi tamper, chưa đánh giá side-channel; ADPCM 176,4 kbps tốn băng thông hơn vocoder tốc độ thấp.

---

## 9. QUY ƯỚC ĐẦU RA

- Tài liệu: `docs/` (phát hiện, quyết định thiết kế, kết quả đo). Mỗi quyết định thiết kế ghi lý do và phương án đã loại.
- RTL: `rtl/`; phần mềm ARM: `sw/`; script PC: `scripts/`; dữ liệu đo: `data/`. Điều chỉnh theo cấu trúc repo thực tế.
- Mỗi lần hoàn thành một giai đoạn: tóm tắt ngắn (đã làm gì, kết quả kiểm thử, số đo, vấn đề tồn đọng, câu hỏi cho người dùng).
- Khi viết mô-đun mới, kèm testbench và hướng dẫn chạy kiểm thử.

---

## 10. CÁC QUYẾT ĐỊNH CẦN NGƯỜI DÙNG CHỐT

1. Chế độ mã hóa xác thực: CCM, CTR + CMAC, hay GCM (mục 4.5).
2. Nguồn entropy: TRNG ring-oscillator hay nguồn tạm (mục 4.8).
3. Có làm Mức 3 (ephemeral, hybrid, nhiễu giả lập) hay không.
4. Tốc độ hop mục tiêu cho chế độ PRF (sau khi đo thời gian xác lập DAC/DDS).
5. Thời gian còn lại để chỉnh độ dài các giai đoạn.

---

## 11. TÀI LIỆU THAM KHẢO (kiểm tra lại trước khi trích dẫn)

1. NIST FIPS 203 (ML-KEM), 2024; NIST FIPS 197 (AES); NIST SP 800-38C (CCM); NIST SP 800-38B (CMAC); NIST SP 800-38D (GCM); RFC 5869 (HKDF).
2. NSA, CNSA 2.0, 2022.
3. Khan et al., "Future-Proofing Security for UAVs With Post-Quantum Cryptography: A Review," IEEE OJ-COMS, vol. 5, 2024.
4. Strasser, Pöpper, Čapkun, Čagalj, "Jamming-resistant Key Establishment using Uncoordinated Frequency Hopping," IEEE S&P, 2008.
5. NCC Group (Fox-IT), Technical Advisory – ExpressLRS vulnerabilities allow for hijack of control link.
6. PX4 Documentation, MAVLink Message Signing.
7. Malina et al., "On the Efficiency and Security of Quantum-resistant Key Establishment Mechanisms on FPGA Platforms," SECRYPT 2022.
8. Khodeir et al., "Optimal Selection of PN Code Sequence for a DDS Frequency Hopping Transmitter," ICEENG 2014.
