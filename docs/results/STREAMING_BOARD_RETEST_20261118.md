# Streaming hardening — board retest và điểm dừng18/11/2026

User yêu cầu lưu công việc,dừng chạy test để giải phóng tài nguyên máy,sau đó mới tiếp tục.
Không tự đóng IDE/máy ảo,không xóa file hệ thống hoặc thay pagefile.

## Bundle và trạng thái
build/security/streaming_hardened_deploy_20261118_171742/manifest.json.
Pointer:build/security/hardened_latest.json. Bit SG/BSP giữ nguyên;chỉ thay firmware C.
Không generate bitstream mới hoặc thay wire/KDF/nonce/clock20/200.
Thẻ sau cắm lại kit đã mount được;chưa chốt nguyên nhân FR_NOT_READY trước đó.
VolumeDirty trên PC không được coi là nguyên nhân đã chứng minh của lỗi mount trên kit.

## Board đã PASS
| Lượt | Baseline | 3 rekey |
|---|---|---|
| Run ID |hardened_20261118_175243_986e1b65|hardened_20261118_175310_dceec30b|
| File SD |AR0026.WAV|AR0027.WAV|
| Mẫu/rate |1,248,533/48kHz|1,248,533/48kHz|
| Block/frame/last_seq |305/39040/39039|305/39040/39039|
| MAC errors |0|0|
| Output CRC/model CRC |8c2eec53/8c2eec53|8c2eec53/8c2eec53|
| Rekey |0|3;slot37/53/69,epoch2/3/4|
| ARM/SWITCH busy |không áp dụng|3/3 cho cả ba lần|
| Elapsed us |2842276|2841259|

Hai result.json đều BOARD_STREAMING_PASS,board_quiesced=true,KEM1.
Receipts ở build/security/rekey_v3_board_runs/<Run ID>/ gồm UART/program/result.
CRC readback board khớp model độc lập;AR0026/27 chưa chép về PC để so từng mẫu.
WAV cũ AR0023/24 đã so PC0 mẫu lệch trong đợt kiểm tra thẻ,không thay phép thử WAV mới.

## Phép thử MAC sai chưa hoàn thành
- Run hardened_20261118_175335_c2088010:timeout trước UART prompt;UART/program rỗng.
- Chưa gửi X,chưa kích hoạt negative control,không gọi đây là lỗi MAC của FPGA.
- Kiểm XSCT riêng báo The system cannot execute the specified program.
- Application Event có rdi_xsct.exe/ucrtbase.dll,exception0xc0000409.
- Lần thử sau bị MemoryError trong preflight đọc XSA,trước mở COM/JTAG.
- Còn khoảng123MB trên C:,virtual free khoảng781240KiB khi lấy mẫu.
  Có bằng chứng thiếu tài nguyên và tool crash;chưa kết luận root cause duy nhất của XSCT.
- Đã thử TEMP/TMP riêng trên D:;chưa đủ để khắc phục tool. Không sửa cài đặt Xilinx.

## Tiếp tục khi user yêu cầu
1. Lưu công việc,đóng bớt ứng dụng và giải phóng dung lượng C:;kiểm lại tài nguyên/XSCT.
2. Xác nhận thẻ ở kit,COM3 rảnh,JTAG có target;không reset khi SD đang ghi.
3. Giữ nguyên bundle đã PASS;chỉ chạy negative control còn thiếu:

```powershell
$b=(Get-Content build/security/hardened_latest.json | ConvertFrom-Json).manifest
python scripts/run_streaming_hardened.py --bundle $b --negative-control
```

4. Sau đó lấy AR0026/27 về PC,so model từng mẫu và baseline=rekey.
5. Fixture đã chuẩn bị trên PC,chưa ghi vào thẻ:
   build/security/streaming_next_fixtures_20261118/fixtures.json.
   File lớn2,497,066 mẫu và5 EOF fixtures4068/4095/4096/4097/8192 mẫu.
   Sao lưu input gốc trước đổi fixture;runner --input trỏ bản PC khớp thẻ.
6. Hopping V3/SG quanh rekey còn mở;không suy từ audio PASS thành hop/RF PASS.

## Checkpoint
archive/validated_runs/streaming_board_retest_20261118.zip + .sha256.
Gồm receipts mới,source sửa,report/backlog và manifest nguồn;
artifact bit/XSA/ELF đầy đủ đã nằm trong streaming_hardening_20261118.zip,
SHA256526ccaf856f429d256f7d8f8af0f4ebe3682accb5d3ec406b0b8c12b569c33d7.
Không sửa checkpoint cha;không lưu khóa phiên hoặc dump RAM.
