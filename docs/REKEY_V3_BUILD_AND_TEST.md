# Rekey V3 — build và kiểm thử kit

Ngày 2026-10-16. V3 có wire/thanh ghi mới; checkpoint SD/hopping V2 vẫn là mốc đã qua board.
Project: `build/security/rekey_v3/rekey_v3.xpr`. Kit ZC702, loopback số, clock 20/200 MHz.
Chỉ build sau khi `python tests/test_rekey_v3_prepare.py` PASS.
Prepare/regression đã PASS: `docs/results/REKEY_V3_PRE_BITSTREAM_20261016.md`.

## 1. Generate bitstream (người dùng thực hiện)
Đóng project đang mở rồi chạy trong **Vivado Tcl Console**, tại gốc workspace:
```tcl
open_project D:/XilinxProjects/project_3/build/security/rekey_v3/rekey_v3.xpr
set_param general.maxThreads 2
update_compile_order -fileset sources_1
generate_target all [get_files */design_1.bd]
launch_runs synth_1 -jobs 1
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 1
wait_on_run impl_1
open_run impl_1
report_timing_summary -file build/security/rekey_v3/timing_summary.rpt
puts "V3_SETUP_SLACK=[get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]"
puts "V3_HOLD_SLACK=[get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]"
write_debug_probes -force build/security/rekey_v3/rekey_v3.ltx
write_hw_platform -fixed -include_bit -force -file build/security/rekey_v3/rekey_v3.xsa
set bitname "[get_property TOP [get_filesets sources_1]].bit"
file copy -force [file join [get_property DIRECTORY [get_runs impl_1]] $bitname] build/security/rekey_v3/rekey_v3.bit
```
Kiểm tra synthesis/implementation Complete, setup/hold slack >=0 và Timing Summary/DRC.
Nếu run lỗi hoặc timing âm: gửi thông báo lỗi và summary, chưa chạy phép thử board V3.
`-jobs 1` chạy tuần tự để giảm RAM; không mở đồng thời một build khác.

## 2. Firmware và nạp
- Tạo **platform V3 riêng** từ XSA mới, BSP standalone + xilffs; giữ nguyên platform/app V2.
- Giữ root `api.h`, `board_config.h`; app V3 dùng UART1/COM3, 115200, 8N1.
- Báo lại đường dẫn export `standalone_domain` của platform V3 để build đúng BSP.
- Build từ CMD tại gốc repo (thay đường dẫn BSP bằng đường dẫn thật):
```bat
python scripts/build_rekey_v3.py --bsp "<standalone_domain_V3>" --nominal-lab
```
ELF: `build/security/rekey_v3_firmware_nominal/rekey_v3.elf`.
Ngày 17/10: ELF nominal đã build PASS với BSP `finalv3`; ELF default cũ vẫn chỉ compile-check.
Nạp **bit V3 + ps7_init của platform V3 + ELF V3** trong cấu hình launch riêng; Run/Resume ARM #0.
Không dùng launch cũ trỏ `_ide/bitstream/final.bit` hoặc stage_hop_diagnostic.
V2 write-only AXI có thể treo nếu ELF V3 đọc thanh ghi: không trộn hai phiên bản.

Bộ nạp đã chuẩn bị ngày 17/10 tại `build/security/rekey_v3_deploy/`:
- `rekey_v3.bit`: lấy trực tiếp từ `finalv3/export/finalv3/hw/design_2_wrapper.xsa`.
- `ps7_init.tcl`: lấy từ cùng XSA; `rekey_v3.elf`: build nominal với BSP finalv3.
- BSP: `D:/VitisFinal/finalv3/export/finalv3/sw/finalv3/standalone_domain`.
- `manifest.json` ghi hash và kiểm tra metadata: TX/RX V3, full AXI, decoder 1.2, TRNG, 20/200 MHz.
- Vitis launch riêng: chọn bit/ELF/PS init trong thư mục deploy trên, Run ARM #0.
- Đã nạp/test ngày 17/10: setup +0.267706 ns, hold +0.014989 ns; baseline/rekey CRC PASS.
- ELF mới đã sửa stdout buffering; xem hash hiện tại trong manifest (khác ELF build đầu ngày).

