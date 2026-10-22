# TÀI LIỆU BÀN GIAO: STREAMING SCATTER-GATHER & IN-FLIGHT REKEYING

> **Mốc hoàn thành:** Ngày 20/10/2026  
> **Trạng thái phần cứng:** BOARD_STREAMING_PASS (100% Bit-Exact trên Zynq-7020 / ZC702)  
> **Hồ sơ kết quả:** `docs/results/STREAMING_REKEY_BOARD_20261020.json`  
> **Tệp xuất bản:** `0:/AR0023.WAV` (1,248,533 mẫu PCM16 mono, CRC32 `8c2eec53`)

---

## 1. TÓM TẮT THÀNH QUẢ ĐÃ ĐẠT ĐƯỢC

Hệ thống đã chuyển đổi thành công từ chế độ nạp trước toàn bộ file vào RAM (Preload) sang **truyền luồng trực tiếp từ thẻ SD qua DMA Scatter-Gather (SG DMA)** kết hợp **cơ chế đổi khóa giữa chừng (In-Flight Rekeying)**:

1. **Đo độ trễ SD thực tế trên board (Unit 1 PASS)**:
   - Thực thi 10,313 thao tác FatFS xilffs trên ZC702 (81.92 MB dữ liệu, lưu tại `docs/results/SD_LATENCY_20261020.json`).
   - Đọc trung bình: 625 $\mu$s, Ghi trung bình: 1,692 $\mu$s, Max stall: 26.54 ms.
   - Ngân sách 1 block 4096 mẫu tại 48 kHz là 85.33 ms $\rightarrow$ Tỷ lệ an toàn $> 3.2\times$. Chốt kích thước pool $N = 8$ (128 KiB/lane).
2. **Luồng truyền liên tục Multi-Buffer Strict FIFO (Unit 2 PASS)**:
   - Quản lý trạng thái vùng đệm chặt chẽ (`FREE -> READING -> READY -> DMA -> VERIFIED -> WRITING -> FREE`).
   - Hàng đợi vòng tròn strict FIFO (`tx_ready_queue`, `rx_write_queue`) giải quyết triệt để lỗi đảo thứ tự khối (out-of-order blocks).
   - DMA in-flight được giới hạn $\le 4$ descriptors (`SG_DEPTH = 4`), pool $N = 8$ cho phép SD worker đọc/ghi song song mượt mà.
3. **Đổi khóa giữa chừng khi DMA đang hoạt động (Unit 3 PASS)**:
   - Tích hợp máy trạng thái đổi khóa bất đồng bộ `ra_scheduler` (`ra_begin`, `ra_poll`, `ra_finish`).
   - Đổi khóa thành công 3 lần liên tiếp tại các slot mục tiêu 37, 53, 69 trong khi cả kênh TX và RX đều đang bận truyền dữ liệu (`arm_busy=3`, `switch_busy=3`).
   - Toàn bộ 39,040 frame được xác thực, **0 lỗi MAC Tag** (`auth_err = 0`).
   - CRC32 tệp âm thanh đầu ra: **`8c2eec53` khớp tuyệt đối từng byte** với mô hình tham chiếu độc lập trên PC (`model_pcm`).

---

## 2. BẢN ĐỒ MÃ NGUỒN VÀ TRÁCH NHIỆM FILE

| Tập tin | Vai trò chính | Trạng thái LOC |
|---|---|---|
| `sd_latency_probe.h/.c` | Bộ đo độ trễ vi mô FatFS độc lập trên board ZC702 | 196 dòng (PASS) |
| `sg_ownership.h/.c` | Quản lý quyền sở hữu buffer pool $N=8$, hàng đợi FIFO vòng tròn | 155 dòng (PASS) |
| `sg_xilinx.h/.c` | Adapter AxiDMA SG, ngắt GIC (IRQ 61/62), cache flush/invalidate, reap BD | 192 dòng (PASS) |
| `audio_ram_file.h/.c` | Block-based reader/writer, định dạng RIFF/WAV, guard TMP | 239 dòng (PASS) |
| `sd_stream_worker.h/.c` | Điều phối luồng baremetal: đọc SD $\rightarrow$ TX DMA $\rightarrow$ RX DMA $\rightarrow$ ghi SD + Rekey poll | 287 dòng (PASS) |
| `rekey_async.h/.c` | Máy trạng thái lập lịch đổi khóa theo slot thời gian (`ra_scheduler`) | 64 dòng (PASS) |
| `rekey_v3_main.c` | Menu UART: `6` (KEM session), `T` (Stream baseline), `K` (Stream 3 rekeys) | 201 dòng (PASS) |
| `scripts/run_streaming_board.py` | Kịch bản tự động nạp board JTAG/XSCT, điều khiển UART COM3, đối soát CRC | 176 dòng (PASS) |

