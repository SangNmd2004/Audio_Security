# Trạng thái và checkpoint

Cập nhật: 2026-10-20. Rà soát: `docs/tasks/TASK-005-security-checkpoint-review.md`.

## Mốc đã xác nhận
- **Board SD loopback PASS:** 1,248,533 mẫu / 48 kHz / 38 rekey; CRC32 `8c2eec53`.
- Từng mẫu khớp mô hình codec/FIR độc lập; `baseline_equal=true` với bản không rekey.
- Phiếu lưu: `docs/results/sd_loopback_20261015_094207_052314.json`.
- ZIP: `archive/validated_runs/sd_loopback_20261015_094207_052314.zip`.
- SHA-256 kiểm lại khớp: `48faabde9e32bf96d95ec2a9c4025e36f4af428b4e9bb5f63ce79543b6df552c`.
- **Hopping board PASS (16/10):** mode1/4/7; mỗi mode 1024 hop/64 kênh, PRF/CDC/FTW/DDS PASS.
  Hồ sơ: `docs/results/HOPPING_BOARD_PASS_20261016.md`; STA build hiện tại chưa xác nhận.
- **Clock:** 20/200 MHz. Chưa xác nhận đường analog DAC/LO trên board hiện tại.

## Các phát hiện lịch sử trong baseline v2
| Mã | Trạng thái đối chiếu hiện tại |
|---|---|
| ERR-01 | Đã sửa: firmware nạp hai khóa, RTL dùng hai AES engine và tách miền PRF/CTR |
| ERR-02 | Baseline dùng PL RO-TRNG/DRBG; đánh giá entropy toàn dải vận hành còn mở |
| ERR-03 | Đã sửa: tag/header hợp lệ mới chuyển RELEASE, trước đó output valid=0 |
| ERR-04 | Đã sửa: mapper xuất 0 khi hết bit trong bộ đệm |
| ERR-05 | Đã sửa: step_ftw tính theo hai đầu dải IF / 63 khoảng |
| ERR-06 | DSB đúng về nguyên lý; số đo LO lịch sử chưa tái xác nhận, dBc cần mốc tham chiếu |

TASK-001/002/003 là mô tả công việc cũ; cần cập nhật phiếu để khớp baseline hiện tại.
## Việc còn mở
- TASK-013 V3 SD baseline/rekey PASS: 38 rekeys, epoch 39, CRC 8c2eec53.
- TASK-014 SG soak & WAV PC PASS: 262k 11 PASS, 2.09M (512 BD) 2 PASS; AR0006-18 0 mẫu lệch.
- TASK-015 SD probe & streaming board PASS: 10k ops stall 26.5ms N=8; 1.25M mẫu, 3 rekey, CRC 8c2eec53.
- KEM bóc tách Cortex-A9: T_keygen 1.64ms, T_enc 1.83ms, T_dec 2.07ms (Tổng 5.54ms).
- Negative control test: lệch 1 slot tại S_target=37 bắt 33 lỗi MAC, RX Gating abort, 0 WAV.
- Digital Two-Node PASS: PC Receiver Node Python độc lập, Decaps sk_B, chọn khóa theo epoch trong header.
- T5 Hop BM: LC=2501/2500 (N/2), Chi2=57.80<82.53 UNIFORM. T7 PQC: Airtime 35.5x X25519, 142 vs 4 gói.
- SD Stall & Orphan Cleanup PASS: Hấp thụ 85-512ms stall N=8, dọn dẹp file .TMP mồ côi lúc khởi động.
- Forward Secrecy & Ratchet PASS: Intra-session Hash Ratchet với zeroization, Ephemeral KEM đạt PFS.
| Mã | Việc cần làm / phạm vi bằng chứng |
|---|---|
| GAP-01 | Lịch sử V2:epoch1; V3 đặc tả epoch32/rekey theo slot. Đã đồng bộ |
| GAP-02 | STA build SG: WNS +0.109ns, WHS +0.049ns PASS; analog còn chờ |
| TOOL-01 | Runner gồm RFC 5869 + ML-KEM KAT + Domain + Two-node + T5/T7 + Stall + Ratchet (12/12 PASS) |
| SG-01 | SD probe & streaming board PASS: 305 BDs CRC 8c2eec53; stall 26.5ms N=8 |

