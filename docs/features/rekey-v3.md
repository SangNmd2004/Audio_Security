# Rekey hai tầng V3 — đặc tả triển khai

Cập nhật rà soát sơ đồ:2026-10-22. Board SD baseline/rekey PASS theo UART/readback CRC và CRC mô hình.
Chưa so từng mẫu từ WAV chép lại PC; báo cáo `docs/results/REKEY_V3_BOARD_20261017.md`.
Checkpoint V2 SD/hopping giữ nguyên. Project V3, app và test riêng, không sửa wire V2.

## Mục tiêu và giới hạn
ML-KEM khởi tạo bí mật phiên, ARM chuẩn bị khóa bằng HKDF-SHA256, PL chuyển theo slot.
Epoch 32-bit; không tái dùng key/nonce; RX gating; giữ trạng thái ADPCM/FIR.
Một kit loopback, chưa peer độc lập hoặc RF. DMA Simple giữ nguyên ở chặng này.
Không cam kết luồng thời gian thực liên tục; phép thử file vẫn có thể có khoảng chờ SD/DMA.

## Wire và miền mật mã
- Khung 44 byte/11 word: epoch32, sequence32, slot32, ADPCM16 byte, tag16 byte.
- Header 12 byte là AAD; mỗi số nguyên truyền big-endian.
- CCM nonce12 = session64 || sequence32; payload16, tag16, L=3.
- Sequence tăng suốt phiên, không reset khi rekey; dùng hết UINT32_MAX thì fail-closed.
- Session mới phải có bí mật KEM mới và session64 ngẫu nhiên; không tái dùng phiên cũ sau reset.
- PRF input128 = 0x80 || zero24 || epoch32 || slot32 || zero32.
  Khóa hop gắn session/epoch trong KDF; PRF MSB=1, CCM MSB=0.
- HKDF info: nhãn vai trò V3 || direction8 || session64 || epoch32.
  Hai nhãn độc lập COMSEC và TRANSEC; salt cố định là nhãn giao thức, không coi là entropy.
- Không gọi phép dẫn xuất tất định này là phục hồi sau lộ khóa hoặc forward secrecy.
- Master được giữ trong context C; mô hình ratchet Python chưa tích hợp firmware.
  Sơ đồ đã đối chiếu: `../diagrams/02-session.md`, `../diagrams/07-key-lifecycle.md`.
- Wire/RX/rekey: `../diagrams/03-frame-ccm.md`, `../diagrams/05-rx-gating.md`, `../diagrams/04-rekey.md`.

## Thanh ghi V3 (cùng cửa sổ địa chỉ 6-bit, TX/RX riêng)
| Offset | Read | Write |
|---|---|---|
| 0x00 | ID 0x53454333 (SEC3) | từ chối |
| 0x04 | status | command INIT=1, ARM=2, CLEAR=4 |
| 0x08 | active epoch | từ chối |
| 0x0c | TX slot hiện tại / RX slot cuối xác thực | TX hop period / RX pending timeout (cycle) |
| 0x10..0x1c | không đọc khóa | pending enc key, word0 là LSB |
| 0x20..0x2c | không đọc khóa | pending hop key (chỉ TX) |
| 0x30,0x34 | không đọc session | pending session low/high |
| 0x38 | pending epoch | pending epoch |
| 0x3c | pending switch slot | pending switch slot |

AXI-Lite có AR/R; đọc khóa trả 0. WSTRB chỉ chấp nhận full-word khi ghi cấu hình.
Status: bit0 valid, bit1 armed/pending, bit2 exhausted/fatal; bit3 RX đã thấy seq.
Bit4 busy; RX read0x20/24/28/2c trả auth_ok/auth_error/last_seq/pending_age, không phải khóa.
INIT chỉ khi chưa có phiên; epoch đầu=1, target=0, staging đầy đủ.
ARM yêu cầu epoch tăng đúng 1, session giữ nguyên, target ở tương lai trên TX.
TX yêu cầu target cách slot hiện tại >=2 để tránh race giữa ARM và tick.
RX ARM trước TX; staging bất biến khi armed. Không sửa pending key trong khi đang chờ.

