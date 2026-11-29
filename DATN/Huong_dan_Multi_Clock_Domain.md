# Hướng dẫn Thiết kế Kiến trúc Đa miền Xung nhịp (Multi-Clock Domain) trên Vivado

Kiến trúc Đa miền xung nhịp (Clock Domain Crossing - CDC) là chìa khóa để đưa hệ thống nhảy tần của bạn từ mức băng gốc (Baseband) lên mức siêu cao tần (RF) với băng thông rộng (100MHz+). 

Mục tiêu của bài toán: 
- Giữ các khối xử lý nặng (ARM, AES, ADPCM) ở **20 MHz** để đảm bảo không bị lỗi Timing (WNS).
- Đẩy khối RF (DDS, Mixer, DAC) lên **250 MHz** để xuất ra dải sóng IF rộng.
- Chuyển tiếp dữ liệu an toàn giữa 2 miền xung nhịp.

Dưới đây là các bước thao tác (Step-by-Step) trên **Vivado IP Integrator (Block Design)**:

---

### Bước 1: Khởi tạo Xung nhịp kép trực tiếp từ lõi Zynq (PS)
Thay vì xài IP Clocking Wizard gây tốn kém tài nguyên MMCM của FPGA, ta sẽ lấy 2 xung nhịp trực tiếp từ hệ thống PLL nội bộ của khối Zynq (PS).
1. Click đúp vào khối **ZYNQ7 Processing System** trên sơ đồ Block Design.
2. Ở menu bên trái, chọn **Clock Configuration**.
3. Mở rộng phần **PL Fabric Clocks**.
4. Tick chọn **FCLK_CLK0** và nhập tần số **20 MHz** (Đây là `clk_slow` dành cho khối xử lý Baseband chậm).
5. Tick chọn **FCLK_CLK1** và nhập tần số **250 MHz** (Đây là `clk_fast` dành cho khối quét sóng RF siêu tốc).
6. Nhấn **OK**. Lúc này trên khối Zynq sẽ xuất ra thêm một chân mới là `FCLK_CLK1`.

### Bước 2: Phân bổ Miền xung nhịp 20 MHz (Miền Chậm - FCLK_CLK0)
Tất cả các khối liên quan đến luồng dữ liệu thô sẽ chạy ở miền này.
1. Nối chân `FCLK_CLK0` (20MHz) vào chân `M_AXI_GP0_ACLK` của lõi Zynq.
2. Nối `FCLK_CLK0` vào chân `s_axi_lite_aclk` và `m_axis_aclk` của **AXI DMA**.
3. Nối `FCLK_CLK0` vào toàn bộ chân Clock của các khối: **AES-128**, **ADPCM**, và **FIR Compiler**.
4. Nối `FCLK_CLK0` vào **AXI Interconnect** (hoặc AXI SmartConnect) quản lý cấu hình các thanh ghi.

### Bước 3: Đặt Cầu nối Bất đồng bộ (AXI-Stream Clock Converter)
Đây là "trạm gác" an toàn để chuyển dữ liệu từ đường tàu chậm sang đường tàu cao tốc mà không bị rớt gói (Data Loss) hay vi phạm Setup/Hold Time (Metastability).
1. Add IP **AXI4-Stream Data FIFO** (Hoặc AXI4-Stream Clock Converter) vào giữa khối FIR và khối DDS.
2. Click đúp cấu hình:
   - Mục **FIFO Mode**: Chuyển từ *Synchronous* sang **Independent Clocks** (Bất đồng bộ).
3. Đấu nối dây Clock:
   - Nối `s_axis_aclk` (Đầu vào FIFO) với `FCLK_CLK0` (20 MHz).
   - Nối `m_axis_aclk` (Đầu ra FIFO) với `FCLK_CLK1` (250 MHz).
4. Nối dây Data: 
   - Đầu ra `M_AXIS_DATA` của FIR cắm vào `S_AXIS` của FIFO.

### Bước 4: Chèn khối Nội suy (CIC Interpolator)
Nếu bạn để nguyên FIFO nối vào Mixer, Mixer (chạy ở 250MHz) sẽ hút cạn dữ liệu của FIFO cực kỳ nhanh, dẫn đến FIFO liên tục báo cạn (Underflow) và `TVALID` bị nhấp nháy, làm sóng RF bị ngắt quãng.
Cần một khối Nội suy để đẻ ra các điểm lấy mẫu mới, làm mượt sóng.
1. Add IP **CIC Compiler**. Nối nó ngay sau đầu ra `M_AXIS` của FIFO.
2. Click đúp cấu hình:
   - Filter Type: **Interpolator**.
   - Sample Rate Change (Hệ số nội suy R): Bằng tần số nhanh chia tần số chậm. (Ví dụ 250 / 20 = **12.5**, hoặc chọn nội suy 12 lần rồi chỉnh lại clock thành 240MHz cho chẵn).
   - Hardware Oversampling Rate: **1** (Vì nó nhận dữ liệu liên tục ở clock nhanh).
3. Cấp xung nhịp: Nối chân `aclk` của CIC Compiler vào `FCLK_CLK1` (250 MHz).
4. *Bản chất vật lý:* Lúc này, CIC nhận 1 mẫu hợp lệ từ FIFO, và tự động dùng thuật toán nội suy toán học để đẻ ra các mẫu tiếp theo. Đầu ra của CIC sẽ là một luồng dữ liệu 250 Msps trơn tru không bao giờ bị đứt quãng.

### Bước 5: Phân bổ Miền xung nhịp 250 MHz (Miền Nhanh - FCLK_CLK1)
Bây giờ luồng tín hiệu băng gốc đã tương thích với tốc độ bàn thờ của RF.
1. Cấp `FCLK_CLK1` (250 MHz) cho lõi **DDS Compiler** (Khối dao động nội nhảy tần).
2. Cấp `FCLK_CLK1` cho khối **Complex Multiplier** (Bộ trộn Mixer).
3. Đấu nối Data:
   - Đầu ra của **CIC Compiler** cắm vào kênh A của Mixer.
   - Đầu ra của **DDS Sweeper** cắm vào kênh B của Mixer.
4. Cấp `FCLK_CLK1` cho giao diện xuất dữ liệu ra chip DAC3171 bên ngoài.

### Bước 6: Xử lý Cấu hình Điều khiển (AXI-Lite Clock Domain Crossing)
Bạn vẫn cần dùng ARM (20MHz) để nạp tham số quét (Start, Stop, Step) vào lõi DDS Sweeper (nay đã chạy ở 250MHz).
- Đừng lo, chuẩn AXI-Lite sinh ra là để xử lý việc này. Khi bạn thả khối DDS vào Block Design và chạy **Run Connection Automation**, Vivado sẽ tự động chèn một khối **AXI Clock Converter** trên đường AXI-Lite để đồng bộ tín hiệu điều khiển từ 20MHz lên 250MHz an toàn.

---
**Tổng kết:** Khi chạy Synthesize và Implementation, Vivado sẽ tự động nhận diện đây là 2 miền xung nhịp độc lập (Asynchronous Clock Domains). Quá trình Timing Analysis sẽ bỏ qua (False Path) các cảnh báo WNS ảo giữa 2 miền này, đảm bảo mạch của bạn đạt Timing Closure xanh rì 100%!