## Kiểm tra trong đợt rà soát
- `python scripts/run_tests.py`: 11 nhóm kiểm thử + LOC PASS = 12/12.
- `python tests/run_rtl_security.py`: PASS CCM, gating, replay, timeout, rekey,
  counter exhaustion, AXI stalls, serializer, PRF và XPM CDC (10000); chỉ mô phỏng.
- LOC: 0 FAIL, 4 WARN theo script hiện tại; 5 doc sửa đều <=120 dòng.
- TASK-006/007: smoke test PASS, giữ 78 net cũ; ILA mới 20/200 MHz, depth 1024 có qualifier.
- TASK-008/009: mock PASS; launcher COM3/115200 đã thu/đối soát mode1/4/7 trên board PASS.
- TASK-010: đóng file DDS rõ ràng; 7 ca DDS, 14 ca pipeline và runner 6/6 PASS.
- TASK-011: cấu hình fanout/post-route sẵn sàng; đã sửa tên step thành `{phys_opt_design (Post-Route)}`.
- Ba ILA cũ giữ nguyên; dùng lại `system_ila_1` đo DDS/FTW. Báo cáo: `build/security/ila_review/applied.txt`.
- Agent không chạy synthesis/implementation; đã reset/nạp bit+ELF bằng XSCT theo ủy quyền 16/10.
- ZIP baseline là checkpoint SD đã xác nhận; chưa bao gồm tổ chức tài liệu mới này.
- 2026-10-16: người dùng báo đã build/nạp bit mới; chưa nhận timing summary hoặc capture.
  Disassembly ELF xác nhận inbyte/outbyte dùng DCC, khớp BSP export 0xF8800000.
- Đã thêm console UART1 riêng cho diagnostic; 6 ca host mock PASS và build ELF PASS.
  Disassembly xác nhận TX/RX qua XUartPs, không còn DCC byte I/O; chưa xác nhận board.
- Run 20261016_120050_4f64452d xác nhận UART COM3 READY trên board; chưa gửi G.
  Lỗi arm hw_ila_2 do dùng WIDTH sai loại object; đã sửa hop/common và test metadata.
- Cùng lỗi trong DDS đã sửa; Tcl mock PASS gồm qualifier, metadata thiếu/sai,
  event mơ hồ, comparator hop/DDS, auto capture, device mơ hồ và timeout.
- Run 20261016_120518_e3002fe0 vẫn dừng trước G vì LTX có nhiều logical probe 1-bit.
  Đã chọn event theo PROBE_PORT=1/PROBE_PORT_BITS=0; replay 2 ILA từ LTX hiện tại PASS
  (`tests/test_hop_ltx_metadata.py`), hash LTX 9f0b83df9a4411e79a17a29b33fff43c44f9d16071ae57dc8054f90c6755f62a.
- Đã sửa DDS capture ALWAYS chỉ đọc và alias cột probe0_1/probe1_1; Tcl mock + 24 ca DDS PASS.
- Board PASS: 121513_38d0d85e (mode1), 121626_03a1ee90 (mode4), 121729_fb721d63 (mode7).
  Mỗi mode có 1024 hop/64 kênh và một cửa sổ DDS hợp lệ; mode7 loại 3 cửa sổ cắt ngang hop.
- Checkpoint: `archive/validated_runs/hopping_20261016_121859_2963f82c.zip`.
  SHA-256: `4ebcd59d757e898aa57d55b3709b8b612d9be0abe4a4c2996640e8558ad079c7`.
