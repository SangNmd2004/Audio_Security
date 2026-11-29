# Sinh chuỗi nhảy tần: PRF, CDC và DDS

## Bổ sung trực tiếp V3 — 25/11/2026
- TX `rtl/aes_ccm_stream_wrapper_v3.v` thêm output32 `hop_epoch_observed`, `hop_slot_observed`; chốt cùng `hop_index/hop_valid`, reset/CLEAR đưa về0; không xuất khóa.
- Sau refresh thủ công,dùng `scripts/check_hop_v3_current.tcl`:chỉ đọc clock/reset,metadata/probe,SG/DDS và kết nối đầu vào/AXI.Script tích hợp cũ còn guard handle hết hiệu lực;không dùng để kiểm tra lại.
- Observer chốt `src_metadata[63:0]` cùng `src_record/src_event` từ `src_epoch/src_slot`; giữ theo record cả khi TX CLEAR sau hop; không phản hồi về đường xử lý.
- `python tests/test_hop_v3_observed.py` kiểm AES độc lập, reset/abort và ghép đúng event ILA.
- Bit046b2e… đã PASS capture thực:fixture công khai so PRF độc lập và phiên KEM thật so metadata/CDC/FTW,mỗi lượt1024 event/64 kênh (`../../reports/hop_capture_20261125_233119/REPORT.md`).
  Rekey3 lần đúng slot,MAC0,baseline phục hồi PASS;capture có phần sau DMA.Timestamp hai miền không có chung gốc,không suy độ trễ tuyệt đối từ variation0.
- Các mô tả wire/mode V2 bên dưới là lịch sử; V3 dùng đặc tả `rekey-v3.md`.

19/11: SG observer đã sửa clock Debug Hub100MHz,setup/hold/pulse+0,048/+0,012/+1,100ns,DRC/bit PASS trên các đường ràng buộc;chưa capture board;reports/timing_diagnosis_20261119/observer_result.json. Các mục V2 dưới giữ lịch sử.

## Phạm vi và file sở hữu
- `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v`: khóa PRF, bộ đếm slot và thời gian hop.
- `project_3.srcs/sources_1/new/prf_hopper_top.v`: CDC và phép tính tuning word.
- `rtl/hop_test_observer.v`: quan sát thụ động hai miền clock.
- `scripts/prepare_hop_ila.tcl`: thêm observer và ILA vào project hiện tại.
- `scripts/verify_hop_ila.py`: đối soát capture với AES và bảng kênh v2.
- `hop_diagnostic_uart.c`: console riêng của ELF chẩn đoán, PS UART1 115200/8N1.

## Giao diện hiện tại
- Miền nguồn: 20 MHz; miền hopper/DDS: 200 MHz.
- Đầu vào PRF 128-bit: `0x80 || session64 || zero23 || epoch1 || slot32`.
- `hop_index = AES-128(k_hop, PRF_input)[5:0]`: 64 kênh.
- `k_hop` độc lập với `k_enc`; MSB PRF khác đầu vào CTR của CCM.
- CDC dùng `xpm_cdc_handshake`, bus 6-bit, `DEST_SYNC_FF=4`, `SRC_SYNC_FF=4`.
- `FTW(f) = floor(f * 2^28 / 200000000)`.
- `step_ftw = floor((FTW(stop) - FTW(start)) / 63)`.
- `center_bw = FTW(start) + hop_index * step_ftw`.
- Kênh cuối không vượt stop; phép chia nguyên gây sai số lượng tử nhỏ.

## Bảng cấu hình IF
| Mode | Dải IF danh định | Dwell tại 200 MHz | Chu kỳ nguồn ổn định hiện tại |
|---|---|---|---|
| 1 | 10–30 MHz | 2,000,000 | 200,001 |
| 2 | 30–60 MHz | 125,000 | 12,501 |
| 3 | 60–90 MHz | 1,000,000 | 100,001 |
| 4 | 10–90 MHz | 20,000 | 2,001 |
| 7 | 10–90 MHz | 2,600 | 261 |
| 8 | 20–80 MHz | 125,000 | 12,501 |

Với các mode này, chu kỳ nguồn là `ceil(dwell/10)+1` do cách cập nhật timer hiện tại.
Mode 7 tương ứng khoảng 76,628.35 hop/s nếu clock nguồn đúng 20 MHz.
Chu kỳ mode1/4/7 đã đối soát trên board; quy đổi Hz vẫn giả định clock đúng 20/200 MHz.

## Bằng chứng kiểm thử
- `build/security/hop_observer_sim/results.json`: mô phỏng mode 7 PASS, 128 sự kiện,
  57/64 kênh xuất hiện, chu kỳ nguồn 261 và đích 2,610; FTW khớp mô hình AES.
- `build/security/hop_diagnostic/setup_results.json`: `PREPARED_BOARD_CAPTURE_PENDING`.
  Checker hop có 12 ca, checker DDS 7 ca, firmware MMIO 6 ca; dùng dữ liệu giả lập.
- Board mode1/4/7: mỗi mode 1024 hop, 64 kênh, PRF/FTW/chu kỳ và sin DDS PASS.
  Hồ sơ: [HOPPING_BOARD_PASS_20261016.md](../results/HOPPING_BOARD_PASS_20261016.md).
- Smoke test trên BD đã import riêng PASS; source prepare hai lần, giữ nguyên endpoint cũ.
- Không dùng `compare_hops.py` cũ để kết luận: công cụ cũ có thể bỏ qua phần đuôi thiếu mẫu.

