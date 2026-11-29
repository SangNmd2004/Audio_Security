# Streaming hardening — 18/11/2026

**Cập nhật tiếp:**baseline/rekey đã board PASS sau cắm lại thẻ;negative control chờ tool PC.
Điểm dừng và receipt mới:STREAMING_BOARD_RETEST_20261118.md.Phần dưới giữ lịch sử đợt đầu.

## Phạm vi và kết luận
Sửa firmware C,giữ bit SG ac82777b…7259a,clock20/200,BSP fixed20/10.
Không chạy synthesis/implementation/generate bit;không đổi wire,KDF,nonce hoặc RTL.
HOST và ARM build PASS;audio board regression chưa đạt vì SD mount FR_NOT_READY.
Không thay thế hoặc hủy các checkpoint PASS20/10.

## Các sửa đổi
- Writer bắt lỗi sync/close/readback-close và kiểm header WAV trước rename.
- Reader close trả status;worker không publish nếu đóng input lỗi.
- Latch close_error để không xác nhận files_closed khi close báo lỗi.
- Tính block theo ceil((samples+64)/4096),bơm zero tail sau EOF đúng một lần.
- Đợi cả hai kênh trả descriptor;kiểm frame/last_seq/epoch/status trước publish.
- Abort snapshot MAC trước clear,đóng crypto và reset DMA có timeout.
- Chỉ finish/close/unlink khi quiesce thành công;reset fail không trả buffer hoặc báo cleanup xong.
- Mount/open failure phát STREAM_V1 FAIL rõ ràng;không để runner chờ timeout vô ích.
- Runner mới kiểm artifact/hash/XSA SG trước COM/JTAG;kiểm reference CRC/count/epoch/slot.
  Mỗi lượt có thư mục UART/result riêng,không ghi đè receipt20/10.

## Test trước sửa và kết quả
- Test mới RED vì sync bị bỏ qua;35-case EOF RED ở4067 mẫu do thiếu block xả.
- ARM-path test RED vì mất MAC snapshot sau CLEAR,vì status invalid vẫn publish,
  và lỗi close input bị bỏ qua;đã sửa rồi chạy lại PASS.
- tests/test_stream_file_faults.py:8 ca writer success/sync/close/readback/header/rename/abort.
- tests/test_sd_stream_worker.py:35 độ dài,qua nhiều biên block;so PCM của mô hình delay đơn giản.
  Đây là test accounting,không thay mô hình ADPCM/FIR phần cứng.
- tests/test_stream_arm_faults.py:17 ca,biên dịch nhánh ARM của worker thật với MMIO/DMA stub.
  Gồm success,open/start/reap/reset/MAC/mount/read/write/input-close,final guard.
- tests/test_streaming_hardened_runner.py:guard reference/count/in-flight và telemetry lỗi.
- python scripts/run_tests.py:16/16 PASS (15 nhóm HOST +LOC);không phải toàn bộ RTL suite.
- ARM compile/link cuối PASS:text226564,data3444,bss235648 byte.
  C sửa đều<=300 dòng;check_loc0FAIL,7WARN lịch sử.

## Board COM3/115200
- Đã nạp bit/ELF,kiểm ID SEC3/AD12 và SGIncluded;UART và single-node ML-KEM PASS.
- Audio baseline không qua mount:FatFS error3=FR_NOT_READY,trước submit DMA.
- Lượt có mount abort mới:hardened_20261118_171503_607db1b5 trong build/security/rekey_v3_board_runs/.
- UART:phase1,auth_err0,quiesced1,files_closed1;TX/RX status0 sau abort,AUTH_OK0.
- Chưa chạy rekey audio hoặc negative control mới vì baseline chưa chạy được.
- User xác nhận thẻ đã cắm và đang kiểm tra;chưa chốt nguyên nhân thẻ/controller.
- Bundle cuối được kiểm nạp/session riêng không truy cập SD;receipt hardened_session_*.
  Session PASS không phải audio PASS;không có bằng chứng WAV mới trong đợt này.

## Bộ nạp và cách chạy tiếp
Pointer:build/security/hardened_latest.json,trỏ manifest cuối có hash nguồn/bit/ELF/XSA.
Kiểm thẻ FAT32 và input.wav PCM16 mono;không reset khi còn ghi SD.
Từ PowerShell tại gốc repo,sau khi thẻ sẵn sàng:

```powershell
$b=(Get-Content build/security/hardened_latest.json | ConvertFrom-Json).manifest
python scripts/run_streaming_hardened.py --bundle $b --rekeys 0
# Chỉ chạy tiếp nếu baseline ở trên PASS:
python scripts/run_streaming_hardened.py --bundle $b --rekeys 3
# Sau hai lượt PASS mới chạy phép thử MAC sai:
python scripts/run_streaming_hardened.py --bundle $b --negative-control
```

Mỗi lệnh tự nạp sạch/lập phiên mới;không mở PuTTY đồng thời COM3.
Nếu đổi fixture,thêm --input <file_PCM_trên_PC_trùng_file_SD> cho đúng reference.
Tiếp theo:stream file>2,097,152 mẫu,biên EOF trên board,so WAV PC,kiểm hopping V3/SG.
Chưa cần bit mới cho regression firmware này;chỉ xét RTL/IP nếu phát hiện nguyên nhân ở phần cứng.

## Checkpoint
archive/validated_runs/streaming_hardening_20261118.zip và .sha256.
Gồm bản sửa/test,build info,bundle cuối,receipt lỗi/session,fast-test log và hash từng entry.
Không chứa khóa phiên hoặc dump RAM;chưa đánh dấu board audio PASS.
