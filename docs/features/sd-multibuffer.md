# SD multi-buffer streaming: hiện trạng và kiểm chứng 48 kHz

Cập nhật 2026-10-20. User chọn mục tiêu PCM16 mono/48 kHz theo thời gian thực.
TASK-015 đã có board streaming PASS; các mục kiểm chứng pacing/DAC/soak bên dưới còn mở.
Không suy từ loopback số ra kết quả DAC/LO hoặc nguồn audio live.

## Mốc và khoảng trống
- SG streaming hiện tại: ring4 BD/kênh,4096 word32/BD; SD đọc/ghi theo block,poolN8 mỗi chiều.
- PC đã so AR0003/4 từng mẫu: docs/results/SG_WAV_PC_20261020.json.
- DMA fixture gốc:1,249,280 word/2,834,395us, xấp xỉ440,756 word/s.
- Đây là tốc độ replay; bit hiện tại chưa chứng minh pacing mẫu48kHz.
- Đã đo xilffs:10,313 thao tác,max stall26.543ms; xem mục Đo và SD_LATENCY_20261020.json.

## Luồng dữ liệu và quyền sở hữu
`SD reader -> PCM conversion -> TX pool -> DMA/crypto -> RX pool -> PCM conversion -> SD TMP`
- Một vòng đời crypto/codec/FIR liên tục cho toàn stream; không reset giữa các block.
- Lưu đồ đã đối chiếu mã22/10: `../diagrams/06-streaming.md`; các GAP cleanup/sync/stall ở dưới.
- TX: FREE -> READING -> READY -> DMA -> FREE, chỉ trả sau TX BD completion hợp lệ.
- RX: FREE -> DMA -> VERIFIED -> WRITING -> FREE; DMA completion chưa trả buffer cho producer.
- ISR chỉ ACK/latch lỗi/đánh thức worker; không FATFS, KDF, UART hoặc sửa ring trong ISR.
- Block ID64-bit + generation ánh xạ tới buffer/pointer thật; ID wire vẫn theo V3.
- Dừng trước khi sequence/epoch wire hết miền; không wrap gây tái dùng key/nonce.
- Cache line32, BD alignment64 theo adapter hiện tại; tách metadata khỏi vùng DMA payload.
- Flush TX trước ToHw; invalidate RX theo pointer BD thực sau completion, trước CPU đọc.
- Ownership/adapter pool tái dùng đã hoàn tất theo TASK-015; không dùng mô tả RAM replay cũ cho streaming.
- Không free/reuse payload RX khi SD writer còn giữ pointer hoặc lỗi quiesce chưa giải quyết.

## Kích thước và ngân sách
| Đại lượng | Giá trị tại48kHz |
|---|---|
| Một BD |4096 mẫu,16KiB word32,8KiB PCM16|
| Thời gian một block |85.333ms|
| SD đọc / ghi PCM |96,000 /96,000 byte/s|
| Tổng SD trong streaming |192,000 byte/s +metadata; đọc kiểm CRC để sau EOF|
| Payload của ring4 mỗi chiều |64KiB; số BD không quyết định số buffer ứng dụng|

- Chọn N mỗi pool sau đo: N >=4+2+ceil(L_no_progress/85.333ms).
- L_no_progress gồm read+write+sync/metadata và thời gian worker không phục vụ được pool.
- Ví dụ thiết kế, chưa đo:250ms ->N9 mỗi chiều,288KiB payload +staging/BD/metadata.
- Preallocate file nếu BSP/FATFS hỗ trợ và đã kiểm; đo riêng thẻ gần đầy/phân mảnh.
- Không dùng throughput trung bình để cam kết tránh overflow khi thẻ có stall dài.

