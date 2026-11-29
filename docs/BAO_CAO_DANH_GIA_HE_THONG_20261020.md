# Đánh giá hệ thống — mốc 20/10, rà soát 22/10/2026

Giữ tên tệp theo mốc cũ; nội dung được hiệu chỉnh theo mã và receipt ngày 22/10.
**BOARD** = thực nghiệm kit; **SIM** = RTL simulation; **HOST** = test PC;
**THEORY** = số học/mô hình, không phải phép đo trên đường truyền.

## Bằng chứng đang có

| Hạng mục | Số liệu / kết luận giới hạn | Nguồn |
|---|---|---|
| SG baseline + async, BOARD | 305 BD/kênh, 39,040 frame, 0 MAC lỗi, CRC 8c2eec53 | [SG receipt](results/SG_BOARD_PASS_20261020.md) |
| SD block streaming, BOARD | N=8, 1,248,533 mẫu, 3 rekey, 305 block, CRC khớp model | [Streaming receipt](results/STREAMING_REKEY_BOARD_20261020.json) |
| Rekey, BOARD | Epoch 2/3/4 tại slot 56/72/88; busy=3 lúc ARM và SWITCH | Cùng receipt streaming |
| Thời gian, BOARD | elapsed 2,839,804 us; max_gap được báo 16,589 us | Cùng receipt; không có chuỗi timestamp frame ở đây |
| SD probe, BOARD | 5,000 read + 5,000 write; max write 26,543 us, max sync 19,732 us | [SD receipt](results/SD_LATENCY_20261020.json) |
| Hopping số, BOARD | Mode 1/4/7, mỗi mode 1,024 hop; PRF/CDC/FTW/DDS | [Hopping receipt](results/HOPPING_BOARD_PASS_20261016.md) |
| Hai vai trò, HOST | TX mô phỏng và receiver đều trong một tiến trình PC | tests/test_two_node_digital_link.py |
| Stall/orphan, HOST | Mock DMA, bỏ vòng writer; cleanup helper thuộc harness | tests/test_sd_stall_and_orphan.py |
| Ratchet, HOST | Mô hình riêng; C vẫn giữ master HKDF | [Vòng đời khóa](diagrams/07-key-lifecycle.md) |
| DAC/IF/OTA | Chưa xác nhận cho bộ SG hiện tại | Không suy từ CRC loopback |

Receipt streaming ghi AR0024.WAV; AR0023.WAV thuộc lượt khác. Không trộn hai số file/run.
Timing trong SG receipt: WNS +0.134 ns, WHS +0.017 ns, TNS/THS/TPWS=0.
Không gán số +0.109/+0.049 ns của báo cáo cũ cho cùng artifact khi thiếu receipt tương ứng.
STA là kết quả công cụ theo artifact, không phải phép đo phổ hoặc bằng chứng cho mọi build.

## Chi phí KEM và tốc độ audio

Streaming receipt ghi KeyGen 1,638 us + Encaps 1,828 us + Decaps 2,069 us = **5,535 us**;
init KDF 201 us. Đây là ba thao tác trên cùng ARM, không phải bắt tay hai thiết bị.
Tệp có 48 kHz và dài 26.011 s; xử lý burst 2.840 s cho tỷ lệ thời gian 0.109.
Năng lực xử lý burst chưa chứng minh đầu vào/đầu ra được pacing 48 kHz.

| Số học | Giá trị | Giới hạn |
|---|---:|---|
| ADPCM payload 48k × 4 bit | 192 kb/s | Không gồm header/Tag |
| Khung 44 B / payload 16 B | 528 kb/s | Chưa có preamble/FEC/ARQ |
| 4,096 mẫu ở 48 kHz | 85.333 ms | Thời lượng audio một block |
| 8 block audio | 682.667 ms | Không phải bảo đảm chịu stall; phụ thuộc occupancy/in-flight/pacing |
| Fixture 1,248,533 mẫu | 305 × 4,096 = 1,249,280 | 747 pad; bỏ đầu 28 và cuối 719 theo model/fixture |

