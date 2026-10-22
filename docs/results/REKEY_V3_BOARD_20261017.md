# Rekey V3 — kiểm thử trên ZC702 ngày 17/10/2026

**BOARD_SD_UART_MODEL_CRC_PASS** cho baseline và rekey, mỗi lượt bắt đầu bằng PL/ELF mới.
Đã nạp và đọc ID TX/RX `53454333`, decoder `41443132`; UART vật lý COM3/115200 hoạt động.
Chưa chép WAV về PC để so từng mẫu; không coi kết quả CRC là phép so byte đầy đủ.

## Bộ nạp và timing
- Platform/BSP: `D:/VitisFinal/finalv3`; policy nominal lab, chưa đánh giá entropy toàn dải.
- Manifest: `build/security/rekey_v3_deploy/manifest.json`.
- Bit SHA-256: `ceaedb888a1b042787dd12a585574715205dadc8f79294ebcbe30a9ccf7aac9f`.
- ELF SHA-256: `e882cb6fd3b83dce11a90b20fc6f93fb97ae2a916b42f208eec83411dd03f478`.
- Vivado impl_1: write_bitstream Complete, NEEDS_REFRESH=0; WNS=+0.267706 ns,
  WHS=+0.014989 ns, TNS/THS/TPWS=0. Clock giữ 20/200 MHz.
- Đã sửa loader JTAG cần force-mem-access tạm thời khi đọc ID; tắt trước dow ELF.
- Đã sửa menu bị stdout buffering; test host rồi build lại ARM, bit không thay đổi.

## Hai lượt thực tế
| Chỉ tiêu | Baseline B | Rekey S |
|---|---|---|
| Run | 20261017_101130_2b2b1843_baseline | 20261017_101155_c5695477_rekey |
| WAV trên thẻ | LB0003.WAV | LB0004.WAV |
| Mẫu / sample rate | 1,248,533 / 48,000 Hz | 1,248,533 / 48,000 Hz |
| Rekey / epoch cuối | 0 / 1 | 38 / 39 |
| ML-KEM gọi | 1 | 1 |
| AUTH_OK / AUTH_ERR | 39,019 / 0 | 39,019 / 0 |
| RX sequence cuối | 39,018 | 39,018 |
| Input PCM CRC32 | 91b24bc7 | 91b24bc7 |
| Output PCM CRC32 | 8c2eec53 | 8c2eec53 |
| SD readback CRC | PASS | PASS |

CRC output của cả hai lượt khớp CRC mô hình codec/FIR độc lập trên `Measure/input.wav`.
UART đã kiểm đủ 38 acknowledgment epoch 2..39, target slot tăng, sequence/frame count khớp.
KEM setup đo 5,567/5,564 us (keypair+encap+decap+session RNG; không gồm entropy startup trước đó).
Rekey S: KDF 65–67 us (median65); chờ ARM/slot 72,934–79,220 us (median78,409).
Đây là phép thử file DMA Simple, có khoảng chờ; không chứng minh âm thanh thời gian thực liên tục.

## Hồ sơ và bước tiếp theo
Trong `build/security/rekey_v3_board_runs/<run>/`: uart.txt, program.tcl, program_output.txt,
result.json có hash và kết quả so CRC mô hình; `summary_20261017.json` tổng hợp hai lượt.
Board đang ở menu sau lượt S/D, thẻ đã unmount và COM3 được trả lại.
Chép LB0003.WAV/LB0004.WAV về PC, chạy verifier với baseline để xác nhận từng mẫu.
Chưa thử DAC/LO, hopping V3 bằng ILA, MAC lỗi có chủ ý trên board hoặc toàn dải entropy.
