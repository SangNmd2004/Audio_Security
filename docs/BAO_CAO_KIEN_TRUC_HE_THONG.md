# BÁO CÁO TOÀN DIỆN KIẾN TRÚC VÀ TRẠNG THÁI HIỆN TẠI CỦA HỆ THỐNG

> **Bản nền lịch sử:** cập nhật RTL/firmware security v2 tại
> [SECURITY_V2_BUILD_GUIDE.md](SECURITY_V2_BUILD_GUIDE.md). Các tuyên bố
> Zero-Latency, chuẩn RF và số đo cũ trong báo cáo này chưa phải kết quả nghiệm thu
> cho v2. Clock BD thực tế FCLK0=20 MHz, FCLK1=200 MHz. Xem kết quả build/kiểm thử
> mới trong `build/security/`; phần entropy thật và RF/DMA thực nghiệm cần bo.

## HỆ THỐNG TRUYỀN THÔNG NHẢY TẦN BẢO MẬT HẬU LƯỢNG TỬ (POST-QUANTUM SECURE FREQUENCY HOPPING SDR)
*Nền tảng: Xilinx Zynq-7000 SoC (XC7Z020-CLG484-1) + TI DAC3171 + Analog RF Synthesizers (8V97051 / MAX2871)*  
*Thời gian cập nhật: Tháng 10/2026*

---

## 1. TỔNG QUAN HỆ THỐNG (EXECUTIVE SUMMARY)

Hệ thống được thiết kế theo kiến trúc **Software-Defined Radio (SDR) / Thiết bị Chống Phá Sóng & Truyền Tin Âm Thanh Bảo Mật Cao Cấp**, tích hợp các tiêu chuẩn mật mã học tiên tiến nhất hiện nay cùng công nghệ xử lý tín hiệu số (DSP) tốc độ cao trên chip Zynq-7000:
1. **Bảo mật Hậu lượng tử (Post-Quantum Cryptography - PQC):** Tích hợp thuật toán trao đổi khóa **ML-KEM-768** (Chuẩn NIST FIPS 203 / Kyber768) chạy trên vi xử lý ARM Cortex-A9 để chống lại các cuộc tấn công từ máy tính lượng tử trong tương lai.
2. **Mã hóa & Xác thực Luồng Dữ liệu (Hardware Stream Cipher):** Bộ mã hóa phần cứng **AES-CCM-128** xử lý luồng dữ liệu thời gian thực (Zero-Latency), tích hợp cơ chế đổi khóa không ngắt quãng (**Hitless/Seamless Rekeying**) qua Epoch switching.
3. **Nén Tín hiệu Âm thanh (Audio Codec):** Lõi **ADPCM (Adaptive Differential Pulse Code Modulation)** tỷ lệ nén 4:1, giảm thiểu băng thông truyền dẫn mà vẫn đảm bảo độ trung thực âm thanh.
4. **Nội suy & Điều chế Số (Digital Up-Conversion - DUC):** Bộ điều chế BPSK kết hợp bộ lọc định hình phổ **RRC (Root-Raised Cosine) x4** và bộ lọc nội suy **CIC x40** nâng tốc độ lấy mẫu từ **5 MSPS lên 200 MSPS**.
5. **Động cơ Nhảy tần Nhanh (Fast Frequency Hopping & DDS):** Máy sinh mã giả ngẫu nhiên PRF điều khiển khối DDS 28-bit nhảy tần từ **10 MHz đến 90 MHz** với tốc độ lên đến **76,923 hops/s (Chuẩn Link-16)** và **10,000 hops/s (Radar quét)**.
6. **Bộ chuyển đổi Số - Tương tự & Cao tần (DAC & RF Frontend):** Chip **TI DAC3171** (14-bit LVDS @ 200 MSPS) xuất tín hiệu IF, phối hợp với chip tổng hợp tần số analog **MAX2871 / 8V97051** nâng tần số lên sóng mang RF **2.47 GHz**.

---

## 2. SƠ ĐỒ KIẾN TRÚC PHẦN CỨNG TOÀN HỆ THỐNG

