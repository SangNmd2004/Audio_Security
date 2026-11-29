# Sửa timing observer SG — 19/11/2026

- Project: `D:/PVHop/pvhop.xpr`; baseline triển khai trên board được giữ nguyên.
- Trước sửa: WNS −0,337313ns, TNS −1,803357ns; 10 setup path xấu nhất là XSDB/readback bên trong ILA.
- Tối ưu vật lý đơn thuần còn WNS −0,199ns, chưa đạt.
- XDC cũ khai báo Debug Hub 300MHz/divider tắt; đường XSDB thực chịu clock 200MHz.
- Đã sửa ba dòng XDC của PVHop: input đúng 200MHz, bật MMCM divider 100MHz, kết nối PS7 FCLK_CLK1 đã kiểm bằng API.
- Kiểm netlist: 85 thanh ghi địa chỉ XSDB dùng clock chia thực 10ns; clock xử lý/lấy mẫu vẫn 20/200MHz.
- Sau route/tối ưu: WNS +0,048ns, WHS +0,012ns, WPWS +1,100ns; TNS/THS/TPWS = 0.
- DRC: 0 Error, 0 Critical Warning; bitstream và LTX xuất thành công từ checkpoint cùng thiết kế.
- Phạm vi: các đường được ràng buộc. Vẫn ghi nhận no_clock96, internal-unconstrained192, 1 input/17 output thiếu delay; không thêm false-path để che chúng.

## File đã chốt

Trong `debughub100_trial/`:

- `pvhop_debughub100_routed.dcp`: checkpoint đã sửa và kiểm timing.
- `pvhop_debughub100.bit`, `pvhop_debughub100.ltx`: bộ bit/probe mới khớp cùng checkpoint.
- `verified_timing.rpt`, `verified_drc.rpt`, `final_utilization.rpt`: báo cáo kiểm chứng.
- `export_status.txt`: dấu hoàn tất `VERIFIED_TIMING_DRC_BITSTREAM_PASS`.

`observer_result.json` chứa thông số, đường dẫn và SHA256. `diagnosis.json` giữ diễn biến các phương án.
XDC trước sửa được sao lưu tại `debughub20_trial/original_dac3171_constraints.xdc.snapshot`.

## Xem trong Vivado

`impl_1` cũ giữ kết quả trước sửa. Chưa reset/rebuild run đó; bản sửa đã chạy riêng để giữ bằng chứng cũ.
Để xem checkpoint mới, lưu các chỉnh sửa GUI nếu có, đóng project hiện tại, rồi nhập Tcl:

```tcl
open_checkpoint {D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119/debughub100_trial/pvhop_debughub100_routed.dcp}
report_timing_summary
```

## Kiểm bằng PowerShell

```powershell
Get-Content 'D:\XilinxProjects\project_3\reports\timing_diagnosis_20261119\debughub100_trial\export_status.txt' -Tail 3
```

## Handoff

- Các job implementation/export do agent chạy đã hoàn tất; chưa nạp board, chưa xuất XSA mới.
- Bước board tiếp theo: xuất XSA/bundle khớp, chạy baseline/rekey rồi capture hopping V3/SG.
- Chưa cần thao tác SD cho bước sửa timing này.
- Observer đã sửa: LUT27670/53200, FF37319/106400, BRAM29,5/140, DSP31/220, BUFG4/32, MMCM1/4.
- Chênh với baseline gồm instrumentation và khác biệt tối ưu; không diễn giải thành tài nguyên riêng của AES/KEM.
- Báo cáo tổng hợp Word/Markdown/CSV: `../system_summary_20261119/`.