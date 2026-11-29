# Nạp và kiểm tra bản XSA mới — 25/11/2026

Kết quả: NEW_IMAGE_BOARD_REGRESSION_PASS;raw UART đã đối chiếu lại,COM3 đã nhả/mở lại được.
Nạp bit trích từ XSA D:/PVHop/design_1_wrapper.xsa do user vừa ghi đè.
SHA256 bit:046b2ea1632202718acf1f06eee7cac03d1f332323aeab10f9fb0cc2c06ff42d.
Giữ bản sao XSA/bit/ps7_init/ELF và manifest riêng;không sửa baseline/checkpoint cũ.

## Các lượt vật lý mới

| Lượt | Kết quả | File SD | Worker us | Lỗi MAC |
|---|---|---|---:|---:|
| Baseline bản mới | PASS | AR0105.WAV |2841475|0|
| 3 rekey bản mới | PASS | AR0106.WAV |2841607|0|
| Lệch rekey chủ động | NEGATIVE_CONTROL_PASS | Không có COMPLETE trong UART |—|72|
| Baseline phục hồi trên bản mới | PASS | AR0107.WAV |3685326|0|

Mỗi lượt thành công:1.248.533 mẫu PCM16 mono,metadata48kHz,305 block,39.040 khung,
sequence cuối39039,CRC nguồn91b24bc7,CRC đầu ra8c2eec53 khớp mô hình codec/FIR độc lập.
Rekey ở target/observed65/65,81/81,97/97;epoch2/3/4;ARM và SWITCH đều busy3.
Mỗi lần nạp lập phiên KEM mới đúng1 lần;không dùng lại phiên sau reset.
Negative control:phase4,auth_err72,quiesced1,files_closed1,không STREAM_V1 COMPLETE.
Trạng thái cuối:bit mới ở chế độ baseline đã hoàn tất,board_quiesced=true,crypto idle.

## Triển khai

- Dùng firmware hardened đã PASS;runtime kiểm SEC3/ADPCM IDs và DMA SG trước chạy.
- Memory ranges firmware-visible của XSA mới trùng baseline;runner kiểm SG=1,
  StsCntrlStrm=0,SG length26 và bit nhúng XSA khớp file thực nạp.
- Theo yêu cầu user:không lặp kiểm export/LTX/timing;không gán timing baseline cũ cho bản mới.
- Không thay input SD;chỉ thêm ba WAV mới trong ba lượt thành công.
- Giữ SD trong kit;chưa cần chuyển thẻ trong lượt này.

## Giới hạn

- Đây là một kit,loopback số và replay file;không đi qua DAC/LO/RF,không chứng minh audio live.
- Hiện là CRC đọc lại trên board so mô hình;WAV mới chưa chép PC để so từng mẫu.
- Không có capture ILA epoch/slot/FTW trong lượt này;chưa đóng gate quan sát hopping V3.
- Thời gian worker không phải độ trễ audio;baseline phục hồi3,685s giữ nguyên trong số liệu,
  không loại bỏ hoặc suy nguyên nhân từ một lượt.
- Không kiểm thư mục SD độc lập cho negative control;chỉ xác nhận không COMPLETE và đã đóng/quiesce.

## Tái lập/tra cứu

- `manifest.json`:artifact và hash,cùng XSA/bit/ELF đã dùng.
- `summary.json`:receipt nguồn,hash UART/programmer và phạm vi kết luận.
- `runs.csv`:số liệu4 lượt.
- `python reports/new_image_board_20261125_231625/verify_board_runs.py`:đối chiếu lại raw UART,
  frame/seq/rekey/epoch/CRC,bit hash và mở/đóng COM3;không chạy board lại.

Bước tiếp theo:arm ILA trước phiên mới,capture quanh rekey rồi đối chiếu epoch/slot/index/FTW.