```mermaid
flowchart TD
    subgraph PS ["ZYNQ PROCESSING SYSTEM (ARM CORTEX-A9)"]
        A1["DDR Memory / Test Pattern"] --> A2["AXI DMA (MM2S Engine)"]
        A3["ML-KEM-768 PQC Engine"] -->|"Shared Secret 256-bit"| A4["HKDF Function"]
        A4 -->|"k_hop (128-bit)"| A5["AXI-Lite Config 0x40020000"]
        A4 -->|"k_enc (128-bit)"| A5
        A6["Interactive Menu Driver"] -->|"FTW / Dwell Registers"| A7["Sweeper Ctrl 0x43C00000"]
        A8["PS SPI 0 / 1 (EMIO)"] -->|"SPI Transmit"| RF_LO["Analog PLLs (MAX2871 @ 2.47 GHz)"]
    end

    subgraph PL_50MHz ["PROGRAMMABLE LOGIC - MIỀN CLOCK 50 MHz"]
        A2 -->|"AXI Stream"| B1["ADPCM Encoder (16-bit to 4-bit)"]
        B1 --> B2["AES-CCM Stream Wrapper (AES-128 Encryption)"]
        A5 -.->|"Key & Epoch"| B2
        B2 --> B3["BPSK Mapper (Symbol Mapping +/-32767)"]
        B2 -->|"Loopback Tap"| RX1["Loopback RX Decryptor"]
        RX1 --> RX2["ADPCM Decoder"] --> RX3["AXI DMA (S2MM Engine)"]
    end

    subgraph CDC ["CLOCK DOMAIN CROSSING"]
        B3 -->|"FIFO / Auto-CC"| C1["Clock Domain Crossing (50MHz -> 200MHz)"]
    end

    subgraph PL_200MHz ["PROGRAMMABLE LOGIC - MIỀN CLOCK 200 MHz (DUC & HOPPING)"]
        C1 --> D1["FIR Compiler 0 (RRC Filter x4, alpha=0.35)"]
        D1 --> D2["CIC Compiler 0 (Interpolation x40)"]
        D2 -->|"48-bit"| D3["Slice 1 [47:16] (Baseband 32-bit)"]
        
        A7 -.->|"Hopping Params"| E1["PRF Hopper Top / Sweeper"]
        E1 -->|"Phase Increment (FTW 28-bit)"| E2["DDS Compiler 6.0 (Carrier 10-90 MHz)"]
        
        D3 & E2 -->|"32-bit Baseband x 16-bit DDS"| F1["Multiplier (mult_gen_0)"]
        F1 -->|"48-bit Product"| F2["Slice 0 [47:34] (14-bit Signed)"]
        F2 --> F3["SelectIO Wizard (14-bit Parallel to LVDS)"]
    end

    subgraph ANALOG_RF ["ANALOG & RF FRONTEND"]
        F3 -->|"LVDS Data + Clk + Align"| G1["TI DAC3171 (14-bit 200 MSPS DAC)"]
        G1 -->|"Analog IF (10-90 MHz)"| G2["RF Upconverter / Mixer"]
        RF_LO -->|"LO 2470 MHz"| G2
        G2 -->|"RF Output (2.48 - 2.56 GHz)"| G3["SMA Connector / FieldFox Analyzer"]
    end
```

---

## 3. CHI TIẾT CÁC PHÂN HỆ VÀ THÔNG SỐ KỸ THUẬT

### 3.1. Phân hệ Xử lý Tín hiệu & Mật mã (Baseband & Security - 50 MHz)
* **ADPCM Compression:** 
  * Chuẩn nén vi sai thích nghi, đầu vào PCM 16-bit (từ WAV hoặc Sine LUT), đầu ra mã hóa 4-bit.
  * Tần số lấy mẫu âm thanh tương đương $44.1\text{ kHz} \div 48\text{ kHz}$.
* **Mật mã Hậu lượng tử (ML-KEM-768):**
  * Thuật toán: NIST FIPS 203 (Kyber768), khóa công khai (Public Key) 1184 bytes, khóa bí mật (Secret Key) 2400 bytes, Ciphertext 1088 bytes.
  * Thời gian đóng gói/giải mã (Encapsulation/Decapsulation): $< 50\text{ ms}$ trên ARM Cortex-A9 @ 667 MHz.
  * Trích xuất khóa: Hàm băm phân tách 256-bit Shared Secret thành $k_{hop}$ (128-bit) điều khiển chuỗi nhảy tần và $k_{enc}$ (128-bit) cho mã hóa AES.
* **Bộ mã hóa phần cứng AES-CCM-128:**
  * Xử lý luồng AXI4-Stream với thông lượng cực đại 50 Mwords/s (400 Mbps), độ trễ dưới 10 chu kỳ clock.
  * Hỗ trợ **Double Buffering Register**: ARM nạp khóa dự kiến vào Pending Register, sau đó lật bit `Epoch` để FPGA chuyển khóa ngay tại ranh giới khung truyền mà không mất gói tin (**Hitless Rekeying**).

