# Kiểm tra bản build thủ công — 26/11/2026

**Chưa đạt điều kiện nạp kit.** Bitstream được tạo xong nhưng còn vi phạm setup timing.

| Chỉ tiêu | Kết quả |
|---|---:|
| Setup WNS | −0,331 ns |
| Setup TNS | −0,651 ns |
| Endpoint setup vi phạm | 4 |
| Hold WHS / THS | +0,021 ns / 0 ns |
| Pulse width WPWS / TPWS | +1,250 ns / 0 ns |
| Bus skew | 4 đường báo MET; slack nhỏ nhất +3,919 ns |

Các số trên lấy từ run implementation người dùng vừa hoàn tất,qua API Vivado và bộ trích xuất report.
Đường xấu nhất bắt đầu tại `capture/.../U_XSDB_SLAVE/G_1PIPE_IFACE.s_daddr_r_reg[1]`,
kết thúc tại `capture/.../slaveRegDo_mux_2_reg[1]`:6 tầng logic,data-path delay5,257ns.
Cả4 đường setup âm đều là đường đọc thanh ghi XSDB nội bộ ILA;không nằm trong lõi BPSK.
Danh sách endpoint và số đo trực tiếp lưu tại `critical_paths.tsv` và `timing.tsv`.

## Thay đổi chuẩn bị cho lần build tiếp

Chỉ đổi strategy implementation sang `Performance_ExplorePostRoutePhysOpt` để tối ưu placement/routing và thêm tối ưu vật lý sau route.
Giữ clock200MHz,độ rộng probe,độ sâu capture,stimulus và RTL BPSK như cũ;không nới timing hoặc thêm false path.
Đây là phương án xử lý đầu tiên;chỉ lần build tiếp mới xác nhận được timing có đạt hay không.
Người dùng tự chạy build;agent chưa chạy script rebuild này.

Trong project `D:/FHBpsk_20261126/fhbpsk.xpr`,nhập Tcl Console:

```tcl
source {D:/XilinxProjects/project_3/research/paper_bpsk/rebuild_ila_timing.tcl}
```

Script kiểm đúng project và synthesis đã xong,chỉ reset implementation rồi chạy đến bitstream,jobs1/maxThreads1.
Sau khi xong,kiểm lại setup/hold/pulse width,bus skew và DRC rồi mới xuất bộ bit/LTX/XSA khớp nhau.
Không chạy lại `build_board.tcl` vì project này đã tồn tại.

## Trạng thái kit

Chưa nạp hoặc reset kit trong lượt kiểm này;chưa capture lõi đối chứng và chưa chạy baseline phục hồi.
Không mở COM3,không thao tác SD.Hệ thống đang có trên kit được giữ nguyên.
Các tiến trình batch kiểm tra đã kết thúc;không đóng GUI Vivado người dùng.
