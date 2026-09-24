# Audio Security (SDR Transmitter)

## Giới thiệu
Đây là dự án thiết kế một hệ thống truyền thông vô tuyến bảo mật (Secure Software-Defined Radio Transmitter) được phát triển trên kit Xilinx ZC702.

## Tính năng chính
- Nén và giải nén âm thanh bằng thuật toán **ADPCM**.
- Bảo mật thông tin bằng mã hóa **AES** tốc độ cao trên FPGA.
- Dịch tần số kỹ thuật số (**Digital Up-Conversion - DUC**) sử dụng DDS và Mixer.
- Giao diện vô tuyến linh hoạt (Software-Defined) thông qua vi xử lý ARM.
- Tương thích và điều khiển mạch cao tần **Texas Instruments DAC3171 EVM**.

## Cấu trúc dự án
- `vitis_main.c`: Mã nguồn C chạy trên nhân ARM (Zynq PS) để cấu hình và điều khiển hệ thống.
- `ctr.v`: Khối giao tiếp AXI4-Lite điều khiển cấu hình dải tần từ ARM xuống phần cứng.
- `/project_3.srcs`: Các khối VHDL/Verilog cốt lõi (AES, ADPCM, v.v.).

## Yêu cầu phần cứng
- Xilinx Zynq-7000 ZC702 Evaluation Board.
- TI DAC31x1 Evaluation Module.
- Xilinx AMS-101 Evaluation Card.
