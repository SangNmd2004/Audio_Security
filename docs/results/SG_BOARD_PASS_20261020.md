# SG baseline & async rekey board PASS — 2026-10-20

## 1. Thiết bị và cấu hình phần cứng
- Board: Xilinx ZC702 (Zynq-7020), kết nối COM3 (115200 baud, 8N1), JTAG qua hw_server TCP 3121.
- Bitstream sạch: SHA256 `ac82777b79deb3852ef90ebe724f2e45f770c6f1f06703fc54c860e006e7259a`.
- Cấu hình AXI DMA SG: `C_INCLUDE_SG=1`, `C_SG_INCLUDE_STSCNTRL_STRM=0`, `C_SG_LENGTH_WIDTH=26`, base `0x40000000`.
- XAxiDma static config trong ELF: `HasSg=1`, `HasStsCntrlStrm=0`, `BaseAddr=0x40000000`.
- STA Timing: WNS = +0.134 ns, WHS = +0.017 ns, TNS = 0, THS = 0, TPWS = 0 (postroute_physopted).
- Clock profile: `FCLK_CLK0 = 20 MHz`, `FCLK_CLK1 = 200 MHz`.

## 2. Kết quả kiểm thử trên Board ZC702
### Lượt 1: sg_baseline (`build/security/rekey_v3_board_runs/20261020_094540_d91880f6_sg_baseline`)
- Trạng thái: `BOARD_SG_CRC_PASS`.
- ML-KEM: Thiết lập 1 lần danh định (`KEM_US=5579`, `INIT_KDF_US=154`), Epoch 1.
- Khối SG: 305 BDs mỗi kênh, ring depth 4, 305 ngắt TX IRQ, 305 ngắt RX IRQ.
- Xác thực: 39,040 frame hợp lệ (`auth_ok=39040`), 0 lỗi MAC (`auth_errors=0`), sequence cuối 39039.
- Mẫu âm thanh: 1,248,533 samples/48 kHz; CRC đầu vào `91b24bc7`, CRC đầu ra `8c2eec53` khớp mô hình độc lập (`model_crc_match=true`).

### Lượt 2: sg_async (`build/security/rekey_v3_board_runs/20261020_094618_73e886e5_sg_async`)
- Trạng thái: `BOARD_SG_CRC_PASS`.
- Đổi khóa bất đồng bộ trong luồng: 3 lần rekey in-flight thành công (Epoch 2, 3, 4).
- Kiểm tra trạng thái DMA khi rekey: Cả 3 lần ARM và SWITCH đều xảy ra khi `arm_busy=3` và `switch_busy=3` (cả hai kênh MM2S và S2MM đều đang bận xử lý dữ liệu).
  - Epoch 2: Target slot 91, observed slot 91, wait 151,747 us.
  - Epoch 3: Target slot 107, observed slot 107, wait 159,870 us.
  - Epoch 4: Target slot 123, observed slot 123, wait 159,829 us.
- Xác thực: 39,040 frame hợp lệ, 0 lỗi MAC, sequence cuối 39039, Epoch cuối 4.
- CRC đầu ra: `8c2eec53` khớp hoàn toàn mô hình độc lập (`independent_model_crc32: 8c2eec53`).

## 3. Tuyên bố trung thực kỹ thuật
- Đây là kiểm thử finite DDR RAM replay qua ring Scatter-Gather (độ sâu 4 BDs/kênh); chưa phải audio live hay SD streaming liên tục.
- Kết quả đạt được trên loopback số nội bộ FPGA, chưa chứng minh tính năng RF thực tế ngoài không gian.
- TRNG chạy trong điều kiện phòng lab danh định.
