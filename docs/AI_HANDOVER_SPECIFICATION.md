# TÀI LIỆU BÀN GIAO KỸ THUẬT CHO AI AGENT KẾ NHIỆM (AI HANDOVER SPECIFICATION)

> **Cập nhật security v2 — 14/10/2026:** nội dung bên dưới mô tả bản nền trước
> sửa lỗi. Trạng thái mới và thanh ghi mới nằm trong
> [SECURITY_V2_BUILD_GUIDE.md](SECURITY_V2_BUILD_GUIDE.md).
> Đã thay LCG bằng HMAC-DRBG có provider entropy, dùng HKDF và hai khóa riêng,
> CCM cố định 16-byte với AAD header, RX gating/chống replay, mapper tuần tự hóa
> 32 bit và phát zero idle, FTW 28-bit và 64 kênh phủ dải IF.
> **Clock thực tế của BD là FCLK0=20 MHz, FCLK1=200 MHz**, khác giả định 50 MHz
> trong bản nền. Provider entropy Zynq hiện fail-closed cho đến khi có nguồn đã
> đánh giá. Không dùng kết quả đo cũ như chứng cứ cho bitstream v2.

## HỆ THỐNG TRUYỀN THÔNG NHẢY TẦN BẢO MẬT HẬU LƯỢNG TỬ (POST-QUANTUM SECURE FREQUENCY HOPPING SDR)
*Target Platform: Xilinx Zynq-7000 SoC (XC7Z020-CLG484-1) + TI DAC3171 + MAX2871/8V97051 RF LO*  
*Project Workspace: `D:\XilinxProjects\project_3`*  
*Vitis Workspace: `D:\VitisFinal` (Application: `final1`, Platform: `final`)*  
*Thời điểm bàn giao: Tháng 10/2026*

---

## 1. DÀNH CHO AI KẾ NHIỆM: HÃY ĐỌC PHẦN NÀY ĐẦU TIÊN (AGENT PRIMER)

Chào bạn, đây là dự án **Thiết bị Nhảy tần Chống phá sóng & Truyền tin Âm thanh Bảo mật** tích hợp mật mã hậu lượng tử (PQC ML-KEM-768), mã hóa luồng phần cứng AES-CCM-128, bộ nén âm thanh ADPCM, điều chế số DUC (BPSK, RRC x4, CIC x40, DDS 28-bit 200 MSPS), chip DAC3171 14-bit LVDS và bộ trộn RF phát sóng mang 2.47 GHz.

