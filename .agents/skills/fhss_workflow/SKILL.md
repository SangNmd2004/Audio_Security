---
name: fhss_workflow
description: Cheatsheet và quy trình chuẩn để build firmware, kiểm thử và nạp board ZC702 cho dự án PQ-keyed FHSS Audio Link.
---

# Cheatsheet Vận hành Dự án FHSS Audio Link

## 1. Lệnh kiểm thử nhanh (<= 30 dòng output)
- Toàn bộ test tự động + LOC check: `python scripts/run_tests.py`
- Kiểm tra số dòng code: `python scripts/check_loc.py`
- Tóm tắt báo cáo tài nguyên Vivado: `python scripts/summarize_util.py <file.rpt>`

## 2. Tiền điều kiện phần cứng & Thông số
- Clock profile: `FCLK_CLK0 = 20 MHz`, `FCLK_CLK1 = 200 MHz`.
- Scatter-Gather DMA: `HasSg = 1`, `HasStsCntrlStrm = 0`, `BTT = 26`, base `0x40000000`, IRQ `61/62`.
- Board ZC702: Bare board loopback, UART `115200 8N1` trên `COM3`, JTAG TCP port `3121`.
- Không khởi tạo SPI DAC/PLL (`ATT_Init()`, `DAC3171_Write` comment out).

## 3. Biên dịch Firmware (Cortex-A9 Standalone)
Thay `BSP_PATH` bằng đường dẫn BSP thực tế:
```bash
python scripts/build_rekey_v3.py --nominal-lab --sg --bsp <BSP_PATH>
```

## 4. Kiểm thử Board ZC702
Chỉ chạy `sg_async` khi `sg_baseline` đã PASS hoàn toàn:
```bash
python scripts/run_rekey_v3_board.py --bundle <MANIFEST_PATH> --mode sg_baseline
python scripts/run_rekey_v3_board.py --bundle <MANIFEST_PATH> --mode sg_async
```
- Fixture chuẩn `Measure/input.wav`: 1,248,533 samples, 305 BDs/channel, 39,040 frames, CRC32 `8c2eec53`.