## Project và ILA đã sẵn sàng build
Project: `build/security/zc702_trng/zc702_trng.xpr` (bản SD PASS người dùng chọn).
Đã áp dụng prepare, lưu, đóng/mở lại và validate thành công; 78 net cũ giữ nguyên endpoint.
Người dùng build bit; agent nạp lại qua XSCT theo ủy quyền 16/10, capture board PASS.
STA bản hiện tại chưa được xác nhận; ảnh -0.267 ns là dữ liệu lịch sử, không suy từ runtime PASS.

| ILA | Clock | Vai trò |
|---|---|---|
| `system_ila_0` | 20 MHz | Giữ nguyên: luồng audio/AXI Stream |
| `system_ila_1` | 200 MHz | Dùng lại: sin DDS ở probe0, FTW thực vào DDS ở probe1 |
| `system_ila_2` | 200 MHz | Giữ nguyên: dữ liệu trước giao diện LVDS |
| `hop_ila_src` | 20 MHz | Mới: hop index, event counter, timestamp |
| `hop_ila_dst` | 200 MHz | Mới: FTW, event counter, timestamp, dấu chấp nhận DDS |

Record ở probe0[127:0], event chọn chính xác probe1[0]; depth 1024, qualifier bật.
LTX hiện có 44 cổng và 32 bản sao event ở probe1; không tìm event chỉ theo độ rộng 1-bit.
Báo cáo API ngắn: `build/security/ila_review/applied.txt`; công việc: TASK-006 và TASK-007.

## Chạy tiếp trên project đã PASS audio
Mở lại XPR trên để GUI nạp cấu hình đã lưu; người dùng tự build bitstream và LTX cùng build.
Probe đã được thêm; các bước nạp/capture theo `docs/HOPPING_KIT_TEST_GUIDE.md`.
Dùng firmware chẩn đoán riêng, arm ILA trước lệnh G.
Đối soát capture bằng `scripts/verify_hop_ila.py`; giữ nguyên bản lưu audio đã PASS.
Khóa công khai của firmware chẩn đoán chỉ kiểm thử PRF, không dùng truyền audio bảo mật.
Kiểm thử DDS số không xác nhận DAC, LO hoặc phổ RF tương tự.

## Test tự động sau khi build
1. Tại thư mục gốc, chạy `python scripts/stage_hop_diagnostic.py` để stage bit/LTX mới
   và tạo launch Vitis riêng `SystemDebugger_hop_diagnostic.launch`.
2. Nạp/chạy launch đó: PL phải mới, firmware là `hop_diagnostic.elf`; chưa bấm chọn mode/G.
3. Đóng PuTTY/Vitis Serial Terminal để nhường COM3, sau đó chạy:

```powershell
python scripts/run_hop_capture.py --mode 1
```

Mặc định COM3 / 115200 baud đã được người dùng xác nhận; có `--port`/`--baud` để đổi.
Script chọn mode, kiểm tra READY/session/FTW, gắn LTX và arm ILA rồi mới gửi G.
Tự thu 1024 hop, ba cửa sổ DDS và đối soát; DDS chỉ cần một cửa sổ hợp lệ.
Mỗi lượt lưu riêng tại `build/security/hop_test_runs/<timestamp_uuid>/`:
`uart.txt`, `src/dst.csv`, `src/dst.ila`, `dds_*.csv`, `vivado_console.txt`, `result.json` kèm SHA-256.
Chỉ `result.json` có status PASS mới xác nhận lượt đó; lỗi/thiếu dữ liệu cho FAIL.
`--dry-run` in kế hoạch, không mở UART/HW; `--dds 0` chỉ kiểm tra PRF/CDC/FTW.
LTX mặc định là `build/security/hop_diagnostic/hop_test.ltx`; có thể truyền `--ltx`.
Mỗi mode/lượt mới phải nạp lại PL và chạy lại ELF; firmware chẩn đoán chỉ chạy một phiên.
Backend `scripts/capture_hop_auto.tcl` chỉ dành cho launcher Python, không nạp FPGA/ELF.
2026-10-16: board mode1/4/7 PASS; chọn event probe1[0], giữ ALWAYS nếu thuộc tính chỉ đọc.
Checker nhận alias probe0_1/probe1_1; 24 ca DDS PASS, ngưỡng waveform giữ nguyên.

## Lịch sử timing sau thêm ILA (TASK-011)
Giữ clock20/200MHz; `scripts/configure_hop_timing.tcl` chuẩn bị tối ưu,không chạy implementation.
Build jobs=1;kiểm setup/hold/coverage. Các số routing4.015/5.153ns,fanout529 là lịch sử V2.

## Khoảng cách lịch sử V2
V2 dùng epoch1-bit và commit tại idle;V3 đã có epoch32/rekey theo slot, xem `rekey-v3.md`.

## UART chẩn đoán (2026-10-16)
- Lỗi cũ: ELF dùng DCC vì BSP export chọn 0xF8800000; rebuild không đổi console.
- Đã tách `inbyte/outbyte` trong `hop_diagnostic_uart.c`, khởi tạo UART1 tại
  0xE0001000, 115200/8N1, không flow control; không đổi pinmux/PS clock/audio ELF.
- Không phụ thuộc stdin/stdout BSP; vẫn cần PS init đúng XSA có UART1.
- Build: `python scripts/build_hop_diagnostic.py`; kiểm tra ELF không có DCC byte I/O.
- `python tests/test_hop_diagnostic_uart.py`: 6 ca host mock PASS; UART board COM3 đã xác nhận.
- Stage không tự build ELF; launch hop/Resume, chờ banner, đóng PuTTY rồi chạy `run_hop_capture.py`.
