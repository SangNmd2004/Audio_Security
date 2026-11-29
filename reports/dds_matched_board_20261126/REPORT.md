# DDS cùng độ rộng P10/W10 — số liệu phần cứng đã chốt

Ngày26/11/2026. Trạng thái: **BOARD_MATCHED_DDS_DIGITAL_PASS**;8CSV đã phân tích lại và PASS.
Không tạo biểu đồ dữ liệu mới trong giai đoạn thu thập này.

## Phạm vi và điều kiện

- FPGA xc7z020clg484-1;clock200MHz danh định;hai lõi cùng inputTW10 vàSEL=0.
- Paper giữ nguyên RTL/ROM tái dựng;DDS IP chuẩn hóaP10/W10,Noise_Shaping=None,Amplitude=Full_Range,Latency=Auto3.
- Paper unsigned offset-binary,IP signed;phase-output/valid/pipeline và rounding vẫn khác nhau,dù cùngP/W.
- ILA Native64/64/1bit;inputpipeline1stage áp dụng đồng đều.Timing/resource lấy đúng run đã tạo bit nạp.
- 8cửa sổ×4096cặp=32768cặp/65536mẫu scalar;hai sweep và ba tone lặp2lần.
- Trigger và lịch capture khóa trước ở `capture_protocol.json`;không bỏ mẫu hoặc dò lại alignment sau đo.

## Độ đúng và phổ số

| Chỉ tiêu | Kết quả |
|---|---:|
| Cặp đầu ra |32768|
| Paper so mô hình tái dựng |0bit sai|
| Phase IP so lịch đầu vào,lag1tag |0sai|
| Mẫu IP so mô hình vendor thật |0bit sai|
| TW trong mỗi sweep |1024|
| RMS IP,sweep theo phase cố định |0.00226756|
| RMS IP,tone theo phase cố định |0.00224579|

Golden vendor gồm1024phase,trích từsimulation IP thật;mọi lần xuất hiện của mỗi phase đều nhất quán.Không dùng ROM lý tưởng khác để gọi IP là bit-exact.
RMS là sai số đối với sine fit gain/DC theo phase đã khóa,không phải SNR hoặc sai số audio.Lag1tag không được thay trực tiếp cho configLatency3 hoặc độ trễ toàn hệ thống.

| TW10 | Tần số danh định MHz | Paper SFDR dBc | IP chuẩn hóa SFDR dBc |
|---|---:|---:|---:|
|53|10.3515625|76.6419|75.5330|
|73|14.2578125|76.6419|75.5330|
|151|29.4921875|76.6419|75.5330|

Mỗi tone FFT coherent4096mẫu,loạiDC;hai lần lặp cho cùng giá trị dofixture xác định trước.Số liệu trước DAC/LO,không phải SFDR RF hoặc bảo đảm cho mọiTW.
IP thấp hơn paper1.1089dB trong các tone đã thử;không suy paper/tác giả tốt hơn toàn diện vì signedness/biên độ/lookup/rounding vẫn khác.

## Tài nguyên và thống kê run

| Hierarchy | LUT | FF | RAMB18 | DSP |
|---|---:|---:|---:|---:|
| Paper |11|10|1|0|
| DDS IP chuẩn hóa |11|43|1|0|

1RAMB18=0.5BRAMtile.Đây là đếm in-situ,không bao ILA/harness/clock chung.IP có phase-output/valid/pipeline được tính trong scope;chưa tách nguyên nhân33FF tăng bằng một ablation riêng.
Existing runmetadata:WNS+0.230007ns,WHS+0.019581ns,TNS/THS/TPWS0;không launch STA mới.Không suy Fmax từ slack này hoặc xem đây là kiểm timing coverage độc lập.

## Dữ liệu dùng để tạo biểu đồ

- `result.json`:receipt nguyên gốc,capture và baseline phục hồi.
- `raw_replay.json`:kiểm lại8CSV;mỗi mẫu vẫn được kiểm,không trim.
- `comparison_resources.csv`:3cấu hình hardware,paper10/10,IPchuẩn hóa10/10,IPproduction28/12.
- `comparison_tones.csv`:mọi tone có capture thật,kèm sốFFT,run và nguồnCSV.Không điền số mô phỏng vào ô phần cứng chưa đo.
- `resource_counts.tsv`,`existing_run_statistics.tsv`:primitive và runstats từproject.
- `ip_golden.json`,`capture_protocol.json`:golden thật và hợp đồng đo trước thử.

TạiTW73,bộ cũ28/12 cóSFDR90.2174dBc,66LUT/202FF/0.5BRAM;không gán mức đó cho biến thể10/10.Dữ liệu của hai fixture được giữ riêng và gắn nguồn trongCSV.

## Phục hồi và giới hạn

Đã nạp lại production bundle046b2e… và chạy baseline phiênKEM mới:BOARD_STREAMING_PASS,MAC0,CRC8c2eec53,quiesced=true.
WAV mới:`0:/AR0121.WAV`;COM3 đã mở lại và nhả,SD ởkit sau khi user xác nhận.
WAV phục hồi AR0121 mới kiểm readbackCRC/model,chưa chépPC để so mẫu;không tính nó vào16WAV đã kiểmPC trước đó.Điều này không thay kết quả captureDDS độc lập vớiSD.
Bit fixture:c93dddce4187fd02503a2f784f75a53a97a8019a7e6ced83f0ceb0f486992da2;bit nhúngXSA đã so khớp file nạp.
Bộ số liệu DDS đã đủ để tạo biểu đồ phổ/tài nguyên;chưa có RF,điện năng hoặc bitrate/audio-live mới.
