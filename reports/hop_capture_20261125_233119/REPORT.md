# Capture hopping V3 quanh rekey trên ZC702 — 25/11/2026

Kết quả: BOARD_CAPTURE_CAMPAIGN_PASS. Đã capture thực tế hai miền clock và metadata epoch/slot.
Bit dùng:046b2ea1632202718acf1f06eee7cac03d1f332323aeab10f9fb0cc2c06ff42d.
Hardware Manager nhận probe metadata64-bit;LTX dùng capture được xuất từ implemented design hiện có.
Không chạy synthesis/implementation hoặc đo lại timing trong lượt này;không đi qua DAC/LO.

## Hai lượt vật lý riêng

| Đại lượng | Fixture công khai | Firmware vận hành |
|---|---:|---:|
| Phiên | Public master a0..bf,ID mới từ RNG | ML-KEM thật,KEM_CALLS=1 |
| Sự kiện source/destination |1024/1024|1024/1024|
| Kênh xuất hiện |64|64|
| Epoch đọc trực tiếp từ probe2 |1,2,3,4|1,2,3,4|
| Target/observed slot rekey |54/54,70/70,86/86|65/65,81/81,97/97|
| ARM/SWITCH busy tại mỗi rekey |3/3|3/3|
| Source dwell ổn định |200.000 chu kỳ|200.000 chu kỳ|
| Variation CDC tương đối lớn nhất |0 chu kỳ đích|0 chu kỳ đích|
| Khung xác thực / lỗi MAC |39.040 /0|39.040 /0|
| Mẫu / block audio |1.248.533 /305|1.248.533 /305|
| Output CRC32 |8c2eec53|8c2eec53|
| Worker elapsed us |2.862.665|2.839.723|
| WAV hoàn tất |AR0108.WAV|AR0110.WAV|

Mode kiểm thử danh định:64 kênh IF10–30MHz,FTW28-bit,source20MHz/destination200MHz.
200.000 cycle nguồn tương ứng100 hop/s theo clock cấu hình;không phải tốc độ dữ liệu BPSK.
Mỗi capture trải từ event0 đến1023,span10,23s theo timestamp/clock danh định.
DMA worker chỉ chạy khoảng2,84–2,86s;capture còn tiếp sau DMA,không gọi toàn bộ cửa sổ là in-flight.
Ba điểm rekey có UART busy3/3 và metadata epoch/slot khớp capture,tạo bằng chứng rekey in-flight.
Timestamp hai miền có gốc riêng;variation0 không có nghĩa độ trễ CDC bằng0ns.

## Đối chiếu đã thực hiện

1. Fixture công khai:HKDF/AES-128 PRF độc lập so1024 hop,kênh->FTW/CDC và dwell PASS.
2. Cả hai lượt:đọc trực tiếp64-bit `{epoch32,slot32}` từ ILA,so với lịch rekey UART;
   kiểm đủ counter/slot0..1023,không thiếu/lặp trong cửa sổ.
3. Phiên KEM thật:kiểm chuỗi hop quan sát->FTW,CDC và dwell;không xuất khóa hoặc tính lại PRF bí mật trên PC.
4. DDS số ở fixture:1024 mẫu,FTW19813092,tần số danh định14.761.903,882Hz;
   normalized sine-fit error0,00050719,không phải độ chính xác tần số RF/đo DAC.
5. Raw UART/capture đã được đọc và đối chiếu lại trước khi chốt summary.json.

## Trạng thái cuối và dữ liệu

- Sau fixture,nạp lại firmware vận hành:baseline AR0109.WAV PASS.
- Sau phiên KEM,nạp lại baseline trên cùng bit:AR0111.WAV PASS,quiesced=true,CRC8c2eec53.
- COM3 mở/đóng lại độc quyền được;không còn tiến trình nạp/capture do agent chạy.
- SD vẫn ở kit,input gốc giữ nguyên;WAV mới chưa chép về PC để so từng mẫu.
- Đây là loopback một kit;không chứng minh peer độc lập,audio live hoặc RF.

File chính:
- `summary.json`:đối chiếu lại,số liệu,hash và receipt phục hồi.
- `metrics.csv`:bảng số liệu hai lượt.
- `src.csv`, `dst.csv`, `dds_1.csv`:capture fixture;`operational/src.csv`, `operational/dst.csv`:phiên thật.
- `result.json`, `operational/result.json`:kết quả từng runner.
- `operational_epoch_ftw.png` và `.pdf`:biểu đồ128 event đầu của phiên thật.
- `actual_run.ltx`:probe dùng khi capture;`hardware_current_state.txt`:nhận diện ILA64-bit trên board.

## Ý nghĩa và bước tiếp theo

Đã đóng mốc hồi quy hopping V3/SG quanh rekey trong phạm vi mode đã đo.
Đây là bằng chứng tích hợp và tính đúng;chưa phải số liệu so sánh với bài báo.
Bước tiếp theo là dựng lõi BPSK/DDS đối chứng đã chọn và đo cùng clock/phần cứng/ranh giới thành phần.