### 3.2. Phân hệ Điều chế Số & Nâng Tần (DUC - 200 MHz)
* **BPSK Mapper:** Ánh xạ bit `0` thành $+32767$, bit `1` thành $-32768$ (định dạng Signed 16-bit).
* **Bộ lọc RRC (Root-Raised Cosine):**
  * Hệ số lưu tại [rrc_filter.coe](file:///d:/XilinxProjects/project_3/rrc_filter.coe), hệ số dốc cuộn $\alpha = 0.35$.
  * Hệ số nội suy: $\times 4$ ($Fs_{out} = 5\text{ MSPS}$).
* **Bộ lọc CIC (Cascaded Integrator-Comb):**
  * Cấu trúc: 5 tầng (Stages = 5), Differential Delay = 1.
  * Hệ số nội suy: $\times 40$ ($5\text{ MSPS} \times 40 = 200\text{ MSPS}$).
  * Xử lý độ rộng bit: Đầu ra tích lũy 48-bit, qua khối `xlslice_1` cắt lấy 32-bit `[47:16]` mang năng lượng tín hiệu cao nhất.
* **Bộ tạo Sóng mang Nhảy tần DDS Compiler 6.0:**
  * Xung nhịp hệ thống: $f_{clk} = 200\text{ MHz}$.
  * Độ rộng bộ tích lũy pha (Phase Accumulator): $N = 28\text{ bits}$ (chứa trong thanh ghi AXI 32-bit, mặt nạ `0x0FFFFFFF`).
  * Công thức tính bước nhảy pha (Frequency Tuning Word - FTW):
    $$\text{FTW} = \left\lfloor \frac{f_{out} \times 2^{28}}{200\text{ MHz}} \right\rfloor$$
  * Độ phân giải tần số: $\Delta f = \frac{200\text{ MHz}}{2^{28}} \approx 0.745\text{ Hz/LSB}$.
  * Dải tần hoạt động: $10\text{ MHz} \le f_{out} \le 90\text{ MHz}$.
* **Bộ trộn số (Digital Multiplier):**
  * Khối `mult_gen_0`: Nhân số thực Signed 32-bit (Baseband) $\times$ 16-bit (DDS Sine Carrier) $\rightarrow$ Sản phẩm 48-bit.
  * Khối `xlslice_0`: Trích xuất 14-bit MSB `[47:34]` cấp cho DAC3171.

### 3.3. Phân hệ Phối ghép Phần cứng DAC3171 & Bộ tổng hợp RF LO
* **Texas Instruments DAC3171:**
  * Độ phân giải: 14-bit, chuẩn giao tiếp vi sai số LVDS (Bus dữ liệu 14 cặp vi sai `DAC_D_P/N[13:0]`, xung nhịp `DAC_CLK_P/N`, đồng bộ `DAC_ALIGN_P/N`).
  * Cấu hình giao tiếp: AXI Quad SPI 3-wire điều khiển thanh ghi nội DAC.
* **Bộ tạo dao động nội Analog (RF LO):**
  * Sử dụng chip PLL vi sai băng siêu rộng **MAX2871** / **8V97051** điều khiển qua giao tiếp cứng SPI của Zynq PS (`XSpiPs0`, `XSpiPs1`).
  * Tần số sóng mang phát: **2470 MHz (2.47 GHz)**.
  * Bộ trộn tương tự nâng tần dải IF 10–90 MHz lên dải tần RF từ **2.48 GHz đến 2.56 GHz**.

---

## 4. BẢNG TẬP LỆNH ĐIỀU KHIỂN & CHẾ ĐỘ THỬ NGHIỆM TRÊN VITIS

Firmware chính [vitis_main_custom_board.c](file:///d:/XilinxProjects/project_3/vitis_main_custom_board.c) cung cấp menu tương tác trực tiếp qua cổng COM UART (Baudrate 115200):

| Phím Bấm | Chế Độ Hoạt Động | Băng Tần Quét / Nhảy | Tốc Độ Nhảy (Hops/sec) | Ứng Dụng Thực Chiến / Kiểm Thử |
| :---: | :--- | :---: | :---: | :--- |
| **`1`** | **SINCGARS Chuẩn** | $10\text{ MHz} - 30\text{ MHz}$ | $100\text{ hops/s}$ | Bộ đàm quân sự chiến thuật VHF nhảy tần chậm. |
| **`2`** | **Fast Hopping** | $30\text{ MHz} - 60\text{ MHz}$ | $1,600\text{ hops/s}$ | Chống phá sóng bảo vệ truyền dữ liệu tốc độ cao. |
| **`3`** | **VHF Quân Sự** | $60\text{ MHz} - 90\text{ MHz}$ | $200\text{ hops/s}$ | Đo đạc dải tần VHF trên cao với bước nhảy 25 kHz. |
| **`4`** | **Radar Quét Toàn Băng** | $10\text{ MHz} - 90\text{ MHz}$ | $10,000\text{ hops/s}$ | Chế độ quét cực nhanh giả lập Radar tác chiến điện tử. |
| **`5`** | **Test Audio Độc Lập** | Cố định ($56\text{ MHz}$) | $0\text{ hops/s}$ | Phát sóng sin chuẩn 32 mẫu kiểm tra độ mịn DAC/Oscilloscope. |
| **`6`** | **Kích hoạt ML-KEM-768** | Đổi khóa tự động | Seamless Rekeying | Đóng gói khóa Kyber768, cấp khóa $k_{hop}, k_{enc}$ và đảo Epoch. |
| **`7`** | **Chiến thuật Link-16** | $10\text{ MHz} - 90\text{ MHz}$ | $76,923\text{ hops/s}$ | Nhảy tần siêu nhanh mô phỏng tiêu chuẩn liên quân NATO Link-16. |
| **`8`** | **Mô phỏng Bluetooth** | $20\text{ MHz} - 80\text{ MHz}$ | $1,600\text{ hops/s}$ | Nhảy tần rải phổ giả lập chuẩn Bluetooth thương mại. |

---

## 5. KẾT QUẢ ĐO KIỂM THỰC NGHIỆM ĐÃ ĐẠT ĐƯỢC

### 5.1. Kiểm chứng Logic Nội suy & Dữ liệu ILA trên Chip
* **Đường ống DMA & Âm thanh:**
  * ILA bắt trọn vẹn luồng `M_AXIS_MM2S` và `S_AXIS_S2MM` tại 50 MHz.
  * Tín hiệu giải mã qua ADPCM khôi phục nguyên vẹn dạng sóng, tỷ số tín hiệu trên nhiễu âm thanh $SNR > 35\text{ dB}$.
* **Khối DDS & Tần số Sóng mang IF:**
  * Đo kiểm trên `hw_ila_1` tại thanh ghi Tuning Word `0x147AE144`: 
    Tần số giải mã $f_{out} = \frac{75,161,924 \times 200\text{ MHz}}{2^{28}} = \mathbf{56.000\text{ MHz}}$ chính xác $100\%$ đến từng chu kỳ.
* **Độ hỗn loạn Entropy của Lõi Mật mã:**
  * File kiểm chứng [danh_gia_entropy.py](file:///d:/XilinxProjects/project_3/Measure/danh_gia_entropy.py) thực thi trên luồng dữ liệu thực tế đạt **7.9999 / 8.0000** (xấp xỉ mức lý tưởng của nhiễu trắng toán học).
* **Tính nhất quán của Máy sinh mã PRF:**
  * File kiểm chứng [compare_hops.py](file:///d:/XilinxProjects/project_3/compare_hops.py) đối chiếu **10,000 slot nhảy tần** trích xuất từ phần cứng FPGA với mô hình Python: **Trùng khớp 10,000/10,000 mẫu (0 sai khác)**.

### 5.2. Đo kiểm Thực Tế Trên Máy Phân Tích Phổ (Keysight FieldFox N9934C 6.5 GHz)
1. **Kiểm tra Nhảy tần SINCGARS (Phím 1):**
   * Xuất hiện rõ lược phổ nhảy tần (Hopping Comb) phân bố đều từ $10\text{ MHz}$ đến $30\text{ MHz}$.
   * Độ chênh công suất đỉnh tín hiệu trên nền nhiễu đạt xấp xỉ **15 dB** (Đỉnh $-78\text{ dBm}$ trên nền $-93\text{ dBm}$).
2. **Kiểm tra Nhảy tần Bluetooth 20–80 MHz (Phím 8):**
   * Các vạch phổ xuất hiện cực kỳ sắc nét tại đúng các tần số lập trình: $28\text{ MHz}$, $48\text{ MHz}$, $70\text{ MHz}$, $80\text{ MHz}$.
   * Mức công suất thu được tại cổng RF đạt **$-48\text{ dBm}$**, tỷ số **$SNR > 44\text{ dB}$** so với đáy nhiễu ($-92\text{ dBm}$).
   * Kiểm chứng rõ nét hiệu ứng ảnh phản xạ vùng Nyquist 2 (đối xứng qua tần số Nyquist $100\text{ MHz}$, ví dụ vạch ảnh tại $200 - 80 = 120\text{ MHz}$).
3. **Kiểm tra Dao động nội LO 2.47 GHz:**
   * Ngay khi bật nguồn bo mạch, chip PLL MAX2871 chốt pha thành công, phát sóng mang sắc nhọn tại đúng **2.470 GHz** với công suất rò ra cổng đo đạt **$-44\text{ dBm}$**.

---

## 6. DANH MỤC TÀI LIỆU & FILE MÃ NGUỒN CỐT LÕI

| Nhóm Tài Nguyên | Tên File / Đường Dẫn | Vai Trò Kỹ Thuật |
| :--- | :--- | :--- |
| **Vivado Project** | [project_3.xpr](file:///d:/XilinxProjects/project_3/project_3.xpr) | Toàn bộ thiết kế Block Design, IP cores và ràng buộc |
| **Chỉ mục đo kiểm** | [TEST_AND_RESULTS_INDEX.md](file:///d:/XilinxProjects/project_3/TEST_AND_RESULTS_INDEX.md) | Bản đồ chỉ mục toàn bộ file dữ liệu và kết quả đo đạc |
| **Firmware C** | [vitis_main_custom_board.c](file:///d:/XilinxProjects/project_3/vitis_main_custom_board.c) | Mã nguồn C điều khiển Vitis, thuật toán Kyber768 và Menu |
| **Cấu hình PLL** | [board_config.h](file:///d:/XilinxProjects/project_3/board_config.h) | Bảng mã Hex 5 thanh ghi cấu hình tần số RF LO 2.47 GHz |
| **Thư viện PQC** | [mlkem_src/](file:///d:/XilinxProjects/project_3/mlkem_src/) | Mã nguồn C chuẩn NIST FIPS 203 (ML-KEM-768) |
| **Phân tích DAC** | [verify_ila_dac.m](file:///d:/XilinxProjects/project_3/verify_ila_dac.m) | Script MATLAB tự động tính Vpp, Crest factor và vẽ FFT |
| **Phân tích Nhảy tần**| [verify_hopping_and_sweep.m](file:///d:/XilinxProjects/project_3/verify_hopping_and_sweep.m) | Script MATLAB vẽ phổ thời gian STFT và bậc thang nhảy tần |
| **Đối soát 10k Hops**| [compare_hops.py](file:///d:/XilinxProjects/project_3/compare_hops.py) | Script Python kiểm tra tính đúng đắn chuỗi giả ngẫu nhiên |
| **Hồ sơ Lab** | [Measure/](file:///d:/XilinxProjects/project_3/Measure/) | Báo cáo công suất, thời gian, tài nguyên và file âm thanh |
| **Bảo vệ Đồ án** | [DATN/](file:///d:/XilinxProjects/project_3/DATN/) | Slide thuyết trình LaTeX Beamer và hình vẽ sơ đồ khối |

---

## 7. ĐÁNH GIÁ TỔNG THỂ & HƯỚNG PHÁT TRIỂN TIẾP THEO

### 7.1. Đánh Giá Hiện Trạng
* **Độ hoàn thiện Phần cứng (PL):** $100\%$ các khối logic (ADPCM, AES-CCM, BPSK, RRC, CIC, DDS, Mixer, SelectIO LVDS) hoạt động ổn định, đóng gói gọn gàng, đáp ứng toàn diện tiêu chuẩn định thời (Zero Timing Violation ở cả 2 miền 50MHz và 200MHz).
* **Độ hoàn thiện Phần mềm (PS):** Giao diện tương tác trực quan, thuật toán ML-KEM-768 vận hành chính xác, trao đổi khóa trơn tru và nạp cấu hình LO qua SPI thành công.
* **Đo kiểm Thực tế:** Đã có đầy đủ số liệu đo lường vật lý trên các thiết bị đo kiểm cao cấp (Keysight FieldFox, Oscilloscope) chứng minh tính năng nhảy tần, tạo sóng và bảo mật.

### 7.2. Các Đề Xuất Nâng Cấp Tùy Chọn (Optional Enhancements)
1. **Tăng cường biên độ DAC:** Hiện tại bộ cắt bit `xlslice_0` đang lấy 14-bit cao nhất `[47:34]`. Nếu muốn công suất phát RF ra tải $50\,\Omega$ đạt cực đại xấp xỉ $0\text{ dBm}$, có thể hạ lát cắt xuống `[40:27]` trong Vivado Block Design (tăng biên độ thêm $+42\text{ dB}$).
2. **Tích hợp đọc file SD Card vào Menu Option 9:** Ghép nối bộ đọc thẻ FatFs từ `vitis_main.c` thành một tùy chọn trong menu `vitis_main_custom_board.c` để truyền file `.wav` thực tế song song với mẫu sóng Sine hiện tại.