## Chốt và xác thực
- TX timer chạy độc lập frame. Slot tăng mỗi hop_period+1 cycle, không reset lúc rekey.
- Hop period >=64; mỗi phép PRF latch key/epoch/slot, chờ key schedule rồi start AES.
- Đến target slot, active key/epoch đổi; frame đang xử lý giữ frame key/header cũ.
- Header latch tại đầu frame; sequence không reset, mỗi frame dùng nhất quán một khóa.
- RX chọn active hoặc pending theo epoch; new epoch phải có header slot >= target.
- Replay: sequence phải lớn hơn sequence cuối xác thực, kể cả sau đổi epoch.
- RX chỉ promote pending sau tag hợp lệ; lỗi không được thay active/replay state.
- Pending timeout RX giới hạn thời gian giữ khóa cũ; hết hạn trước promote thì đóng phiên,
  xóa cả hai khóa và không xuất dữ liệu chưa xác thực. ARM chỉ ARM khi có thể phát khung mới sớm.
- RX không biết đồng hồ slot RF độc lập; slot của loopback là header được MAC bảo vệ.
- CLEAR không được tạo cơ hội tái dùng session vừa đóng; session mới sau reboot do RNG/KEM bảo đảm.
- CLEAR là abort được chấp nhận cả khi busy/armed: hủy frame và đóng output, xóa bank khóa/buffer.
  Caller phải báo file lỗi; rekey bình thường không dùng CLEAR. AES schedule cần clock để nạp khóa 0.

## File và kiểm thử
- Session/KDF: `firmware/include/rekey_v3_session.h` / `firmware/src/rekey_v3_session.c`; begin từ SS/session mới, prepare không đổi active,
  activate theo epoch TX đã xác nhận; clear xóa khóa. Không tự tạo entropy hoặc gọi KEM khi prepare.
- `python tests/test_rekey_v3_session.py`: HKDF so Python độc lập, 11 epoch,
  lỗi hai lời gọi HKDF, overflow, staging và xóa khóa; chỉ host, chưa board.
- AXI adapter: `rtl/rekey_v3_axi.v`; `python tests/run_rekey_v3.py --unit axi`.
  Test AW/W đảo thứ tự, B/R stall, full-strobe/alignment, decode error và reset.
- TX: `rtl/aes_ccm_stream_wrapper_v3.v`; `python tests/run_rekey_v3.py --unit tx`.
  CCM/PRF so Python độc lập; rekey khi SEND/PACK stall; sequence không reset, counter cạn dừng.
- RX: `rtl/loopback_rx_wrapper_v3.v`; `python tests/run_rekey_v3.py --unit rx`.
  Kiểm thử tag/payload/header/key sai, epoch sớm, replay, truncation, timeout và pending expiry.
- Integration: `python tests/run_rekey_v3.py --unit loopback`: 4096 symbol/128 frame,
  3 rekey với stall cả hai chiều; 0 mất/lặp/đảo symbol. Test này không chứa ADPCM/FIR.
  Gồm abort khi TX PACK/RX RELEASE đang stall và armed; từ chối khởi tạo lại cùng session.
  Có ca carry epoch 255→256 (nạp nhanh trạng thái đầu 255 trong testbench), đọc lại đủ 32-bit.
- Driver: `firmware/include/rekey_v3_hw.h` / `firmware/src/rekey_v3_hw.c`, `python tests/test_rekey_v3_hw.py` kiểm tra MMIO mock:
  RX arm trước TX, endian, TX acknowledgment, giữ RX pending, overflow và abort.
  SW yêu cầu target cách >=8 slot; prepare chỉ HKDF, không ghi đè bank RX đang chờ.