`--nominal-lab` chỉ phục vụ thí nghiệm; không nâng trạng thái đánh giá entropy.
Placement mới của RO-TRNG cần thu/đánh giá lại trước khi công bố chất lượng entropy cho bit mới.
ELF mặc định (không cờ trên) vẫn fail-closed khi nguồn chưa được đánh giá đủ.

## 3. Test SD baseline rồi rekey
1. Chép file PCM16 mono `Measure/input.wav` thành `input.wav` ở gốc thẻ; giữ bản đầu vào trên PC.
2. Bật ghi log toàn bộ COM3. Chờ `SECURITY_V3 READY`, chọn `6` rồi `B`.
3. Lưu WAV baseline và UART. **Nạp lại PL + restart ELF** để codec/FIR trở về trạng thái đầu.
4. Ghi log mới, chọn `6` rồi `S`. Chờ `SDLOOP_V1 COMPLETE` và `[V3] SD_RESULT=PASS`.
5. Chọn `D`: kiểm tra `KEM_CALLS=1`, `TX_EPOCH=RX_EPOCH`, `AUTH_ERR=0`.
6. Lưu WAV/log, chạy verifier với hai đường dẫn WAV thực tế:
```bat
python scripts/verify_sd_loopback.py --input Measure/input.wav --output E:/LB0004.WAV --log build/security/rekey_v3_board_runs/20261017_101155_c5695477_rekey/uart.txt --baseline E:/LB0003.WAV
```
Với file 1,248,533 mẫu đã dùng trước: kỳ vọng 38 rekey, epoch cuối 39, đủ mẫu/48 kHz,
từng mẫu khớp mô hình và `baseline_equal=true`. Board đã đạt số mẫu/epoch/CRC; còn chạy phép so WAV trên PC.

## Chạy tự động đã kiểm thử trên board
Đóng PuTTY/Vitis serial để nhường COM3; hw_server tại localhost:3121. Các lệnh này **nạp lại PL/ELF**:
```bat
python scripts/run_rekey_v3_board.py --mode baseline
python scripts/run_rekey_v3_board.py --mode rekey
```
Mỗi lượt tạo WAV mới, giữ file cũ; lưu UART/receipt riêng. Chỉ chạy lượt sau khi lượt trước hoàn tất.
Kết quả 17/10: LB0003.WAV baseline, LB0004.WAV rekey; báo cáo `docs/results/REKEY_V3_BOARD_20261017.md`.
Runner so CRC với mô hình độc lập; phép so từng mẫu vẫn dùng verifier/WAV chép từ thẻ về PC.

## 4. Phạm vi và bước báo lại
- ML-KEM một lần lập phiên; ARM HKDF chuẩn bị khóa, PL chốt theo slot; không có KEM trong callback rekey.
- Rekey theo block SD 32768 mẫu; lead=8 slot (~80 ms ở 100 hop/s), RX pending timeout=10 s.
- Khoảng chờ SD/DMA vẫn tồn tại. Chặng DMA SG và luồng âm thanh thời gian thực làm sau.
- Test TX/RX hiện chứng minh crypto symbol, không thay thế kiểm tra PCM/ADPCM/FIR trên board.
- Gửi timing slack, XSA/LTX/bit mới, đường dẫn BSP, UART hai lượt và hai WAV.
- Giữ các dòng KEM_US/INIT_KDF_US, WAIT_US/KDF_US để phân biệt thời gian KEM, KDF và chờ slot.
- Script capture/PRF checker V2 dùng format/khóa V2; chưa dùng để kết luận hopping V3.
- DAC/LO và phổ RF thực hiện ở chặng sau; app này không khởi tạo analog.
