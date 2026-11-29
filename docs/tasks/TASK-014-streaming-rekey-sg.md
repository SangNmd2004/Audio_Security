# TASK-014: Rekey bất đồng bộ và DMA SG

Trạng thái18/11/2026:ĐÓNG mốc Simple async/SG và soak đã đạt.
Nguồn:SG_BOARD_PASS_20261020.md,SG_WAV_PC_20261020.json,SG_SOAK_20261020.md trong docs/results/.
Kế hoạch17/10 dưới đây là lịch sử;streaming hardening thuộc TASK-015.
Hồi quy hopping V3/SG theo docs/status/NEXT_ACTIONS.md.

Ngày 2026-10-17. User cho triển khai kế hoạch, yêu cầu checkpoint đầy đủ.
Giữ nguyên mốc V3 SD PASS; user xác nhận âm thanh đạt/giống nhau (chưa có file/verifier mới trên PC).

## Mục tiêu và ranh giới
1. Firmware test rekey trong khi DMA đang hoạt động trên bit V3 hiện tại.
2. Chuẩn bị project SG riêng, driver/buffer ownership/IRQ và kiểm thử trước build mới.
3. Kiểm thử dài/chậm SD/stall và hồi quy hopping V3; chưa có DAC/LO.
Không chạy synthesis/implementation; user generate khi agent báo đã chuẩn bị xong.

## Các đơn vị giới hạn
Mỗi đơn vị đọc <=5 source, sửa <=3 source/test + feature/status (<=5 file), test trước logic.
- RAM WAV I/O: audio_ram_file.h/.c, tests/test_audio_ram_file.py.
- Scheduler: rekey_async.h/.c, tests/test_rekey_async.py; tái sử dụng driver V3.
- DMA Simple replay: rekey_async_dma.h/.c, tests/test_rekey_async_dma.py.
- App/build: chia <=3 file mỗi đơn vị; giữ menu B/S của checkpoint.
- Board automation/receipt, checkpoint: chia theo loader/parser/artifact; không đọc dump ILA.
- SG: doc, prepare Tcl và host mock; driver ring/IRQ theo đơn vị riêng khi phần cứng được xác nhận.
- SG ownership: sg_ownership.h/.c + tests/test_sg_ownership.py.
- SG SDK: sg_xilinx.h/.c + tests/test_sg_xilinx.py (mock và ARM compile).
- SG replay: rekey_sg_dma.c + tests/test_rekey_sg_dma.py; SG audio + test là đơn vị tiếp.
- Build/menu/capture: từng đơn vị <=3 file mã/test; cập nhật feature/status cùng giao diện.

## Thiết kế bước đầu
- Preload WAV vào DDR, một DMA finite replay, ghi WAV sau khi cả hai kênh hoàn tất.
- RAM TX/RX hiện tại cách 8 MiB; mỗi vùng giới hạn 2,097,152 word 32-bit, không chồng lấn.
- HWH xác nhận DMA Simple C_SG_LENGTH_WIDTH=26; packet samples của decoder phải kiểm tra trước dùng.
- Scheduler chỉ poll/arm/prepare, không sleep chờ slot; một pending epoch mỗi lần.
- Test PASS phải có ARM và TX switch khi cả MM2S/S2MM còn hoạt động, RX promote và MAC=0.
- Kết thúc mà còn pending hoặc thiếu epoch mục tiêu: FAIL, không công bố WAV hoàn tất.
- Không reset codec/FIR/sequence, không đổi key/nonce/wire V3; không gọi KEM trong scheduler.

## Checkpoint
- Baseline bất biến: archive/validated_runs/rekey_v3_board_20261017_101155_c5695477.zip + .sha256.
- Mỗi chặng lưu nguồn, build/host/sim receipt, bit/ELF/PS init hoặc hash/pointer tới bộ bất biến.
- Board log chứa trạng thái/CRC, không đọc hoặc in khóa.
- Không coi CRC bằng nhau hoặc user nghe giống là phép so PCM từng mẫu đã chạy trên PC.

## Hoàn thành
- Host test lỗi/timeout/ownership; ARM build riêng; board chỉ test khi còn kết nối/SD phù hợp.
- Báo cáo rõ PASS host/simulation/board và việc cần user generate bit mới.
- 17/10:async board PASS;SG clone validate/reopen và host/ARM compile PASS.
- 20/10:SG board PASS,305 BD,39040 frame,MAC0,3 in-flight rekey;WAV PC và soak PASS.
  Không đồng nghĩa live/OTA PASS;không lặp lại chuẩn bị SG đã xong.
