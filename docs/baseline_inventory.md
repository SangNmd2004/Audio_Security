# Baseline Inventory & Ẩn số (Giai đoạn 0)

Dưới đây là xác nhận các ẩn số từ Mục 2.2 dựa trên phân tích mã nguồn repo:

| ID | Ẩn số | Trạng thái / Kết luận |
| :-- | :--- | :--- |
| **U1** | **Chế độ AES hiện tại** | **Đã xác nhận là ECB.** (Xem chi tiết tại `aes_mode_findings.md`). Bắt buộc nâng cấp sang CTR/CCM. |
| **U2** | **Dữ liệu điều chế vào DDS** | Dữ liệu được đưa qua khối `bpsk_mapper.v` (từ file source). Điều này cho thấy hệ thống đang dùng BPSK (Binary Phase Shift Keying) để điều chế tín hiệu trước khi đưa vào DDS/DAC. |
| **U3** | **Lõi AES (Key expansion/Decryption)** | Đã kiểm tra `aes_top_en.v` và thư mục `aes_de`. Có tồn tại IP giải mã độc lập `aes_top_de.v` (dùng cho loopback). Khối mở rộng khóa `key_expansion.v` xuất round key theo index trực tiếp (on-the-fly) tại mỗi chu kỳ clock, không lưu sẵn (pre-compute) toàn bộ. Điều này tốt cho tài nguyên. |
| **U4** | **Cấu trúc khung (Framing)** | Hiện tại luồng DMA ném dữ liệu thô (raw) liên tục. **Chưa có cấu trúc khung (Header/Epoch/Seq) nào được định nghĩa.** Phải xây dựng mới hoàn toàn. |
| **U5** | **Nguồn Entropy** | Chưa tìm thấy khối TRNG vật lý nào trong Block Design (Vivado) hay code C (Vitis). Sẽ cần cấu hình nguồn tạm hoặc Ring-oscillator TRNG theo quyết định của người dùng. |
| **U6** | **Trích chuỗi hop** | Bộ nhảy tần hiện tại là khối `sweep.v`, hoàn toàn quét tuyến tính. Việc trích chuỗi ra ngoài chưa có giao diện AXI rõ ràng cho mục đích debug, có thể cần gắn thêm IP `system_ila` vào bus I/O của `sweep.v`. |

## Cấu trúc thư mục chính (Relevant Files)
- **PL RTL:** `project_3.srcs/sources_1/new/` (Chứa `aes_stream_top_en.v`, `sweep.v`, `bpsk_mapper.v`, v.v.)
- **PS C Code:** `vitis_main_custom_board.c` (Code điều khiển DMA, cấu hình DDS, Menu UART).
