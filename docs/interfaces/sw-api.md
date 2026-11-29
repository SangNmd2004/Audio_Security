# Đặc Tả Giao Diện Lập Trình Firmware C (Software API)

> **API V2 LỊCH SỬ.** Điều kiện DMA-idle/commit ở đây không mô tả rekey bất đồng bộ V3. API đang dùng nằm trong `firmware/include/rekey_v3_hw.h`, `rekey_async.h`, `sd_stream_worker.h`; xem [đặc tả V3](../features/rekey-v3.md).

Cập nhật lần cuối: 2026-10-15 | File hiện tại: `vitis_main_custom_board.c`

## 1. Phân hệ Quản lý Khóa & KEM (`kem_session.c`)
- `int setup_mlkem_and_trigger_fpga(void)`
  - **Mục đích:** Thực thi chu trình sinh khóa ML-KEM-768, chiết xuất Shared Secret (32B), dẫn xuất 2 khóa độc lập qua HKDF, nạp vào thanh ghi Pending của PL và kích hoạt đổi Epoch tại ranh giới an toàn.
  - **Tham số:** Không.
  - **Trả về:** `0` nếu thành công, `-1` nếu DMA bận hoặc lỗi KEM/RNG.
  - **Bất biến:** DMA phải ở trạng thái rảnh rỗi (idle). Xóa sạch mảng khóa nhạy cảm (`sk`, `ss`) khỏi bộ nhớ DDR trước khi thoát hàm.

- `int derive_key(const uint8_t ss[32], const char *label, uint8_t out[16])`
  - **Mục đích:** Dẫn xuất khóa 128-bit qua HKDF-Expand với context label riêng (`TRANSEC_HOP_KEY/v2` hoặc `COMSEC_PAYLOAD_KEY/v2`).
  - **Trả về:** `0` thành công, `-1` lỗi tham số.

## 2. Phân hệ Bộ Tạo Tần Số Nhảy (`frequency_hopper.c`)
- `void configure_sweeper(uint32_t start_hz, uint32_t stop_hz, uint32_t dwell_time)`
  - **Mục đích:** Tính toán các giá trị Tuning Word (FTW 28-bit) cho DDS tại xung nhịp 200 MHz và nạp vào IP `FREQ_SWEEPER_BASE_ADDR`.
  - **Công thức FTW:** $\text{FTW} = \lfloor (f_{\text{Hz}} \times 2^{28}) / 200,000,000 \rfloor$.
  - **Tham số:** `start_hz` (Hz), `stop_hz` (Hz), `dwell_time` (chu kỳ clock 200 MHz).

## 3. Phân hệ Entropy & TRNG (`pl_trng.c`)
- `int security_rng_ready(void)`
  - **Mục đích:** Kiểm tra sức khỏe khối TRNG phần cứng và đảm bảo bộ đệm đã sẵn sàng cấp byte ngẫu nhiên.
  - **Trả về:** `0` sẵn sàng, khác `0` chưa sẵn sàng / có cảnh báo lỗi NIST SP800-90B.

- `int randombytes(uint8_t *out, size_t outlen)`
  - **Mục đích:** Cung cấp chuỗi byte ngẫu nhiên chất lượng mật mã cho thuật toán ML-KEM.
  - **Bất biến:** Không dùng thuật toán giả ngẫu nhiên LCG với hạt giống tĩnh trong môi trường đo kiểm cuối.

## 4. Phân hệ DMA & Truyền Nhận Âm Thanh (`dma_audio.c`)
- `int init_dma(void)`: Khởi tạo AXI DMA cả 2 kênh MM2S (TX) và S2MM (RX).
- `int sd_transfer(void *context, uint32_t samples)`: Đẩy chùm mẫu âm thanh PCM qua DMA, đồng bộ cache trước và sau khi kích hoạt.
- `void check_dma_status(void)`: Kiểm tra thanh ghi trạng thái DMA, phát hiện lỗi TLAST sớm hoặc tràn buffer.
