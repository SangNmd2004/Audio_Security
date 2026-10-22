# Build và kiểm thử SG: chặng RAM replay

Project: `D:/XilinxProjects/project_3/build/security/streaming_sg/streaming_sg.xpr`.
Đã validate/save/mở lại validate PASS. Giờ cần user tạo bitstream mới; SG chưa test board.
Đây là finite RAM replay qua ring4 BD/kênh; chưa đọc/ghi SD đồng thời DMA hoặc audio live.

**Cập nhật sau test20/10:** SG baseline FAIL; Control/Status Stream bật nhưng không nối, RX không trả BD.
Bundle cũ bị chặn. Cần áp dụng patch dưới, build lại bit/XSA rồi BSP/ELF; chưa SG board PASS.
Report: docs/results/SG_BOARD_FAIL_20261020.md. Không dùng lại manifest/bit/XSA cũ để chạy tiếp.

## 1. Vivado: tạo bit mới
Mở project SG trên, không dùng project baseline V3. Trong Tcl Console chạy:

```tcl
source D:/XilinxProjects/project_3/scripts/fix_sg_status_stream.tcl
generate_target all [get_files */design_1.bd]
set dma_runs [get_runs -quiet *axi_dma*_synth_1]
if {[llength $dma_runs]} {reset_run $dma_runs}
reset_run synth_1
set_param general.maxThreads 2
launch_runs synth_1 -jobs 2
wait_on_run synth_1
if {![string match {*Complete*} [get_property STATUS [get_runs synth_1]]]} {error "Synthesis failed"}
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
if {![string match {write_bitstream Complete*} [get_property STATUS [get_runs impl_1]]]} {error "Implementation/bit failed"}
```

Hai job synthesis cho các block; implementation một job để giảm RAM. Agent chưa chạy các lệnh này.
Nếu synthesis lỗi17-55 ngay sau cảnh báo thiếu processing_system7*.xdc, chạy trong GUI SG:

```tcl
source D:/XilinxProjects/project_3/scripts/refresh_streaming_sg_products.tcl
```

Chờ SG_PRODUCTS_READY rồi chạy lại khối launch_runs bên trên. Script chỉ làm mới output products,
kiểm các XDC synthesis và reset synth_1; không chạy synthesis/implementation hoặc sửa clock/pin.
Không chạy script từ project baseline hoặc khi run khác còn đang hoạt động.
Nếu đã mở project SG cũ trước đợt sửa, đóng rồi mở lại từ đĩa trước build.
Không sửa clock20/200 hoặc thêm false-path để che timing. Kiểm timing summary WNS/WHS>=0,
TNS/THS/TPWS=0, không DRC/critical warning chưa xử lý. Run phải không stale.

## 2. Export XSA mới có bit
Sau khi build và kiểm timing đạt, vẫn trong project SG:

```tcl
write_hw_platform -fixed -include_bit -force -file D:/XilinxProjects/project_3/build/security/streaming_sg/streaming_sg.xsa
```

Gửi đường dẫn XSA cùng WNS/WHS/TNS/THS/TPWS cho agent để kiểm pairing và chuẩn bị bộ nạp.
Không lấy lại XSA của finalv3: DMA Simple cũ không có SG.

## 3. BSP và firmware sau XSA
Tạo platform/BSP standalone Cortex-A9 riêng từ XSA SG (ví dụ finalsg), giữ platform finalv3 cũ.
Phải xác nhận XAxiDma config HasSg=1, IRQ61/62, regmap/decoder1.2, clock20/200 và DDR phù hợp.
UART1 E0001000/115200; app vẫn dùng UART riêng. Firmware từ chối BSP Simple hoặc bit Simple.

Lệnh CMD, thay đường dẫn BSP bằng platform SG thực tế:

```bat
python scripts/build_rekey_v3.py --nominal-lab --sg --bsp D:/VitisFinal/finalsg/export/finalsg/sw/finalsg/standalone_domain
```

Bản build hiện tại với BSP finalv3 chỉ compile-check API/link, chưa dùng làm bộ nạp SG.
--nominal-lab chỉ cho phép kiểm thử TRNG điều kiện danh định; không phải đánh giá entropy toàn dải.

## 4. Nạp và chạy sau khi bộ nạp SG được ghép đúng
Agent sẽ tạo manifest SG gồm bit/PS init/ELF mới và SHA256; không tự ghép với bit cũ.
SD chứa input.wav PCM16 mono, fixture hiện tại1,248,533 mẫu/48kHz; COM3/115200 rảnh.
Mỗi lượt nạp lại PL+ELF, lập phiên mới qua menu6 rồi R (baseline) hoặc A (3 rekey).
B/S bị chặn trong firmware SG để tránh ghi thanh ghi Simple lên SG.

Sau khi manifest đã được tạo/kiểm, chạy từ thư mục gốc:

```bat
python scripts/run_rekey_v3_board.py --bundle build/security/streaming_sg_deploy/manifest.json --mode sg_baseline
python scripts/run_rekey_v3_board.py --bundle build/security/streaming_sg_deploy/manifest.json --mode sg_async
```

Runner tự nạp/tạo phiên/test, chờ đóng SD mới kết thúc; không mở PuTTY cùng COM3.
Mong đợi305 BD/kênh,39,040 authenticated frame, seq39039, MAC0; epoch1 baseline/epoch4 async.
WAV ARnnnn vẫn1,248,533 mẫu; CRC expected8c2eec53, phải so với mô hình khi chạy thật.
Không coi UART partial, thiếu IRQ, thiếu descriptor hoặc hết DMA trước rekey là PASS.
Sau đó lấy hai WAV về PC để so từng mẫu, rồi mới tiếp tục kiểm thử dài/stall/SD streaming.

## Hồ sơ
Report: docs/results/SG_PREP_20261017.md. Checkpoint ZIP và .sha256 tại archive/validated_runs/.
Bit cũ STA PASS nhưng SG board FAIL; bản sửa cần STA và board test lại.
