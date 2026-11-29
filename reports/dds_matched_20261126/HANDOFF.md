# Đối chứng DDS cùng độ rộng — bàn giao build

Project: `D:/FHMatch_20261126/fhmatch.xpr`. Không thay project production hoặc nạp kit trong lượt chuẩn bị.
Hai lõi có pha10bit/mẫu10bit,cùngTW và200MHz danh định,SEL0. Đây là biến thể DDS-IP chuẩn hóa,không phải DDS production28/12bit.

## Kiểm thử đã hoàn tất

- Model fixture:1048576clock,một chu kỳ đầy đủ và wrap32bit,PASS.
- Mô phỏng với IP DDS Compiler thật:599934mẫu,1024TW,paper0sai,DDS phase0sai.
- ConfigLatency3;output gắn tag n so phase(n−1).Không gọi lag1tag là độ trễ toàn liên kết.
- Gain DDS510.033,DC0.00211,RMS chuẩn hóa0.00225903;đạt tolerance0.006 đã chốt trước khi mô phỏng.

| TW | Tần số danh định Hz | Paper SFDR dBc | IP chuẩn hóa SFDR dBc |
|---|---:|---:|---:|
|53|10351562,5|76,6419|75,5330|
|73|14257812,5|76,6419|75,5330|
|151|29492187,5|76,6419|75,5330|

FFT coherent16384mẫu/tone,chưa có kết quả capture phần cứng hoặc resource/timing của biến thể mới.
Paper unsigned offset-binary,IP signed Full_Range;gain/rounding/ROM mapping có thể khác dù cùngP/W.Không ép bit-exact giữa hai kiến trúc hoặc kết luận paper/tác giả tốt hơn toàn diện.
Kết quả P28/W12 trước đó là phép so cấu hình thực tế;không gán mức90,22dBc cho mọi DDS10bit hoặc chỉ cho kiến trúc.

## User tự build

Mở project trên rồi chạy Tcl Console:

```tcl
source {D:/XilinxProjects/project_3/research/dds_matched/build_manually.tcl}
```

Script chạy synth rồi implementation/bitstream,jobs1/maxThreads1,strategy Performance_ExplorePostRoutePhysOpt.
Sau khi bit hoàn tất:mới xuất cùng bit/LTX/XSA,nạp fixture,capture3tone và sweep,đếm resource riêng từng lõi;phục hồi baseline nếu có nạp kit.
Fixture không dùng SD;SD hiện ở PC theo ghi nhận trước. Không có nhu cầu dựng thêm bài báo hoặc đi qua DAC/LO cho phép so này.

Nguồn/điều kiện:`contract.json`,`matched_ip_configuration.tsv`,`board_configuration.tsv`,`simulation_result.json`.
RTL/test/script nằm ở `research/dds_matched/`;lõi paper gốc dự án giữ tại `research/paper_bpsk/beritelli_bpsk.v`.
