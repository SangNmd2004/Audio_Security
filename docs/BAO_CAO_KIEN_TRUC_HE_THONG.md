# Kiến trúc hệ thống PQ-keyed FHSS Audio Link

Nền tảng Zynq-7020 / ZC702. Hiệu chỉnh theo mã nguồn ngày **22/10/2026**.
Phạm vi hiện tại: một board, đường SD streaming/loopback số, SG DMA và in-flight rekey.
Các khối phát IF là nhánh chức năng cần kiểm chứng phần cứng riêng.

## Kiến trúc chức năng

![Luồng hệ thống](diagrams/svg/01-system-data.svg)

[Sơ đồ điều khiển và phạm vi clock](diagrams/01-system.md) tách khỏi đường dữ liệu để dễ đọc.
Đây là sơ đồ chức năng đối chiếu mã, không thay thế netlist BD, pinout hoặc sơ đồ cấp nguồn.

| Khối | Trách nhiệm hiện tại | Nguồn chính |
|---|---|---|
| PS / Cortex-A9 | KEM, HKDF, cấu hình PL, SD read/write, worker cooperative | rekey_v3_main.c; sd_stream_worker.c |
| DDR | Hai pool TX/RX riêng, mỗi pool 8 × 16 KiB | sg_ownership.h/.c |
| AXI DMA trong PL | MM2S/S2MM, ring tối đa 4 BD mỗi kênh | sg_xilinx.c |
| Codec và phục hồi | ADPCM 4-bit; RX decoder rồi FIR | scripts/audio_reference.py |
| CCM V3 | Payload 16 B, AAD 12 B, nonce 12 B, Tag 16 B | rtl/aes_ccm_stream_wrapper_v3.v |
| RX V3 | Kiểm frame, gate RELEASE, replay check, active/pending | rtl/loopback_rx_wrapper_v3.v |
| Rekey | Chuẩn bị khóa, RX ARM trước TX, theo dõi epoch/pending | rekey_v3_hw.c; rekey_async.c |
| DUC / IF | BPSK, RRC/CIC, DDS, LVDS và DAC ngoài board | docs/features/duc-chain.md |

## Clock, dữ liệu và giao thức

- Profile SG: FCLK0 = 20 MHz, FCLK1 = 200 MHz; đây là clock PL, không phải clock CPU.
  [Receipt SG](results/SG_BOARD_PASS_20261020.md) gắn profile này với bitstream đã xác thực.
- WAV PCM16 được scale thành word32 trong TX buffer. ADPCM là codec dự án;
  không khẳng định tương thích IMA chỉ từ độ rộng mã 4-bit.
- 32 mã ADPCM tạo payload 16 B. Khung số V3 có 12 B header + 16 B ciphertext + 16 B Tag.
- Nếu chạy audio 48 kHz: payload ADPCM 192 kb/s; tải khung 528 kb/s trước overhead OTA.
  Không suy ra tốc độ ký hiệu/DAC hoặc băng thông chiếm dụng từ hai số này.
- Nonce = session_id64 || sequence32; epoch/sequence/slot đều 32-bit.
  Sequence không reset tại rekey; khởi động phiên mới cần khóa/session mới phù hợp bất biến nonce.
- KDF tách nhãn COMSEC/TRANSEC; AES input của PRF và CCM tách miền MSB.
  Firmware giữ master trong context để derive epoch, chưa dùng ratchet trong mô hình Python.
- KEM board hiện chạy KeyGen/Encaps/Decaps trên cùng ARM. Chưa có transport pk/ct live.

## Đọc đúng các ranh giới an toàn

- RX giải mã trong buffer nội bộ để tính lại CBC-MAC trên plaintext; chỉ RELEASE sau Tag/header hợp lệ.
- RX gating không tự bảo đảm file SD sạch: PS còn phải kiểm DMA, đếm dữ liệu, sync/close và commit.
- TX switch tại slot mục tiêu; RX promote khi frame dùng pending đã xác thực thành công.
- Snapshot DMA busy tại ARM/SWITCH chỉ mô tả hai thời điểm lấy mẫu; không chứng minh mọi khoảng gap.
- Hai pool TX/RX độc lập; worker đọc và ghi SD đồng bộ theo vòng lặp, không có hai task SD song song.
- Mô hình PC receiver chưa có chuỗi ADPCM/FIR và guard xuất WAV tương đương đường board.

## Bằng chứng và việc còn mở

[Receipt streaming](results/STREAMING_REKEY_BOARD_20261020.json) ghi 1,248,533 mẫu,
305 block, 3 rekey, 39,040 frame hợp lệ, 0 MAC lỗi, CRC đầu ra `8c2eec53` khớp model.
Run này xử lý burst trong 2.840 s cho tệp dài 26.011 s; chưa chứng minh pacing audio thời gian thực.
AR0023/AR0024 là các lượt khác nhau; phải giữ số file gắn với đúng receipt.

Các GAP phát hiện khi vẽ lại: worker failed thiếu đóng/xóa TMP, writer bỏ qua sync/close errors,
đuôi mẫu khi độ dài sát biên block, final guard chưa kiểm chính xác số frame/last_seq.
Xem [lưu đồ worker](diagrams/06-streaming.md) và [audit có dòng mã](results/DIAGRAM_AUDIT_20261022.md).

Đường DAC/LO chưa được xác nhận lại trên cấu hình SG này. Không đưa số đo phổ lịch sử,
hệ số nội suy hoặc tốc độ hop của profile khác thành kết quả của bộ đang dùng.
Lộ trình hai thiết bị cần thêm nhận dạng peer, xác thực bắt tay, transport pk/ct,
đồng bộ slot, preamble/frame acquisition và xử lý mất gói; chưa vẽ như chức năng đã triển khai.

Toàn bộ sơ đồ chi tiết: [chỉ mục thuật toán và giao thức](SO_DO_THUAT_TOAN_VA_GIAO_THUC_HE_THONG.md).