### Các nguyên tắc sinh tử khi làm việc với dự án này:
1. **Tuyệt đối không sửa đổi thanh ghi DAC3171:** Lệnh `DAC3171_Write(&SpiInstance, 0x46FC, 0x00)` BẮT BUỘC phải giữ nguyên comment-out, vì các chân Sync/Align trên bo phần cứng tùy biến này bị nối đất cứng (hardwired to GND). Bật lên sẽ làm mất đồng bộ LVDS.
2. **Không gọi khởi tạo bộ suy hao (`ATT_Init`):** Phần cứng hiện không lắp chip suy hao kỹ thuật số, gọi sẽ gây treo SPI.
3. **Mã nguồn Vitis liên kết từ xa:** Project Vitis `final1` (tại `D:\VitisFinal\final1`) liên kết trực tiếp tới file `D:\XilinxProjects\project_3\vitis_main_custom_board.c`. Khi biên dịch Vitis, gcc tìm kiếm include từ thư mục của file C, do đó hai file [board_config.h](file:///d:/XilinxProjects/project_3/board_config.h) và [api.h](file:///d:/XilinxProjects/project_3/api.h) PHẢI LUÔN NẰM Ở THƯ MỤC GỐC `project_3`.
4. **Không nhầm lẫn giữa IF và RF:**
   - Dải tần **10 MHz – 90 MHz** là tần số trung tần số (IF) sinh ra từ DDS Compiler và xuất ra cổng tương tự của DAC3171.
   - Sóng mang **2.47 GHz (2470 MHz)** là tần số dao động nội (LO) do chip analog MAX2871 phát ra (cấu hình qua SPI1 của Zynq PS).
   - Tín hiệu RF ngõ ra sau mixer là biến điệu hai biên (DSB): $f_{RF} = 2470\text{ MHz} \pm f_{IF}$ (tức $2.38 \div 2.46\text{ GHz}$ và $2.48 \div 2.56\text{ GHz}$).
5. **Máy đo Keysight FieldFox N9934C:** Để bắt được tín hiệu nhảy tần, trên máy đo PHẢI BẬT `Trace -> Max Hold`. Ở chế độ `Clear/Write`, máy quét rời rạc sẽ bỏ lỡ phần lớn các hop.
6. **Môi trường Windows / PowerShell:** Các script Python in ký tự tiếng Việt ra console cần có:
   ```python
   import sys
   if sys.platform == "win32":
       sys.stdout.reconfigure(encoding="utf-8")
   ```

---

## 2. BẢN ĐỒ KHÔNG GIAN LÀM VIỆC (WORKSPACE ARCHITECTURE)

```
d:\XilinxProjects\project_3\
├── project_3.xpr               # Vivado Project File (Vivado 2020.2)
├── dac3171_constraints.xdc    # Master Pinout Constraints (LVDS, SPI, Clocks)
├── rrc_filter.coe              # RRC Filter Coefficients (alpha = 0.35, interp x4)
│
├── [FIRMWARE & DRIVERS]
│   ├── vitis_main_custom_board.c # File C chính điều khiển toàn bộ hệ thống (Menu 1-8)
│   ├── vitis_main.c            # File C cũ hỗ trợ đọc WAV từ thẻ nhớ SD qua FatFs
│   ├── board_config.h          # 5 thanh ghi cấu hình PLL1 (MAX2871) @ 2470 MHz
│   ├── api.h                   # Header API ML-KEM-768
│   └── mlkem_src/              # Trọn bộ mã nguồn C NIST ML-KEM-768 (từ PQClean)
│
├── [HARDWARE PLATFORMS]
│   ├── design_1_wrapper.xsa    # Hardware XSA mới nhất (đầy đủ ILA 200MHz và DAC LVDS)
│   └── final.xsa               # Hardware Platform đang link với Vitis D:\VitisFinal
│
├── [KỊCH BẢN KIỂM THỬ ĐÃ SẴN SÀNG]
│   ├── compare_hops.py         # Python: Kiểm tra 10,000 hops FPGA vs PC (Đã PASS 100%)
│   ├── verify_ila_dac.m        # MATLAB: Đo Vpp, RMS, Crest factor, phổ FFT DAC 14-bit
│   ├── verify_hopping_and_sweep.m # MATLAB: Vẽ Spectrogram STFT & bậc thang nhảy tần
│   ├── recover_audio.m         # MATLAB: Giải điều chế & khôi phục âm thanh
│   ├── gen_ref_hops.py         # Python: Sinh 10,000 hops tham chiếu lý thuyết
│   └── generate_rrc.py         # Python: Sinh mảng hệ số RRC
│
├── [DỮ LIỆU ĐO KIỂM & KHO NGHIỆM THU]
│   ├── iladata.csv, ila_data.csv # File CSV xuất từ hw_ila_3 và hw_ila_1
│   ├── fpga_hops.txt, ref_hops.txt # File log 10,000 bước nhảy
│   ├── Measure/                # Kho báo cáo Word, Excel, SNR.txt, power/timing/util report
│   ├── images/, images_DAC/    # Ảnh chụp thực tế FieldFox & Oscilloscope
│   └── DATN/                   # Slide bảo vệ LaTeX Beamer & tài liệu thuyết minh
│
└── archive/                    # Nơi cất giữ file cũ (5 xsa cũ, file duplicate)
```

---

## 3. CHI TIẾT KỸ THUẬT PHẦN CỨNG (HARDWARE LOGIC & REGISTERS)

### 3.1. Bảng Phân Bổ Địa Chỉ AXI-Lite (Memory Map)
| Module IP Core | Địa Chỉ Base Address | Chức Năng |
| :--- | :---: | :--- |
| **`axi_dma_0`** | `0x40000000` | DMA truyền dữ liệu âm thanh MM2S và nhận về S2MM |
| **`ADPCMEnco_ip_0`** | `0x40010000` | Nén âm thanh 16-bit PCM thành 4-bit ADPCM |
| **`aes_ccm_stream_wrapp_0`** | `0x40020000` | Lõi mã hóa luồng AES-128 + Sinh Hop TRANSEC |
| **`loopback_rx_wrapper_0`** | `0x40030000` | Lõi giải mã bản tin nhận loopback AES-128 |
| **`ADPCMDeco_ip_0`** | `0x40040000` | Giải nén 4-bit ADPCM thành 16-bit PCM (Offset `0x08`: sample count) |
| **`prf_hopper_top_0`** | `0x43C00000` | Động cơ điều khiển bước nhảy tần số DDS |

### 3.2. Thanh Ghi Điều Khiển AES & Hitless Rekeying (`0x40020000`)
Cấu trúc thanh ghi trong `aes_ccm_stream_wrapper.v`:
* Offset `0x00 - 0x0C` (4 thanh ghi 32-bit): Khóa Active đang chạy `slv_active[0..3]`.
* Offset `0x10 - 0x1C` (4 thanh ghi 32-bit): Khóa chờ **Pending Key** `slv_pending[0..3]`.
* Offset `0x20`: Thanh ghi điều khiển `slv_ctrl`.
  * `bit[0]`: **Epoch Select**. Khi phần mềm ARM đảo bit này (`0 -> 1` hoặc `1 -> 0`), FPGA sẽ đợi đến hết khung hiện tại, tự động nạp `slv_active <= slv_pending` và chuyển khóa mượt (**Hitless Rekeying**).

### 3.3. Đường Đi Tín Hiệu Số Phía Phát (TX DSP Pipeline)
$$\text{DDR} \xrightarrow[\text{MM2S}]{\text{DMA}} \text{ADPCMEnco} \xrightarrow{\text{4-bit}} \text{AES-CCM} \xrightarrow{\text{32-bit}} \text{BPSK} \xrightarrow[\pm 32767]{\text{16-bit}} \text{FIFO CDC} \xrightarrow{\text{50M}\to\text{200M}} \text{RRC x4} \xrightarrow{\text{5 MSPS}} \text{CIC x40} \xrightarrow{\text{200 MSPS}} \text{Mixer} \xrightarrow{\text{14-bit}} \text{DAC3171}$$

1. **BPSK Mapper:** Ánh xạ bit dữ liệu thành $+32767$ (bit 1) và $-32767$ (bit 0).
2. **FIR Compiler (RRC):** Bộ lọc Root-Raised Cosine nội suy $\times 4$, hệ số $\alpha = 0.35$.
3. **CIC Compiler:** Bộ lọc tích lũy-lược nội suy $\times 40$ (tổng hệ số nội suy là $\times 160$), đưa tần số lấy mẫu lên **200 MSPS**.
4. **Bộ cắt lát `xlslice_1`:** Trích 32-bit `[47:16]` từ đầu ra 48-bit của CIC để đưa vào bộ nhân.
5. **Bộ tạo sóng DDS Compiler 6.0:** 
   - Xung nhịp: $200\text{ MHz}$.
   - Tích lũy pha: **28-bit** (nằm trong thanh ghi AXI 32-bit, mặt nạ `& 0x0FFFFFFF`).
   - Công thức FTW: $\text{FTW} = \lfloor \frac{f \times 2^{28}}{200\text{ MHz}} \rfloor$. Ví dụ: $56.000\text{ MHz} \rightarrow \text{0x047AE144}$.
6. **Bộ nhân số Mixer (`mult_gen_0`):** Nhân 32-bit Baseband $\times$ 16-bit DDS Sine $\rightarrow$ Sản phẩm 48-bit.
7. **Bộ cắt lát `xlslice_0`:** Trích 14-bit MSB `[47:34]` cấp cho DAC3171 qua bus vi sai LVDS.

### 3.4. Cơ Chế Nhảy Tần PRF TRANSEC Thực Tế
* Cổng `hop_index[5:0]` của `aes_ccm_stream_wrapper.v` được nối trực tiếp vào `prf_hopper_top.v`.
* Thuật toán sinh hop:
  $$\text{Hop\_Word} = \text{AES}_{k\_hop}(\text{Pad}_{95} \,\|\, \text{Epoch}_1 \,\|\, \text{SlotIndex}_{32})$$
  $$\text{hop\_index} = \text{Hop\_Word}[5:0] \in [0, 63]$$
* Công thức tần số DDS tại `prf_hopper_top.v`:
  $$\text{center\_bw} = \text{start\_bw} + (\text{hop\_index} \times \text{step\_fc})$$

---

## 4. SỰ THẬT KỸ THUẬT & CÁC ĐIỂM HẠN CHẾ CẦN BIẾT RÕ (TRANSPARENCY AUDIT)

Để không bị bỡ ngỡ hoặc nói sai khi người dùng hỏi hoặc khi chuẩn bị báo cáo bảo vệ, bạn cần nắm rõ hiện trạng kỹ thuật thực tế sau (đã được ghi nhận chi tiết tại [PQClean/question.txt](file:///d:/XilinxProjects/project_3/PQClean/question.txt)):

| **Phân tách miền (Domain Separation)** | "Bảo mật AES-128" | `ctr_nonce` và `aes_plaintext_in` trùng nhau 100% khi `epoch=0` và `slot = 2*seq`. Dùng chung khóa `k_hop` $\rightarrow$ Lộ 6-bit Keystream từ tần số hop. | **LỖI THIẾT KẾ MẬT MÃ (P0):** Bắt buộc phải có nhãn tách miền và dùng 2 khóa riêng (`k_hop`, `k_enc`). |
| **Nguồn ngẫu nhiên PQC** | "Bảo mật hậu lượng tử" | File `randombytes.c` dùng thuật toán LCG đơn giản với seed cố định `0xDEADBEEF`. | **Hạn chế:** Cần thay bằng TRNG phần cứng hoặc PRNG chuẩn NIST SP 800-90A. |
| **Dẫn xuất khóa (KDF)** | "HKDF-SHA256" | Hàm `simple_kdf()` thực chất chỉ dùng `memcpy` cắt đôi 32-byte Shared Secret. `k_enc` bị vứt bỏ, phần cứng chỉ nạp `k_hop`. | **Hạn chế:** Cần đổi sang HKDF-Expand chuẩn RFC 5869 và nạp cả 2 khóa. |
| **Khoảng phủ tần số thực tế** | "Quét 10-30 MHz, 60-90 MHz" | Với 64 kênh hop (`hop_index[5:0]`), Mode 1 (bước 10 kHz) chỉ phủ **630 kHz** ($10.0 \to 10.63\text{ MHz}$); Mode 3 (bước 25 kHz) chỉ phủ **1.575 MHz**. Chỉ Mode 4/7/8 (bước 1 MHz) mới phủ $63\text{ MHz}$. | **Thực tế:** Cần tăng `step_fc` cho Mode 1 và Mode 3 để phủ đủ băng tần. |
| **Trao đổi khóa** | "Key Exchange" | Cả `KeyGen`, `Encaps`, `Decaps` đang chạy loopback trên **cùng một chip ARM**. | **Thực tế:** Là bài test nút đơn (Single-node). Chưa có 2 kit hoặc kết nối PC thu riêng. |
| **Xác thực MAC phía thu** | "AES-CCM Authenticated" | Khối `loopback_rx_wrapper.v` tại dòng 186 (`ST_DROP_MAC`) đang **bỏ qua việc kiểm tra Tag**. | **Hạn chế:** Plaintext bị giải mã ra trước. Chưa có FIFO chặn (Gating) khi Tag sai. |
| **Biên độ phát RF** | "Phát sóng công suất cao" | Lát cắt `xlslice_0` lấy `[47:34]`, biên độ số chỉ đạt vài LSB, công suất IF đạt $\approx -48\text{ dBm}$. | **Thực tế:** Sóng phát ra tải $50\,\Omega$ còn yếu; vạch rò LO 2.47 GHz ($-44\text{ dBm}$) lấn át tín hiệu. |
| **Phổ tần RF** | "Băng tần 2.48 - 2.56 GHz" | Mixer chưa có bộ lọc dải thông BPF sau nó, phát ra hai biên DSB ($2470 \pm f_{IF}$). | **Thực tế:** Phổ phát cả dải $2.38-2.46\text{ GHz}$ và $2.48-2.56\text{ GHz}$, mức triệt LO $\approx 0\text{ dBc}$. |
| **Đồng bộ khung** | "Truyền âm thanh thời gian thực" | Chưa có Preamble đồng bộ (Barker code), chưa có CRC-32; DMA đẩy dạng gói (burst). BPSK mapper latch mức DC khi FIFO rỗng (phát sóng mang trần CW). | **Thực tế:** Dữ liệu âm thanh phát nhanh hơn thời gian thực do tốc độ ký hiệu $1.25\text{ Msym/s}$. |

---

## 5. KẾ HOẠCH HÀNH ĐỘNG CỤ THỂ CHO BẠN (ACTIONABLE TASK CHECKLIST)

Khi tiếp quản hệ thống, dưới đây là danh sách công việc ưu tiên từ cao xuống thấp:

### Giai đoạn 1: Chuẩn Hóa Phân Hệ Mật Mã & Kiểm Chứng (Security Hardening)
- [ ] **Đo thời gian PQC chính xác:** Mở `vitis_main_custom_board.c`, include `#include "xtime_l.h"`. Dùng `XTime_GetTime()` đo số chu kỳ clock của 3 hàm `KeyGen`, `Encaps`, `Decaps` qua 1,000 lần chạy; in ra kết quả $\mu \pm \sigma$ tính bằng microsecond trên UART.
- [ ] **Bật cờ tối ưu GCC:** Trong Vitis project settings hoặc `subdir.mk`, chuyển cờ tối ưu hóa từ `-O0` sang `-O2` để tăng tốc độ xử lý PQC lên gấp 3-5 lần.
- [ ] **Nâng cấp `randombytes.c`:** Thay hàm LCG bằng thuật toán PRNG bảo mật mật mã (ví dụ tích hợp ChaCha20 / AES-CTR DRBG với hạt giống lấy từ nhiễu jitter của bộ đếm clock Zynq).
- [ ] **Chuẩn hóa KDF:** Viết lại `simple_kdf()` dùng lõi SHA-256 có sẵn (`sha2.c`) thành chuẩn HKDF-Expand với context string `info="TRANSEC_HOP_KEY"` và `info="COMSEC_PAYLOAD_KEY"`.

### Giai đoạn 2: Hoàn Thiện Logic Khóa Đầu Ra (Gating) Phía Thu
- [ ] **Sửa `loopback_rx_wrapper.v`:**
  * Hiện tại trạng thái `ST_DROP_MAC` bỏ qua kiểm tra Tag. Hãy bổ sung logic tính MAC của khối nhận và so sánh với 4 word MAC nhận được.
  * Thêm bộ đệm FIFO giữ 32 mẫu âm thanh giải mã; chỉ khi cờ `mac_match == 1` mới kích hoạt `m_axis_tvalid` xuất dữ liệu sang ADPCM Decoder. Nếu sai MAC, xóa buffer và tăng biến đếm lỗi `auth_error_cnt`.

### Giai đoạn 3: Nâng Cấp Công Suất Tín Hiệu RF (Tùy Chọn)
- [ ] **Tăng biên độ DAC:**
  * Nếu người dùng yêu cầu tăng công suất phát RF lên mức $\approx 0\text{ dBm}$ để đo phổ nét hơn: Mở Vivado Block Design `design_1.bd`, sửa khối `xlslice_0` từ `Din[47:34]` sang `Din[41:28]` hoặc `Din[40:27]` (+42 dB gain số).
  * Chạy Generate Bitstream $\rightarrow$ Export Hardware (`design_1_wrapper.xsa`) $\rightarrow$ Cập nhật vào Vitis.

### Giai đoạn 4: Tách Biệt Nút Thu / Phát Độc Lập (Dual-Node Setup)
- [ ] **Kịch bản Demo với PC (GCS):**
  * Viết một script Python trên PC (`pc_receiver.py`) kết nối với bo qua cổng UART thứ 2 hoặc cổng Ethernet TCP/IP.
  * Node phát (Zynq) gửi Public Key `pk` lên PC. Script PC chạy `Encaps(pk)` $\rightarrow$ trả Ciphertext `ct` về cho Zynq $\rightarrow$ Zynq giải mã Decaps ra cùng Shared Secret. Đây sẽ là minh chứng đắt giá nhất cho buổi bảo vệ đồ án!

---

## 6. HƯỚNG DẪN THAO TÁC BUILD & CHẠY HỆ THỐNG NHANH

### Cách nạp phần cứng và chạy Vitis:
1. **Bật nguồn kit ZC702**, cắm cáp JTAG USB và cáp micro-USB UART (Baud 115200).
2. **Vivado Hardware Manager:**
   - Auto Connect $\rightarrow$ Program Device với file bitstream mới nhất trong `project_3.runs/impl_1/design_1_wrapper.bit` (kèm file debug `.ltx`).
3. **Vitis IDE:**
   - Mở workspace `D:\VitisFinal`.
   - Chọn project `final1` $\rightarrow$ Chuột phải chọn **Run As -> Launch Hardware (Single Application Debug)**.
4. **Thao tác Terminal UART:**
   - Bấm phím `6` để kích hoạt ML-KEM-768 và nạp khóa mới xuống FPGA.
   - Bấm phím `8` để chạy nhảy tần Bluetooth (20–80 MHz) hoặc phím `1` để chạy SINCGARS (10–30 MHz).
   - Trên máy đo FieldFox: Bật `Trace -> Max Hold` để quan sát toàn bộ các vạch nhảy tần.

Tài liệu này cung cấp đầy đủ bức tranh kỹ thuật và sự thật phần cứng. Chúc bạn hoàn thành xuất sắc các bước phát triển tiếp theo!