## Lập lịch, pacing và backpressure
- Rekey giữ target slot cố định, epoch32 và hai khóa độc lập; không KEM giữa stream.
- Worker hiện gọi SD đồng bộ; cần stress độ trễ poll/rekey khi thẻ stall,không giả định upper bound.
- Backend2020.2 dùng ADMA2 polled, xem [mã Xilinx](https://github.com/Xilinx/embeddedsw/blob/xilinx-v2020.2/lib/sw_services/xilffs/src/diskio.c).
- Bản đã PASS dùng baremetal cooperative worker; RTOS hoặc SD không chặn là phương án mở rộng
  nếu kết quả stress yêu cầu. Không tự đổi BSP hay chọn cổng phần cứng.
- Với RTOS, một owner duy nhất gọi FATFS; kiểm driver không giữ IRQ/critical section quá ngân sách.
- Timer/rekey/DMA worker ưu tiên cao hơn SD; đo jitter thực tế, không mặc định worker giải quyết hết stall.
- Cần xác nhận nguồn sample tick/pacing48kHz và cách truyền clock-enable/ready xuyên codec/FIR.
- Chỉ phát BD theo timer sẽ tạo burst DMA; chưa chứng minh điều kiện ARM/switch busy_mask3.
- Nếu cần thêm AXI rate limiter, phải có thiết kế/testbench và XSA mới được user build riêng.
- RX thiếu buffer: ngừng cấp TX trước khi RX cạn; luôn post RX trước TX.
- Chỉ dựa vào TREADY sau mô phỏng chứng minh toàn đường giữ data/state ổn định khi stall.
- FIFO occupancy/high-watermark chưa có bằng chứng; không tự chọn độ sâu FIFO hoặc IRQ mới.
- Nếu SD stall vượt ngân sách, dừng có kiểm soát và hủy phiên; không overwrite/drop ngầm.

## RX gating và công bố file
- PL chỉ RELEASE frame sau MAC hợp lệ; CPU kiểm BD status/length/TLAST và watermark auth/sequence.
- Chỉ block đã VERIFIED được ghi TMP; không mở WAV hoàn tất khi stream còn đang chạy.
- EOF: bơm tail64/packet padding một lần, bỏ delay28 toàn stream, trim đúng số mẫu nguồn.
- Chỉ rename TMP->WAV sau đủ TX/RX BD, cả hai DMA quiesce sạch, auth_errors0,
  epoch đồng bộ/không pending, đủ byte/frame/sequence, sync/close/readback CRC thành công.
- Bất kỳ MAC/DMA/SD/rekey lỗi nào: latch failure, ngừng submit, halt/reset có timeout,
  vô hiệu keys; chỉ trả buffer/xóa TMP sau xác nhận DMA không còn ghi. Không publish WAV.
- Lỗi reset không được coi là quiesce thành công; cần giữ vùng nhớ cách ly đến reset phần cứng.
- Giới hạn RIFF/FAT và counter phải kiểm trước; chia file trước giới hạn, không reset nonce khi chia.

## Đo và các task nhỏ
1. Đo SD độc lập trên board (DONE 2026-10-20, docs/results/SD_LATENCY_20261020.json):
   10,313 ops (40.96MB read + 40.96MB write + 313 sync). Read min/max/avg 560/1119/625us;
   Write min/max/avg 1237/26543/1692us. Max stall 26.54ms < ngân sách 85.33ms (0 stall vượt).
   Recommended N >= 7; chốt thực tế N = 8 mỗi pool (128KiB/lane).
2. Test ownership trước adapter: stale generation, wrap, SD giữ RX, lỗi/timeout/reset fail, counter overflow (DONE).
3. Test reader/writer theo block: WAV chunk, EOF/tail/delay qua biên block, short I/O và TMP publish guard (DONE).
4. Backend đã triển khai:baremetal cooperative worker; chưa có bằng chứng pacing48kHz đến DAC.
5. Mô phỏng TREADY và random SD stall; board file vượt 2,097,152 mẫu, so từng mẫu model, soak dài.
   Gây lỗi MAC/DMA/SD/rekey có kiểm soát; không có WAV cuối, không reuse buffer còn DMA sở hữu.

Độ trễ SD, luồng streaming multi-buffer (N=8) và đổi khóa in-flight (3 rekeys) đã PASS trên board (AR0023.WAV, CRC 8c2eec53, STREAMING_REKEY_BOARD_20261020.json).

## GAP xác định khi rà soát22/10/2026
- 18/11:failed snapshot MAC trước clear,chỉ finish/close/unlink sau sgx_close thành công;
  reset fail giữ TMP/buffer cách ly,không báo cleaned;17 ca ARM path HOST gồm success/SD/guard PASS.
- 18/11:writer_finish đã bắt lỗi sync/close/readback close và kiểm header trước rename;
  tests/test_stream_file_faults.py kiểm8 ca C;18/11 baseline/rekey board PASS sau cắm lại thẻ.
- ar_stream_reader_close trả status;worker hủy publish nếu đóng file input lỗi (18/11),
  latch close_error để không báo files_closed=1 khi close trả lỗi.
- Test orphan helper chỉ có trong harness; stall là bỏ vòng writer,không phải latency SD board.
- 18/11:ceil((N+tail64)/4096),bơm block zero cuối ngay cả khi reader EOF;
  35 ca EOF C PASS;final guard board PASS với fixture gốc;biên EOF board còn mở.
- Handoff bản sửa18/11:../results/STREAMING_HARDENING_20261118.md;giữ bit SG đã PASS.
- Thẻ PC18/11:FAT32 dirty,input đúng;AR0023/24 cũ so model0 mẫu lệch;
  ../results/SD_CARD_INSPECTION_20261118.md.Chưa chốt nguyên nhân mount FR_NOT_READY trên kit.
- Điểm dừng theo user:../results/STREAMING_BOARD_RETEST_20261118.md;
  AR0026/27 CRC/model PASS,3 rekey đúng slot37/53/69;negative control chờ sửa tool PC.


## Đo lặp trên board — 19/11/2026
- 30 cặp cùng hardened bundle;90 rekey,MAC0;1 mount code3 giữ riêng trong hồ sơ.
- Sau tháo/cắm thẻ,cohort B15 cặp vàbaseline phục hồi PASS;chưa kết luận root cause.
- Đã so63 WAV trên PC:tất cả0 mẫu lệch,same SHA256;max RX progress interval138.085ms.
- Đây là worker timestamp và replay theo file,chưa phải pacing/live/dropout measurement.
- Báo cáo:../../reports/integration_measurement_20261119_resume/REPORT.md;COM3 đã nhả.

