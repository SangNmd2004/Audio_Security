# TASK-015: SD multi-buffer streaming48kHz

Trạng thái18/11/2026:GIỮ MỞ hardening/validation;triển khai cơ bản đã PASS20/10.
Backlog:docs/status/NEXT_ACTIONS.md;48kHz là sample rate file,chưa có pacing live.

Khởi tạo20/10;đã triển khai cooperative worker và kiểm thử board theo receipt.
Feature: docs/features/sd-multibuffer.md. Giữ nguyên SG deploy_v2 và checkpoint đã PASS.

## Đầu vào và quyết định cần chốt
- PCM16 mono48kHz; finite file trên SD, mục tiêu bỏ giới hạn preload toàn bộ file vào DDR.
- Đã đo xilffs10,313ops,max26.543ms;chưa xác nhận pacing48kHz hoặc stall dài.
- Giữ cooperative worker;chỉ xét RTOS/nonblocking nếu đo chứng minh cần thiết.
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
- P0 còn mở:failed cleanup sau DMA quiesce;kiểm f_sync/f_close và lỗi rename.
- Regression EOF4096k và±1/27/28/29:đủ tail28,frame/seq/byte/epoch đúng.
- Test lỗi phải gọi mã C thật;helper HOST không thay đường worker board.
- Ngân sách pool có số đo max stall/jitter; không coi trung bình hoặc PC I/O là số đo xilffs.
- Test trước logic: biên block/tail, ring wrap, stale ID, cache ownership, SD slow/error, fail quiesce.
- Fixture lớn hơn2,097,152 mẫu, peak DDR không tăng theo độ dài file.
- So PCM từng mẫu với audio_reference.py; baseline=rekey, auth_errors0, đủ descriptor/byte/sequence.
- Rekey đúng slot, clock/nonce/epoch32/gating bất biến; lỗi không tạo WAV hoàn tất.
- Soak dài và fault injection có log/receipt, phân biệt host/simulation/board.
- python scripts/run_tests.py và python scripts/check_loc.py PASS; C/RTL<=300/500,doc<=120 dòng.