- SD backend: `firmware/include/rekey_v3_audio.h` / `firmware/src/rekey_v3_audio.c`, `python tests/test_rekey_v3_audio.py` (6 mock case).
  Dùng lại `firmware/src/audio_sd_loopback.c`, giữ codec/FIR giữa block; DMA Simple chờ drain trước ARM.
  DMA/timeout/MAC lỗi thì abort và không công bố WAV hoàn tất; một lần chạy cho mỗi lần nạp PL.
- App: `firmware/src/rekey_v3_main.c`, `python tests/test_rekey_v3_app.py` (7 mock case).
  UART1/115200 qua console đã kiểm thử; menu 6 lập phiên KEM một lần, S rekey, B baseline, D trạng thái.
  Period=199999 tại 20 MHz (~100 hop/s); pending RX timeout=10 s, lead=8 slot (~80 ms).
  Rekey SD hiện theo block 32768 mẫu, không phải lịch âm thanh thời gian thực 1 giây.
  UART in KEM_US/INIT_KDF_US lúc setup và WAIT_US/KDF_US mỗi rekey; giá trị phải đo trên board V3.

## Build và nạp
- `scripts/build_rekey_v3.py` build offline riêng (default / `--nominal-lab`); không sửa Vitis workspace.
  `--bsp <standalone_domain>` dùng sau export XSA V3; build với BSP cũ chỉ kiểm tra biên dịch.
  `tests/test_rekey_v3_build.py` kiểm tra tách artifact và chỉ bật policy nominal khi yêu cầu rõ.
Prepare Vivado và regression đã PASS; user generate bit/XSA/LTX trong project V3 riêng.
- `python scripts/prepare_rekey_v3.py`: clone local BD, thay TX/RX bằng module reference V3,
  giữ tên cell/net và 8 vùng địa chỉ; kiểm tra clock 20/200, full AXI rồi validate BD.
  Không chạy synthesis/implementation; `tests/test_rekey_v3_prepare.py` kiểm tra receipt thực.
- Regression cuối: `python scripts/run_rekey_v3_tests.py`; lưu receipt/source SHA-256,
  kiểm tra 6 nhóm host/prepare, 4 RTL unit, smoke baseline và hai ELF; chưa chứng minh timing/board.
- Quy trình generate/nạp và SD B/S: `docs/REKEY_V3_BUILD_AND_TEST.md`.
- Báo cáo: `docs/results/REKEY_V3_PRE_BITSTREAM_20261016.md`; chưa xác nhận timing/PCM board V3.
ELF V3 phải đi với bitstream V3 có ID SEC3; không nạp ELF V3 lên bit V2 write-only AXI.
2026-10-17: nominal ELF build PASS với BSP finalv3; XSA `design_2_wrapper` có đúng metadata V3.
Bộ bit/PS init/ELF và manifest tại `build/security/rekey_v3_deploy/`; STA setup/hold dương.
- Board runner: `scripts/run_rekey_v3_board.py --mode baseline|rekey|session`, COM3/115200.
  `tests/test_rekey_v3_board.py` kiểm guard UART/artifact và loader Tcl mock; ID đọc JTAG dùng
  force-mem-access tạm thời cho 3 địa chỉ HWH đã xác nhận, tắt lại trước dow ELF.
- Board 17/10: ID TX/RX SEC3 và decoder AD12 đọc đúng; sửa stdout unbuffered để menu không kẹt
  trước inbyte. Có test gọi vòng menu; sửa firmware, không cần đổi RTL/bit.
Hai lượt PL sạch: baseline LB0003.WAV và rekey LB0004.WAV; 38 rekey, epoch39, KEM_CALLS1,
AUTH_ERR0, 39019 frame, đủ 1248533 mẫu/48kHz; CRC đầu ra cùng 8c2eec53, khớp CRC mô hình.