Mã hiện tạo ceil(N/4096) block. Với N chia hết 4096 hoặc pad<28, cần kiểm khả năng
xả đủ đuôi sau khi writer bỏ 28 mẫu đầu; không khẳng định mọi độ dài đã đúng.

## Các kết luận an toàn cần thu hẹp

- **CCM/RX:** giải mã nội bộ trước kiểm Tag; chỉ RELEASE ra decoder/DMA sau Tag/header hợp lệ.
  Xem [khung CCM](diagrams/03-frame-ccm.md), [RX gating](diagrams/05-rx-gating.md).
- **File fail-closed:** một ca không xuất WAV không chứng minh mọi nhánh lỗi.
  Worker failed hiện không gọi finish/close/unlink TMP; sync/close errors bị bỏ qua.
- **Replay/epoch:** RTL có active+pending; header policy được chốt và kiểm trước RELEASE.
  last_seq/last_slot chỉ cập nhật sau xác thực; PC model không có đầy đủ policy slot như RTL.
- **PFS:** firmware derive các epoch từ master giữ nguyên. Test ratchet giữ khóa trong dictionary
  và bắt Exception bao cả AssertionError ở ca âm; không dùng PASS đó làm bằng chứng PFS/RAM sạch.
- **Hai nút:** chưa có truyền pk/ct live; KEM không tự xác thực peer/public key.
  Cần thiết kế xác thực và vòng đời khóa trước khi kết luận về an toàn giao thức.
- **Liên tục DMA:** analyzer hiện tự sinh gap từ công thức, không đọc chuỗi timestamp đo.
  Median lệch 0.129%, P99 và gán nguyên nhân SD flush trong JSON là mô hình;
  không phải thống kê thực nghiệm chứng minh không gap hay swap end-to-end 50 ns.

## Đọc lại T5/T7

[T5 JSON](results/T5_HOP_COMPLEXITY_ANALYSIS.json) ghi L=252/500/1001/2501 trên
500/1000/2000/5000 bit. Đây là kết quả mẫu hữu hạn; không chứng minh không thể dự đoán.
Accuracy 4.22% cao khoảng 2.70 lần baseline 1/64=1.5625%; chưa được gọi “tiệm cận đoán mò”.
Chi-square 57.805 < 82.53 chỉ chưa bác bỏ giả thuyết đều ở ngưỡng đã chọn;
không chứng minh phân bố hoàn toàn đều. Đợt này không tái xử lý dữ liệu hop gốc.

[T7 JSON](results/T7_PQC_LINK_OVERHEAD_ANALYSIS.json) là số học/mô hình airtime:
pk+ct ML-KEM-768 = 2,272 B, so với hai public key X25519 tổng 64 B là 35.5 lần.
Đóng giả định mỗi payload 16 B cần 142 khung; 142×44×8/19200=2.603 s trước compute/ACK.
Đây chưa phải định dạng handshake đã triển khai: không thể mặc nhiên dùng CCM dữ liệu trước khi có khóa.
Mô hình ARQ còn giả định mất gói độc lập, chưa gồm ACK, timeout, preamble, FEC hoặc xác thực peer.

## Việc ưu tiên sau rà soát

1. Task logic riêng: cleanup/quiesce trên mọi lỗi, kiểm sync/close và frame/count/tail sát biên block.
2. Sửa ca âm PFS và guard WAV PC trước khi dùng test làm tiêu chí an toàn.
3. Timestamp frame/BD thật và pacing 48 kHz; sau đó đo stall/soak với occupancy thực.
4. Thiết kế transport/xác thực hai nút và bring-up DAC/IF theo checklist phần cứng.

[Audit đối chiếu dòng mã](results/DIAGRAM_AUDIT_20261022.md) ghi rõ các sai lệch.
Đợt này không sửa logic, không kiểm lại UART/board hoặc phát hành bitstream mới.

Đối chiếu thuật toán với [FIPS 203](https://csrc.nist.gov/pubs/fips/203/final),
[SP 800-227](https://csrc.nist.gov/pubs/sp/800/227/final),
[SP 800-38C](https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-38c.pdf)
và [RFC 5869](https://www.rfc-editor.org/rfc/rfc5869.html); không đồng nghĩa chứng nhận triển khai.
