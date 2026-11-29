# Thu thập DDS matched-width — đã hoàn tất

**Cập nhật cuối:** user xác nhận SD về kit; campaign đã PASS đủ8capture/32768cặp,khôi phục baseline AR0121 và nhả COM3. Nội dung chuẩn bị bên dưới là lịch sử trước đo,không chạy lại theo hướng dẫn cũ. Trạng thái và kết quả hiện hành xem [REPORT.md](REPORT.md),`summary.json`,`raw_replay.json`,`pending_state.json`.

User báo bitstream đã hoàn tất.Project `D:/FHMatch_20261126/fhmatch.xpr`,topmatched_eq_wrapper.
Đã export cùng-run `bench.bit`,`bench.ltx`,`bench.xsa`;resource và thống kê có sẵn được lưu,không launchsynth/impl hoặc tính lại STA.

| Scope | LUT | FF | RAMB18 | DSP |
|---|---:|---:|---:|---:|
| Paper tái dựng |11|10|1|0|
| DDS chuẩn hóaP10/W10 |11|43|1|0|

1RAMB18=0.5BRAMtile.Khác biệt phase-output/valid/pipeline và biểu diễn số vẫn phải công bố khi so.
Existing runstats:WNS+0.230007ns,WHS+0.019581ns,TNS/THS/TPWS0;đây là metadata của run đã có,không phải lần kiểm timing độc lập mới.

## Công cụ đã chuẩn bị và kiểm thử

- `capture_protocol.json`:khóa8cửa sổ,4096cặp/cửa sổ,total32768cặp;3tone53/73/151 và sweep.
- `ip_golden.json`:1024giá trị mẫu theo phase lấy từsimulation DDS thật;mọi lần xuất hiện của mỗi phase đều nhất quán.
- `research/dds_matched/test_capture.py`:PASS4mode và8loại lỗi chủ động,kể cả1bit mẫu IP sai,wrap/gap.
- `capture_board.tcl`:trigger/capture khớp mode/cycle;không bỏ mẫu đầu hoặc tìm lại alignment để che lỗi.
- `run_board.py`:kiểm source/hash/bit-XSA,nạp,capture8cửa sổ,chấm vàfinally phục hồi productionbaseline.

## Điểm chờ hiện tại

Lần gần nhất SD ởPC;đã gửi yêu cầu user Eject và cắm lại kit để chạy baseline phục hồi.
Chưa có xác nhận thẻ đã vềkit nên chưa chạyprogramming/capture;không suy từ việc PC không thấy ổ là thẻ đã ởkit.
Chỉ chạy sau xác nhận:

```powershell
Set-Location D:/XilinxProjects/project_3
python research/dds_matched/run_board.py
```

Sau PASS:kiểm raw/receipt,đóng góiCSV+resource+runstats+hash,đánh dấu số đo board và giới hạn rồi mới tạo biểu đồ.
Không sửa bản thảo paper thành đã có matched-board result khi chưa capture.Không ghi đè dữ liệuDDS/PCM đã chốt trước đó.
