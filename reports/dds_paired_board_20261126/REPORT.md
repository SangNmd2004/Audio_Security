# Đo đồng thời hai DDS trên ZC702 — 26/11/2026

**Kết quả: BOARD_PAIRED_DDS_DIGITAL_PASS.**
Đã có phép so sánh thành phần trên phần cứng,với cùng đầu vào và cùng clock.

## Điều kiện đo

- FPGA xc7z020clg484-1,PSFCLK1=200MHz danh định,cả hai DDS nằm trong cùng bitstream.
- Lõi tái dựng [Beritelli và cs.](https://ceur-ws.org/Vol-3118/p06.pdf):pha10bit,ROM1024×10bit,giữSEL=0.
- DDS hệ thống:IP thật,pha28bit,mẫu hữu ích12bit trên bus16bit,giữ cấu hình đã mô phỏng/đối chiếu từ project.
- Cùng lịch TW;TW28=TW10<<18 nên hai lõi có cùng tần số danh định trên lưới chung.
- Không có serializer,RRC/CIC,mã hóa hoặc DAC/LO trong phép so thành phần này.
- Live ILA đã xác nhận probe64/64/1bit;hai record dữ liệu được capture cùng clock.
- Có2cửa sổ sweep và2dense,mỗi cửa sổ4096cặp;không loại bản ghi hoặc bỏ mẫu đầu.

## Kết quả capture phần cứng

| Chỉ tiêu | Kết quả |
|---|---:|
| Cặp đầu ra đồng thời |16.384|
| Tổng mẫu scalar của hai lõi |32.768|
| Paper:so từng bit với mô hình ROM/pha |0sai|
| DDS:so phase28bit với lịch TW |0sai|
| Độ phủ mỗi cửa sổ sweep |1.024TW|
| Độ lệch DDS so phase lý thuyết |7tag,đúng kết quả mô phỏng đã khóa|
| RMS DDS chuẩn hóa:sweep |0,000539758|
| RMS DDS chuẩn hóa:dense |0,000562938|
| Gain sine DDS fit:dense |2045,9915|

Paper kiểm bit-exact theo mô hình tái dựng;DDS sine kiểm pha chính xác và sai số waveform/gain/DC trong tolerance đã test.
Không gọi DDS sine là bit-exact với một ROM lý tưởng khác IP.
Chuyển cửa sổ sweep có khoảng dừng khi fixture đi vào chế độ tone cố định;checker kiểm đúng lịch đó,kể cả wrap counter.
7tag nghĩa là output gắn n được so với phase(n−7);không gọi đây là độ trễ audio hoặc thay trực tiếp configLatency9 của IP bằng7.

## So sánh tài nguyên trong cùng thiết kế đã route

| Phạm vi lõi | LUT | FF | RAMB18 | DSP |
|---|---:|---:|---:|---:|
| Paper tái dựng |11|10|1|0|
| DDS hệ thống |66|202|1|0|

1RAMB18=0,5BRAM tile.Tăng55LUT và192FF;BRAM/DSP của hai hierarchy này bằng nhau.
Các số lấy bằng API netlist theo hierarchy lõi trong cùng routed run;không cộng PS,clock chung,harness hoặc ILA.
Đây là số in-situ sau tối ưu,không phải hai phép OOC độc lập;logic dùng chung ngoài hierarchy không được gán tùy ý cho một lõi.
Số13LUT/31FF trong bài gốc có điều kiện tool/pipeline/IO chưa đủ rõ,không dùng làm mẫu số để tuyên bố cải tiến.

## Phổ số từ dữ liệu ILA thực

TW10=73,tần số danh định14,2578125MHz;FFT coherent4096mẫu,carrierbin292,loại thành phần DC khi tính SFDR.

| Chỉ tiêu | Paper tái dựng | DDS hệ thống |
|---|---:|---:|
| SFDR số:dense_a |76,642dBc|90,217dBc|
| SFDR số:dense_b |76,642dBc|90,217dBc|

Chênh lệch13,575dB trong ca này.Hai cửa sổ là phép lặp stimulus xác định trước,không phải hai mẫu thử ngẫu nhiên độc lập.
Hình phổ:[board_digital_spectrum.png](board_digital_spectrum.png),[bản PDF](board_digital_spectrum.pdf).
Đây là phổ mẫu số đo trên kit,trước DAC/LO;không phải SFDR RF,BER hoặc kết quả chống nhiễu.
Chưa khẳng định mức chênh này cho mọiTW;SFDR cũng không đồng nghĩa với sai số RMS hoặc SNR.

## Nhận xét có thể dùng trong đồ án

Lõi bài báo nhẹ hơn.DDS hệ thống cung cấp pha rộng hơn và ít spur số hơn ở ca đo này,đổi lại dùng nhiều LUT/FF và có thêm pipeline.
Độ rộng pha28/10bit và biên độ12/10bit khác nhau nên đây là đánh đổi cấu hình thực tế,chưa tách riêng tác động kiến trúc khỏi tác động độ rộng.
Độ phân giải tần số tính theo clock danh định:195312,5Hz với10bit và0,745058Hz với28bit;không phải số đo độ chính xác oscillator.
DDS Compiler là IP đã có,không phải thuật toán DDS mới do đồ án phát minh.
Đóng góp hiện có là tái dựng có giả thiết minh bạch,bộ đo cùng điều kiện và định lượng đánh đổi.Phần tích hợp bảo mật/rekey cần bảng chi phí riêng.

## Trạng thái cuối và hồ sơ

Bit fixture SHA256:44a697129315d1be926f185ee192fc35fda2f727ad6e5e8e2986bc68261c2701.
Đã xuất bit/LTX/XSA từ cùng run và so bit nhúng XSA khớp file nạp.
Theo yêu cầu trước của user,không lặp timing/DRC;không có số slack mới được agent xác minh trong lượt này.
`result.json` giữ toàn bộ4capture metrics và receipt phục hồi;`summary.json` là tóm tắt;`resource_counts.tsv` là đếm netlist.
CSV gốc:`sweep_a.csv`,`dense_a.csv`,`sweep_b.csv`,`dense_b.csv`;giữ nguyên để kiểm lại.

Đã nạp lại bundle vận hành và chạy baseline bằng phiên KEM mới:

- BOARD_STREAMING_PASS,1.248.533mẫu PCM,39.040khung xác thực,MAC0,CRC8c2eec53.
- WAV mới:`0:/AR0113.WAV`;input SD không thay đổi.
- Receipt:`build/security/rekey_v3_board_runs/hardened_20261126_110735_1f31a8e0/result.json`.
- Board quiesced=true,COM3 đã mở lại và nhả;không để fixture thay hệ thống vận hành.

WAV mới chưa chép PC để so từng mẫu;baseline hiện dựa trên readbackCRC so mô hình.
Bước tiếp:chốt bảng chi phí tích hợp PRF/rekey và chiến dịch đo hệ thống;biến thể cùng độ rộng chỉ mở nếu cần kết luận riêng về kiến trúc.
