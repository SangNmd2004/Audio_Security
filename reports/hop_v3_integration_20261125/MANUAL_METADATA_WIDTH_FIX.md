# Sửa metadata ILA bị cắt — bản kiểm tra25/11/2026

Đã xác nhận implemented core và LTX:hop_ila_src/probe2 chỉ2bit, cần64bit.
Timing của build đó:setup+0,059977ns,hold+0,014443ns;chưa nạp kit.
Chưa chốt nguyên nhân chênh lệch BD/netlist;không khẳng định chắc chắn do cache.

1. Mở Block Design design_1 trong D:/PVHop/pvhop.xpr.
2. Customize hop_ila_src:3 probes,width128/1/64,depth1024,Storage Qualification bật.
   Nếu có Monitor Type,chọn Native cho các probe logic;không thêm monitor AXI.
3. Customize hop_ila_dst:2 probes,width128/1,depth1024,Storage Qualification bật.
4. Giữ probe2 nguồn nối observer/src_metadata64,probe1 nối observer/src_event;
   clock nguồn20MHz,đích200MHz,giữ divider Debug Hub cũ.
5. Validate (F6),Ctrl+S. Có lỗi thì dừng để xử lý.
6. Có thể tạm tắt dùng lại IP cache trước khi tạo lại output products:
   `config_ip_cache -disable_cache`
7. Sources > IP Sources:chuột phải design_1 > Reset Output Products;
   sau đó Generate Output Products,giữ OOC per IP như trước và jobs=1 nếu có lựa chọn.
8. Chạy lại synthesis trước,không chạy implementation ngay:

```tcl
set_param general.maxThreads 1
reset_run synth_1
launch_runs synth_1 -jobs 1
```

9. Sau synth Complete,kiểm netlist thực:

```tcl
open_run synth_1
set p [get_debug_ports -quiet design_1_i/hop_ila_src/probe2]
if {[llength $p]==1} {
    puts "METADATA_WIDTH=[get_property PORT_WIDTH $p]"
} else {
    error "Khong tim thay metadata probe2 trong netlist"
}
```

Chỉ khi METADATA_WIDTH=64 mới tiếp tục implementation/bitstream.
Nếu vẫn2 hoặc không tìm thấy,cần kiểm cấu hình IP/monitor và binding trong netlist trước;
không lặp full implementation chỉ dựa vào checker BD PASS.
Nguồn AMD về disable_cache:
https://docs.amd.com/r/2020.2-English/ug835-vivado-tcl-commands/config_ip_cache
