# Rekey V3 — mốc trước generate bitstream

Ngày: 2026-10-16. Kết quả: **PRE_BITSTREAM_PASS**, chưa synthesis/implementation/nạp V3.
Không thay thế checkpoint SD/hopping V2 đã qua board.

## Kết quả đã chạy
`python scripts/run_rekey_v3_tests.py`: **11 nhóm PASS** và hai ELF ARM build PASS.
Receipt: `build/security/rekey_v3_regression/result.json` có SHA-256 nguồn/artifact.

| Nhóm | Bằng chứng và giới hạn |
|---|---|
| Session/HKDF | So với HKDF Python độc lập; 11 epoch, nhãn/session/hướng, lỗi và xóa khóa |
| Driver MMIO | Endian, RX arm trước TX, xác nhận epoch, bảo vệ RX pending, overflow và abort |
| SD backend | 6 ca mock: cache/DMA, không reset codec, lỗi/timeout và một lượt chạy mỗi PL |
| App | 7 ca mock: entropy, KEM một lần lập phiên, lỗi setup/KDF/install |
| Build plan | Tách default/nominal, không sửa workspace Vitis |
| Vivado prepare | BD validate thực; giữ 12 kết nối, 8 vùng địa chỉ, clock 20/200, full AXI ở cả TX/RX |
| AXI RTL | AW/W độc lập, B/R backpressure, alignment/strobe và lỗi decode |
| TX RTL | 5 CCM frame + >=128 PRF event so AESCCM/AES ECB Python; stall và cạn sequence |
| RX RTL | Sai tag/payload/header/key, replay, epoch sớm, truncation, timeout và gating |
| TX–RX RTL | 4096 symbol/128 frame/3 rekey, không mất/lặp/đảo, 0 lỗi MAC |
| Baseline smoke | Runner cũ 6/6 gồm LOC; không phải toàn bộ test lịch sử |

Integration còn có carry epoch 255→256 (tăng tốc trạng thái đầu trong testbench),
abort khi TX PACK/RX RELEASE đang stall và armed, từ chối tái khởi tạo cùng session.
Test symbol chưa chứa ADPCM/FIR; cần xác nhận PCM/SD trên board V3.

## Artifact và phạm vi
- Project mới: `build/security/rekey_v3/rekey_v3.xpr`.
- Prepare receipt: `build/security/rekey_v3_prepare/result.json`; hash XPR V2 trước/sau khớp.
- ELF mặc định: `build/security/rekey_v3_firmware_default/rekey_v3.elf`.
  SHA-256: `84652d8f17df1f548e57045c535dc37ed3ef226a52c5e6f77a75866fcd2fb4ee`.
- ELF nominal lab: `build/security/rekey_v3_firmware_nominal/rekey_v3.elf`.
  SHA-256: `e152a53074fff23711c6e6987684cde3e4449926307d0baa2114da7b6fcf3a03`.
- Hai ELF hiện dùng BSP cũ để kiểm tra biên dịch; export platform V3 rồi build lại đúng BSP.
- Chuẩn bị sửa lỗi cell cũ `_old*` Vivado để lại; chỉ xóa cell đã hoàn toàn ngắt kết nối.
- Không đánh giá timing/tài nguyên từ mô phỏng. Chưa có bit/XSA/LTX V3 hoặc board PASS V3.

## Công việc tiếp theo của người dùng
Theo `docs/REKEY_V3_BUILD_AND_TEST.md`: generate bit, kiểm timing, export XSA/LTX,
tạo platform V3, build/nạp bộ artifact cùng phiên bản; SD baseline B và rekey S ở hai lần PL sạch.
Gửi UART/WAV để đối chiếu mô hình độc lập và baseline; kỳ vọng KEM_CALLS=1, AUTH_ERR=0.
Vẫn giữ DMA Simple ở chặng này; SG, âm thanh thời gian thực và DAC/LO thực hiện sau.
