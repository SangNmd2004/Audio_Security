# Phân Hệ DMA & Vòng Lặp Âm Thanh (AXI DMA & Audio Loopback)
Cập nhật lần cuối: 2026-10-15 | Trạng thái: Đã kiểm chứng phần cứng PASS (Mốc SD PASS Baseline)

## Mục đích
Quản lý luồng truyền nhận dữ liệu âm thanh số giữa bộ nhớ DDR của ARM PS và logic khả trình FPGA PL thông qua lõi IP AXI DMA. Hỗ trợ kiểm thử vòng lặp âm thanh (Loopback Verification) với codec nén ADPCM và bộ lọc làm mịn tín hiệu.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `audio_sd_loopback.c` | 215 | Đọc file âm thanh từ thẻ nhớ SD và kích hoạt truyền nhận DMA |
| `vitis_main_custom_board.c` | 573 | Khởi tạo DMA (`init_dma`), kiểm tra trạng thái và bộ đệm |
| `project_3.srcs/sources_1/imports/.../ADPCMDeco_ip.vhd` | 260 | Lõi giải mã ADPCM 4-bit sang PCM 16-bit |
| `docs/SD_AUDIO_PASS_BASELINE.md` | 65 | Báo cáo mốc kiểm chứng phần cứng thành công |

## Giao diện & Bản Đồ Vùng Nhớ DMA
- **Miền xung nhịp:** 50 MHz (`FCLK_CLK0`).
- **Địa chỉ bộ đệm phát (TX DMA):** `0x02000000` (`TxDmaBuffer`).
- **Địa chỉ bộ đệm thu (RX DMA):** `0x02800000` (`RxDmaBuffer`).
- **Kích thước khối truyền:** Bội số của 32 mẫu âm thanh (mỗi mẫu 4 bytes = 128 bytes/khối).

## Chuỗi Xử Lý Vòng Lặp Âm Thanh
```text
[Thẻ nhớ SD / Sóng Sine] -> [DDR RAM: TxDmaBuffer]
  -> [AXI DMA MM2S @ 50 MHz] -> [adpcm_encoder_0 (Nén 16b -> 4b)]
  -> [aes_ccm_stream_wrapp_0 (Mã hóa CTR)]
  -> [loopback_rx_wrapper_0 (Giải mã CTR)]
  -> [ADPCMDeco_ip_0 (Giải nén 4b -> 16b)]
  -> [fir_compiler_1 (Lọc thông thấp làm mịn)]
  -> [AXI DMA S2MM @ 50 MHz] -> [DDR RAM: RxDmaBuffer]
```

## Bất biến hệ thống
1. **Quản lý Cache:** Bắt buộc phải gọi `Xil_DCacheFlushRange()` trước khi kích hoạt DMA MM2S, và gọi `Xil_DCacheInvalidateRange()` ngay sau khi DMA S2MM báo nhận xong để đảm bảo tính nhất quán dữ liệu trong bộ nhớ DDR.
2. **Không reset Codec:** Tuyệt đối không reset khối ADPCM Decoder hoặc FIR giữa các lần đổi khóa rekey; các bộ lọc này chứa trạng thái thích nghi và lịch sử mẫu âm thanh liên tục.
3. **Tính chất nén mất mát:** ADPCM là thuật toán nén mất mát (lossy); dữ liệu nhận lại trên `RxDmaBuffer` không thể so khớp từng byte (`memcmp == 0`) với dữ liệu gốc `TxDmaBuffer`, nhưng phải phục hồi dạng sóng âm thanh rõ ràng.

## Cách kiểm thử
- Kiểm thử tự động trên kit: Chạy menu phím `2` (Sine Loopback) hoặc phím `s` (SD Loopback).
- Kiểm tra tính toàn vẹn: Chạy `python scripts/verify_sd_loopback.py` (Kỳ vọng: PASS, không có lỗi DMA, số byte nhận khớp `rx_expected_bytes`).

## Lỗi đã biết & Việc dang dở
- Nếu gói dữ liệu bị kết thúc sớm do TLAST không khớp, DMA sẽ báo short packet; cần cấu hình đúng `ADPCM_DE_BASE_ADDR + 0x08`.

## Ngoài phạm vi
- Chưa tích hợp chip giải mã âm thanh I2S ngoài (như ADAU1761 trên kit ZC702) để xuất âm thanh ra tai nghe.
