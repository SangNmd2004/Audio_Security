# Audio Security (SD Card Test Phase)

## Giới thiệu
Đây là giai đoạn thử nghiệm của đồ án hệ thống truyền thông bảo mật, được phát triển trên kit Xilinx ZC702. Ở trạng thái hiện tại, dự án đang tập trung vào việc xử lý luồng âm thanh thông qua thẻ nhớ SD (FatFs) để kiểm tra tính đúng đắn của các thuật toán mã hóa trước khi nâng cấp lên hệ thống phát sóng vô tuyến.

## Tính năng hiện tại
- Đọc và ghi file âm thanh trực tiếp từ thẻ nhớ SD (điều khiển bởi vi xử lý ARM).
- Nén và giải nén âm thanh bằng thuật toán **ADPCM** (Hardware).
- Mã hóa và giải mã bảo mật bằng thuật toán **AES** (Hardware).
- Chuyển tiếp dữ liệu tốc độ cao giữa ARM và FPGA thông qua **DMA (Direct Memory Access)**.

## Cấu trúc dự án
- `vitis_main.c`: Mã nguồn C chạy trên nhân ARM (Zynq PS) đảm nhiệm việc cấu hình hệ thống, quản lý File System (FatFs) trên thẻ nhớ SD và điều khiển luồng DMA.
- `/project_3.srcs`: Chứa các khối IP phần cứng VHDL/Verilog cốt lõi (AES, ADPCM, AXI Interconnect...).
- Thư mục gốc chứa các file kịch bản hỗ trợ kiểm tra dữ liệu đầu vào/đầu ra.

## Hướng phát triển sắp tới
- Thay thế luồng đọc từ thẻ nhớ SD bằng tín hiệu âm thanh trực tiếp từ Microphone qua **XADC**.
- Triển khai **Digital Up-Conversion (DUC)** (DDS + Mixer) để đưa tín hiệu lên dải tần vô tuyến.
- Ghép nối và xuất sóng RF thực tế qua mạch **Texas Instruments DAC3171 EVM**.