---

## 3. THÔNG TIN TRIỂN KHAI VÀ NẠP PHẦN CỨNG

- **Bitstream đã xác minh:** `build/security/streaming_sg_probe_deploy/rekey_v3.bit` (SHA-256: `ac82777b79deb3852ef90ebe724f2e45f770c6f1f06703fc54c860e006e7259a`).
- **Nền tảng Vitis / SG BSP bắt buộc:**  
  `build/security/vitis_sg_20261020_fixed/streaming_sg_platform/export/streaming_sg_platform/sw/streaming_sg_platform/standalone_domain`  
  *(CẢNH BÁO: Phải dùng đúng BSP này vì chứa `#define XPAR_AXI_DMA_0_INCLUDE_SG 1`. Không dùng BSP Simple `D:/VitisFinal/final`).*
- **Lệnh biên dịch firmware:**  
  ```bat
  python scripts/build_rekey_v3.py --sg --nominal-lab --stream --bsp build/security/vitis_sg_20261020_fixed/streaming_sg_platform/export/streaming_sg_platform/sw/streaming_sg_platform/standalone_domain
  ```
- **Lệnh chạy kiểm chứng tự động trên ZC702:**  
  ```bat
  python scripts/run_streaming_board.py --rekeys 3
  ```

---

## 4. CÁC BẤT BIẾN MẬT MÃ ĐÃ ĐƯỢC BẢO TOÀN

- **Không tái dùng Nonce:** Nonce tăng tuyến tính theo sequence; epoch độc lập chuyển mượt mà $1 \rightarrow 2 \rightarrow 3 \rightarrow 4$.
- **Tách miền khóa:** $k_{hop}$ (TRANSEC) và $k_{enc}$ (COMSEC) sinh từ HKDF độc lập; nhãn domain tách biệt.
- **RX Gating triệt để:** Phần cứng chỉ giải phóng dữ liệu ra DMA/audio sau khi kiểm tra MAC Tag hợp lệ (`0x40030024 == 0`).
- **Ranh giới đổi khóa chuẩn xác:** Đổi khóa diễn ra chính xác tại biên slot thời gian đã đặt trước, không ngắt quãng dòng DMA.

---

## 5. CÁC HƯỚNG ĐI TIẾP THEO

1. **Hướng 1: Soak Test & Bơm lỗi kiểm chứng Fail-Closed**:
   - Chạy kiểm thử dài hạn qua nhiều file liên tiếp (`AR0024.WAV`, `AR0025.WAV`...) để kiểm tra rò rỉ BD/RAM.
   - Bơm lỗi MAC Tag / ngắt kết nối giữa chừng để xác thực hệ thống hủy file `.TMP` an toàn, không xuất bản file lỗi.
2. **Hướng 2: Git Checkpoint & Repo Hygiene**:
   - Dọn dẹp các thư mục sinh tạm thời, cập nhật `.gitignore`.
   - Tạo commit Git bảo toàn mốc hoàn thành cho toàn bộ mã nguồn streaming và bộ kịch bản kiểm thử.
   - Cập nhật và đóng các GAP kỹ thuật trong `docs/status/STATUS.md` (`GAP-01`, `SG-01`).
3. **Hướng 3: Giao thức mạng 2 nút (Two-Node Protocol: Initiator & Responder)**:
   - Phân định vai trò nút phát (TX) và nút thu (RX), truyền nhận ciphertext KEM qua kênh vô tuyến.
   - Thiết kế định dạng khung truyền Over-The-Air (Preamble, Sync Word, Slot Alignment).
