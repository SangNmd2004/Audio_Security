# TASK-015: SD multi-buffer streaming48kHz

Ngày2026-10-20. User yêu cầu kế hoạch và chuẩn bị; chưa yêu cầu triển khai backend/BSP/bit mới.
Feature: docs/features/sd-multibuffer.md. Giữ nguyên SG deploy_v2 và checkpoint đã PASS.

## Đầu vào và quyết định cần chốt
- PCM16 mono48kHz; finite file trên SD, mục tiêu bỏ giới hạn preload toàn bộ file vào DDR.
- Chưa có latency histogram xilffs, pacing48kHz hoặc bằng chứng backpressure xuyên codec/FIR.
- Cần chọn SD nonblocking standalone hoặc RTOS worker trước sửa logic; không tự đoán phần cứng.
- Không dùng lại payload RX khi SD đang giữ, không publish khi lỗi hoặc DMA chưa quiesce sạch.

## Các đơn vị triển khai đề xuất
| Đơn vị | Source đọc tối đa | Sửa tối đa |
|---|---|---|
| SD latency probe | audio_ram_file.c, ff.h, driver SD | DONE: sd_latency_probe.h/.c, board PASS (10k ops/81.9MB, stall 26.5ms, N=8) |
| Ownership tái dùng | sg_ownership.h/.c, sg_xilinx.h, tests/test_sg_ownership.py | DONE: pool N, backpressure <2, fail-closed |
| DMA pointer/cookie | sg_xilinx.h/.c, sg_ownership.h, tests/test_sg_xilinx.py | DONE: dynamic addr invalidation, sgx_stream_reap |
| Block file I/O | audio_ram_file.h/.c, tests/test_audio_ram_file.py, feature | DONE: 4096-sample chunking, tail padding, TMP guard |
| Scheduling/pacing | FreeRTOS/baremetal worker + backpressure | DONE: sd_stream_worker.h/.c, board PASS (1.25M samples, 305 BDs, CRC 8c2eec53) |
| In-flight rekeying | rekey_async.h/.c, sd_stream_worker.h/.c | DONE: 3 rekeys in-flight (arm/switch busy=3), slots 37/53/69, 0 auth err, CRC 8c2eec53 |
| App/build/board | build_rekey_v3.py, run_streaming_board.py | DONE: Board PASS, AR0023.WAV published, model_crc_match=true (STREAMING_REKEY_BOARD_20261020.json) |

## Tiêu chí đạt
- Ngân sách pool có số đo max stall/jitter; không coi trung bình hoặc PC I/O là số đo xilffs.
- Test trước logic: biên block/tail, ring wrap, stale ID, cache ownership, SD slow/error, fail quiesce.
- Fixture lớn hơn2,097,152 mẫu, peak DDR không tăng theo độ dài file.
- So PCM từng mẫu với audio_reference.py; baseline=rekey, auth_errors0, đủ descriptor/byte/sequence.
- Rekey đúng slot, clock/nonce/epoch32/gating bất biến; lỗi không tạo WAV hoàn tất.
- Soak dài và fault injection có log/receipt, phân biệt host/simulation/board.
- python scripts/run_tests.py và python scripts/check_loc.py PASS; C/RTL<=300/500,doc<=120 dòng.
