# Hoàn tất nối ILA thủ công trên PVHop

25/11/2026:script đã qua update module/nối metadata,nhưng dừng tại guard endpoint do get_bd_pins null.
Chưa kết luận clock thực bị ngắt;không bỏ guard rồi build khi chưa kiểm tra dây thực.
Không source lại script trong lúc làm theo hướng dẫn này.

## 1. Mở sơ đồ hiện tại

Giữ D:/PVHop/pvhop.xpr đang mở,chọn IP INTEGRATOR > Open Block Design > design_1.
Giữ các chỉnh sửa đang có;không mở lại checkpoint cũ vì checkpoint chưa có metadata mới.
Tìm aes_ccm_stream_wrapp_0,hop_test_observer_0,hop_ila_src,hop_ila_dst và processing_system7_0.

## 2. Kiểm ba đường metadata

| Nguồn | Đích | Rộng |
|---|---|---|
| aes_ccm_stream_wrapp_0/hop_epoch_observed | hop_test_observer_0/src_epoch |32|
| aes_ccm_stream_wrapp_0/hop_slot_observed | hop_test_observer_0/src_slot |32|
| hop_test_observer_0/src_metadata | hop_ila_src/probe2 |64|

Nếu đã có dây,giữ nguyên. Với chân chưa nối:chuột phải > Make Connection, chọn đúng chân đối tác.
Nếu không có cổng mới,không nối tín hiệu thay thế:module refresh chưa hoàn tất,cần kiểm lại.

## 3. Clock/reset và các probe cũ

| Nguồn | Những chân cần cùng net |
|---|---|
| processing_system7_0/FCLK_CLK0 (20MHz) | aes_ccm_stream_wrapp_0/aclk, hop_test_observer_0/src_clk, hop_ila_src/clk |
| processing_system7_0/FCLK_CLK1 (200MHz) | prf_hopper_top_0/S_AXI_ACLK,hop_test_observer_0/dst_clk,hop_ila_dst/clk |
| Net reset của TX aresetn | hop_test_observer_0/src_resetn |
| Net reset của hopper S_AXI_ARESETN | hop_test_observer_0/dst_resetn |

Chỉ sửa chân thực chưa nối;chọn net clock/reset có sẵn,không chạy Connection Automation toàn thiết kế.
Giữ clock DDS,ILA DDS,AXI,DMA và đường dữ liệu hiện có.

Double-click hop_ila_src,kiểm:
- Số probe3;probe0=128-bit,probe1=1-bit,probe2=64-bit.
- Depth1024 và Storage Qualification đang bật.
- probe0 nối observer/src_record;probe1 nối observer/src_event.
- Không thay probe1 bằng hop_valid trực tiếp:record/metadata cần cùng nhịp qualifier.

Giữ nguyên ILA đích/DDS;không thêm ILA hoặc đưa clock100MHz Debug Hub vào clock lấy mẫu.

## 4. Validate và build

Chọn Validate Design (F6). Xử lý Error và cảnh báo clock/reset/port bắt buộc chưa nối trước.
Sau validate không lỗi,lưu Ctrl+S. Trong Sources,chuột phải design_1 > Generate Output Products.
Chờ generate xong,sau đó trong Tcl Console:

```tcl
set_param general.maxThreads 1
reset_run synth_1
launch_runs synth_1 -jobs 1
```

Khi synth_1 Complete:

```tcl
launch_runs impl_1 -to_step write_bitstream -jobs 1
```

Kiểm lại timing/bus skew/DRC của bản mới;slack checkpoint cũ không thay thế kết quả này.
Chưa nạp board hoặc thao tác SD/DAC/LO trong bước nối và build.

AMD UG994 mô tả thao tác Make Connection:
https://docs.amd.com/api/khub/documents/xmYLqUem6lPDMDpKWZhZwQ/content
