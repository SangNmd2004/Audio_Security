# Kế hoạch gọn sau rà soát 18/11/2026

Backlog hiện hành của FPGA/FHSS audio;phiếu cũ giữ làm lịch sử.
Không áp dụng cho boardgamade_lan_v0.1 hoặc QKD/TRNG sprint17–22/11.
Nguồn:STATUS.md,streaming-rekey.md,sd-multibuffer.md,DIAGRAM_AUDIT_20261022.md.
Không nạp board/build bit trong đợt rà soát này;ngày rà soát không phải ngày đo mới.

## Tiến độ có bằng chứng
| Hạng mục | Mức đạt và giới hạn |
|---|---|
| Tách khóa/domain,CCM/gating,TRNG,mapper,dải hop |Đã sửa/kiểm thử;entropy toàn điều kiện còn mở |
| SD loopback/rekey V3 |Board PASS;epoch32,giữ trạng thái codec/FIR |
| SG baseline/async |Board PASS:305 BD,39040 frame,MAC0,3 rekey in-flight |
| WAV SG trên PC |AR0003/4:1,248,533 mẫu,0 sai khác model và baseline/rekey |
| SG soak |262k mẫu11 PASS;512 BD2 PASS;không phải SD streaming file lớn |
| SD multi-buffer |Board PASS:305 block,3 rekey,CRC8c2eec53;chưa pacing48kHz |
| Negative control |Board33 MAC errors và abort;chưa chứng minh mọi cleanup TMP |
| Hopping số |16/10 mode1/4/7 PASS;chưa hồi quy V3/SG hoặc RF |

## Chỉ giữ bốn đầu việc theo thứ tự
1. **P0 — Đường lỗi và EOF streaming (HOST đã sửa18/11;chờ board).**
   Test trước:lỗi read/write/sync/close/rename,DMA reset fail,MAC/rekey abort;
   EOF tại4096k và4096k±1/27/28/29,đủ tail28 và padding đúng một lần.
   Cleanup sau DMA quiesce;không tái dùng buffer nếu quiesce thất bại.
   Bắt sync/close error,không rename WAV khi lỗi;kiểm frame/seq/byte/epoch cuối.
   Test gọi mã C thật,không chỉ helper độc lập;mỗi đơn vị sửa <=5 file.
2. **P1 — Hồi quy board bản firmware đã sửa.**
   Giữ bit/BSP SG đã PASS,ELF/bundle mới;baseline trước rekey,phiên mới mỗi lượt.
   Streaming file >2,097,152 mẫu,độ dài biên và lỗi có kiểm soát;DDR không tăng theo file.
   So từng mẫu WAV streaming với model và baseline;đủ BD/frame/seq,MAC0,không mất/lặp.
   Khi lỗi:không WAV hoàn tất;tài nguyên đóng hoặc báo chưa quiesce;checkpoint riêng.
3. **P1 — Hồi quy hopping V3/SG khi rekey.**
   Đối chiếu PRF/epoch/slot/FTW và CDC quanh đổi khóa,giữ clock20/200.
   Chỉ thêm ILA nếu quan sát hiện có không đủ;báo user trước khi cần build bit mới.
4. **P2 — Hồ sơ và demo tái lập.**
   Gắn receipt/artifact/hash;giữ đúng giới hạn PFS,two-node,live,no-gap.
   Ghi hạn chế test ratchet/receiver/analyzer;test tổng PASS không chứng minh giao thức.
   Lệnh test/nạp được kiểm,manifest và checkpoint SHA256;giữ bản cũ bất biến.

## Đóng hoặc bỏ khỏi backlog hiện hành
| Task/ý tưởng | Xử lý |
|---|---|
| TASK-001/003 |Đóng sửa lỗi ban đầu;không triển khai lại theo baseline cũ |
| TASK-002 |Đóng thay LCG/tích hợp TRNG;entropy chuyên sâu giữ riêng |
| TASK-005..010 |Đóng audit/ILA/capture/DDS cũ;không lặp khi không đổi |
| TASK-011 |Đóng hướng dẫn timing cũ;chỉ mở khi artifact mới vi phạm |
| TASK-012/017 |Đóng slide tuần2/rà sơ đồ;chỉ cập nhật nội dung bị ảnh hưởng |
| TASK-013/014 |Đóng mốc rekey/SG đã đạt;việc còn lại thuộc bốn mục trên |
| TASK-015 |Giữ hardening/validation;bỏ triển khai lại SG/pool/SD probe |
| TASK-016 DAC/LO |Hoãn đến khi có bo analog/thiết bị đo;không chặn loopback số |
| Cyclic DMA,RTOS,SD nonblocking |Bỏ khỏi mốc hiện tại;chỉ xét nếu worker đo được không đạt |
| Ratchet PL,thay KDF/KEM |Hoãn;không cần để hoàn thành loopback/rekey đã chọn |
| Peer độc lập/OTA,PFS giao thức |Ngoài mốc demo hiện tại;cần yêu cầu/thiết kế riêng |
| Pacing live48kHz,nguồn audio live |Hoãn;file48kHz không đồng nghĩa sample clock realtime |
| Soak vô hạn,thêm ILA hàng loạt |Bỏ;thay bằng ma trận hữu hạn và tiêu chí đo |

Không xóa source/test/phiếu/checkpoint;đây là đóng/hoãn backlog,không sửa Jira online.
Chưa cần bit mới cho mục1–2 nếu chỉ sửa C;user tự synth/implement khi đổi RTL/IP.

## Kiểm tra lại trong đợt rà soát
- Đọc lại sd_stream_worker.c:failed chưa finish/close/unlink;total_blocks chưa cộng tail.
- Đọc lại audio_ram_file.c:writer_finish bỏ qua f_sync/f_close.
- Các GAP này vẫn còn;không lấy board happy-path PASS làm bằng chứng hết lỗi.
- Chạy lại python scripts/run_tests.py ngày18/11:11 nhóm HOST +LOC=12/12 PASS.
  Không chạy lại RTL hoặc board;fast suite chưa bao phủ đầy đủ worker cleanup/tail.

## Triển khai tiếp18/11 (sau rà soát)
- Đã sửa C:tail64,final count/status,abort cleanup sau quiesce,sync/close/header guard.
- PASS:35 EOF,17 ARM path,8 writer faults;runner mới kiểm model/count/epoch/slot trước PASS.
- Đã nạp board qua COM3;mount FR_NOT_READY trước DMA,không có WAV mới;user kiểm tra thẻ.
- Report/lệnh tiếp:../results/STREAMING_HARDENING_20261118.md.Không cần bit mới.

## Điểm dừng mới nhất18/11 theo user
- Baseline và3 rekey board PASS:AR0026/27,CRC8c2eec53,305 block,MAC0.
- Negative control chưa bắt đầu:XSCT crash,trước UART;retry preflight MemoryError,C: gần đầy.
- User yêu cầu lưu,dừng,sau chạy tiếp;không tự chạy thêm test.
- Resume:../results/STREAMING_BOARD_RETEST_20261118.md;kiểm tài nguyên/tool trước chạy X.
