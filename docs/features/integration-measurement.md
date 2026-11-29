# Đo tích hợp PRF/rekey: phạm vi và bằng chứng

Nguồn hiện tại:`reports/integration_pilot_20261126/`;không sửa RTL/firmware trong pilot.
Bundle:`reports/new_image_board_20261125_231625/manifest.json`;bit046b2e…,clock20/200MHz danh định.
Các file sở hữu trong hồ sơ pilot:`protocol.json`,`test_replay.py`,`replay.py`,`collect.py`.
Runner vận hành dùng lại:`scripts/run_streaming_hardened.py`;mỗi lượt nạp/tạo phiên KEM mới.

## Hai cấu hình pilot

- S1:PRF có khóa hoạt động,mã hóa/xác thực audio,không rekey trong lượt.
- S2:giống S1,thêm3rekey in-flight;epoch2/3/4,target cách nhau16slot.
- Không có nút bypass/trace replay PRF trong V3 đã khảo sát;S1/S2 không đo riêng chi phí PRF.
- Giữ input PCM16 mono48kHz,1248533mẫu;hop100Hz danh định,64kênh trong IF10–30MHz.
- Lịch3cặp khóa trước:B/R,R/B,B/R;thêm baseline phục hồi không tính vào phân tích.

## Chỉ tiêu và điều kiện chấp nhận

Worker elapsed_us không gồm KEM và hoàn tất publishfile;không gọi là độ trễ audio.
max_gap_us là cực đại khoảng worker quan sát RX reap,không phải dropout đã đo.
Lưu KEM/KDF,các target/observed slot và wait_us,rekeybusy,CRC,số mẫu/block/frame,MAC,sequence,WAV.
Mỗi lượt phải39040khung,MAC0,CRC8c2eec53,samples1248533,slot_error0..1,busy3và quiesced.
Checker độc lập phân tích raw UART so receipt;test chèn lỗi trước khi chạy kit.
Dừng ở lỗi đầu,giữ mọi attempt,không tự retry;không reset nếu chưa xác nhận quiescence/files closed.
Chưa coi CRC trên board là so WAV từng mẫu trên PC;giữ SD trong kit đến khi board dừng sạch.

## Kết quả cũ có thể dùng

`reports/integration_measurement_20261119_resume/analysis_all.json` xác nhận60lượt thành công/30cặp,
chia2cohort với1lỗi mount giữ riêng;`REPORT.md` và PC WAV comparison xác nhận đối soát mẫu.
Bit cũac8277b… khác bit hiện tại046b2e…;không gộp dữ liệu như cùng một cấu hình.
Pilot mới chỉ là kiểm lại trên bit mới,không tự thay chiến dịch30cặp cũ bằng3cặp.

## Đã hoàn tất pilot và đối soát PC26/11
3cặp PASS,9rekey đúng target(slot_error0),MAC0;baseline cuối AR0120 PASS,quiesced=true,COM3 đã nhả.
Median worker baseline2845543us,rekey2839781us;delta theo cặp−8179/−5644/+6us;n3 chỉ mô tả,không suy rekey làm nhanh hơn.
7WAV AR0114–AR0120 đã backup/so mẫu PC:1248533mẫu/tệp,0sai;9WAV AR0105–AR0113 cũng đã kiểm và0sai.
SD ở PC,không sửa dữ liệu/filesystem;baseline trên kit đã dừng sạch trước khi tháo thẻ.
PRF AES hop_core in-situ2227LUT/1693FF/0BRAM/0DSP;bit project khớp046b2e… trước khi đếm.
Số tài nguyên chỉ bao engineAES PRF,không bao timer/scheduler/CDC/KDF;không phải delta bật/tắtPRF.
S0bypass/trace chưa có;chưa đo được throughput hoặc điện năng tăng riêng doPRF.Không cần thêm thuật toán/RF để chốt báo cáo số hiện có.
Hồ sơ:`REPORT.md`,`analysis.json`,`pc_wav_comparison.json`,`earlier_pc_wav_comparison.json`,`prf_resource_counts.tsv`.

## Bản thảo paper26/11
File tổng hợpMD đã biên tập theo cấu trúc abstract/method/results/discussion;3hình SVG đen trắng ở `reports/integration_pilot_20261126/figures/`.
Flow rekey dùng target=s0+16j,không giả định target là bội16 từslot0;RX promote chỉ sau xác thực,PS kiểm cảTX/RX.
`figures/verify_paper.py` đối chiếu số với nguồn máy đọc,link/SVG và hash71file dữ liệu đã chốt;không thay raw evidence.
P10/W10 đã đo board32768cặp/8capture,0bit sai so từng mô hình;chi tiết tại `reports/dds_matched_board_20261126/REPORT.md`. 0PCM mismatch được định nghĩa so model codec/FIR,không so PCM nguồn như codec lossless.
