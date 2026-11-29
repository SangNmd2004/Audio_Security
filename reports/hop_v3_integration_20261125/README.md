# Tích hợp quan sát trực tiếp — 25/11/2026

RTL chính đã thêm output epoch/slot của đúng phép PRF vừa hoàn tất.
Observer giữ metadata cùng record/event; probe2 ILA nguồn là `{epoch32,slot32}`.
Không tạo project/hệ thống triển khai song song hoặc ILA mới.

## Kiểm chứng đã chạy
- PRF/AES-CCM so thư viện Python độc lập; 5 frame,138 hop, rekey khi SEND/PACK stall.
- Frame và hop giống từng byte với snapshot trước sửa.
- Ghép metadata/record/event,reset/abort,epoch255/256 và đủ32-bit tại observer PASS.
- Hồi quy observer V2/CDC/FTW128 sự kiện PASS; đây là mô phỏng tương thích.
- Loopback V3:4096 symbol,128 frame,3 rekey,epoch carry255→256,abort PASS.
- Bản thay đổi chưa được synth/implement,apply project hoặc nạp board.

## Áp dụng trong Vivado2020.2
Lưu chỉnh sửa GUI nếu có;đóng checkpoint hiện tại rồi chạy trong Tcl Console:
```tcl
close_project
open_project {D:/PVHop/pvhop.xpr}
source {D:/XilinxProjects/project_3/scripts/integrate_hop_v3_observation.tcl}
```
Script sao lưu source nhập/BD/XPR trong thư mục báo cáo này trước khi cập nhật.
Chỉ tiếp tục nếu có `HOP_V3_INTEGRATED_READY_NO_BUILD`, không có ERROR.
Script chưa được áp dụng/kiểm API thực trong lượt agent này;đã kiểm cú pháp Tcl.
Sau đó user apply bị lỗi17-161 tại update_files/-filesets;sửa bỏ option vì -to_files đã chỉ định đích.
Đã tái hiện lỗi và test lệnh sửa trên Vivado2020.2 thật trong project nhỏ:2 file/chạy lặp PASS.
Giữ PVHop đang mở và source lại script;toàn bộ workflow BD và build vẫn chưa được xác nhận.
Không mở Vivado thứ hai vì máy8GB đang thiếu RAM;dùng phiên GUI hiện tại.

## Build theo từng bước
Sau marker chuẩn bị thành công:
```tcl
set_param general.maxThreads 1
reset_run synth_1
launch_runs synth_1 -jobs 1
```
Khi synth_1 Complete, tiếp tục:
```tcl
launch_runs impl_1 -to_step write_bitstream -jobs 1
```
Không coi slack checkpoint cũ là timing bản mới;kiểm setup/hold/pulse/bus-skew/coverage và DRC.
Sau đạt timing,xuất bit/LTX/XSA cùng build;kiểm pairing trước khi nạp baseline/rekey/capture.
Chưa cần thao tác SD,DAC hoặc LO ở bước chuẩn bị/build.

## Bằng chứng
- `source_manifest.json`:hash nguồn và trạng thái còn chờ.
- `../hop_v3_test_20261125_214036/results.json`:mô phỏng bản tích hợp.
- `compatibility/results.json`:hồi quy observer cũ.
- `loopback/results.json`:hồi quy loopback V3.
- `tx_before.v.snapshot`:nguồn TX trước sửa,chỉ dùng kiểm tương đương/rollback.
- `../hop_v3_observer_latest.json`:pointer mô phỏng mới nhất.

Timestamp hai miền chưa có chung gốc;chưa kết luận độ trễ CDC tuyệt đối.
Capture source/destination cần arm trước cùng phiên để đối chiếu counter/slot;
cửa sổ phải phủ thời gian DMA thực,không gán hop sau DMA là in-flight.
