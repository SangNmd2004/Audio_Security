# Rekey bất đồng bộ / nền tảng DMA SG

Cập nhật18/11/2026:TASK-014 đóng mốc SG;TASK-015 tiếp tục hardening/validation.
Backlog hiện hành:../status/NEXT_ACTIONS.md. Mục chuẩn bị theo ngày dưới đây là lịch sử.

## Mục tiêu
Loại bỏ vòng sleep chờ rekey trong đường truyền. ARM chuẩn bị khóa trước, PL chốt theo slot.
SG và SD multi-buffer đã board PASS;chưa chứng minh pacing thời gian thực liên tục.
Bit/nonce/epoch32/CCM/RX gating theo `rekey-v3.md`; clock20/200 MHz giữ nguyên.

## Bước 1: RAM replay, DMA Simple
- Đọc input.wav PCM16 mono vào DDR trước DMA; ghi output sau khi DMA hoàn tất.
- TX0x02000000 và RX0x02800000, capacity mỗi vùng 2,097,152 word; BTT26 đã xác nhận qua HWH.
- Mục tiêu ba rekey theo slot trong cùng một transfer finite; không chờ slot bằng sleep loop riêng.
- Chỉ công bố output nếu đủ mẫu, DMA/MAC hợp lệ, RX bắt kịp epoch và không pending.
- Đây là tách ảnh hưởng SD để đo scheduler; không phải nguồn audio live hoặc SG.

## File và test
- RAM file I/O: `firmware/include/audio_ram_file.h` / `firmware/src/audio_ram_file.c`; ar_load preload/zero pad, ar_save trim delay28/div16,
  đọc kiểm CRC rồi rename ARnnnn.TMP thành WAV; không ghi đè file cũ, chưa publish khi DMA lỗi.
- `python tests/test_audio_ram_file.py`: 9 ca host accounting/fault; không phải mô hình ADPCM.
- Decoder v1.2 đã kiểm nguồn: packet-size và TLAST counter32-bit; không giới hạn 32768 mẫu.
- Driver có `rv3_hw_arm_at(target_slot)`; kiểm lại margin >=8 slot sau staging,
  từ chối deadline sát/quá hạn thay vì tự dời target. Test mock tick trong lúc staging đã bổ sung.
- Scheduler: `firmware/include/rekey_async.h` / `firmware/src/rekey_async.c`; `tests/test_rekey_async.py`. Poll không sleep, target cố định,
  RX promote mới arm tiếp, deadline2s, guard overflow/clock lùi/DMA kết thúc sớm; tối đa16 epoch/test.
  PASS yêu cầu mỗi ARM và TX switch đều khi busy_mask=3 (cả hai kênh DMA còn chạy).
- DMA Simple: `firmware/include/rekey_async_dma.h` / `firmware/src/rekey_async_dma.c`; `tests/test_rekey_async_dma.py` ghép driver/scheduler thật
  với mô hình MMIO/thời gian: 3 rekey in-flight, baseline, 7 ca lỗi. CPU poll50us, không ghi UART/SD trong DMA.
  Kết thúc phải đúng IOC+idle hai kênh, byte count, frame/sequence/MAC; lỗi dừng DMA và đóng crypto.
- Orchestrator: `firmware/src/rekey_async_audio.c`, `ra_audio_run`, test `tests/test_rekey_async_audio.py`.
  Không publish WAV khi preload/DMA/in-flight/SD lỗi; log record sau DMA để UART không gây stall.
- Build riêng: `scripts/build_rekey_v3.py --async-rekey --nominal-lab --bsp <BSP_finalv3>`.
  Output `build/security/rekey_async_firmware_nominal/rekey_v3.elf`; không ghi đè ELF baseline.
- App bật macro SECURITY_ASYNC_REPLAY có menu R (RAM baseline), A (3 rekey), vẫn giữ B/S.
  Mọi chế độ dùng chung guard một audio path/lần nạp PL; không chạy chéo trên codec đã dùng.
  `tests/test_rekey_v3_app.py` kiểm cả hai biến thể build (14 ca), entropy/KEM/menu/sticky path.
- IF số dùng chung `rv3_audio_configure_if(period)` trong firmware/include/rekey_v3_audio.h/.c; host test FTW/step/dwell.
  RAM replay phải enable hopper/DDS như baseline để nhánh broadcaster/BPSK không gây stall.
- Board runner V3 có `--bundle <manifest_async> --mode ram_baseline|async`; parser kiểm in-flight3,
  epoch/sequence/count/CRC mô hình, target grid16 và observed slot target..target+1.
  Chỉ chấp nhận COMPLETE, không xem partial hoặc FAIL là PASS; host guard đã bổ sung.

## Chuẩn bị SG riêng
- `scripts/prepare_streaming_sg.tcl` clone V3 sang build/security/streaming_sg/streaming_sg.xpr.
- Bật c_include_sg; M_AXI_SG nối DDR interconnect S02, clock/reset20MHz cùng DMA hiện tại.
- Giữ hai data master, IRQ61/62 và clock20/200; chỉ save khi validate BD thành công.
- Test mock: `tclsh tests/test_streaming_sg_prepare.tcl`; chưa phải SG driver/board PASS.
- Điều kiện trước build ban đầu đã hoàn tất;không generate lại bit chỉ vì phiếu cũ còn mở.
- Lỗi lịch sử FREQ_HZ20/100MHz: metadata xbar cũ thiếu clock association; pin appcore không sửa trực tiếp.
- Đã tái tạo IP cha, copy CONFIG/giữ net ngoài/xóa cell cũ rời; Vivado validate PASS 17/10,
  không sửa FREQ_HZ hoặc clock vật lý. Chưa chạy synthesis/implementation/SG trên board.
- `firmware/include/sg_ownership.h` / `firmware/src/sg_ownership.c`: ledger4 slot/kênh, packet4096 word, reserve/commit/complete theo thứ tự,
  từ chối duplicate/sai length/tái dùng khi chưa trả buffer; tests/test_sg_ownership.py host PASS.
  Đây là ledger phần mềm; chưa thay thế kiểm thử cache/driver/IRQ/board.
- `firmware/include/sg_xilinx.h` / `firmware/src/sg_xilinx.c`: adapter XAxiDma SG/GIC riêng cho diagnostic standalone; bốn BD/kênh,
  RX trước TX, packet4096 word, cache flush trước ToHw/invalidate RX sau completion.
  ISR chỉ ACK/đếm/latch lỗi; main loop mới reap/free. HasSg=0 bị từ chối, close reset có timeout.
  `tests/test_sg_xilinx.py` host mock PASS; ARM compile -Werror với BSP2020.2 PASS, chưa board SG.
- `firmware/src/rekey_sg_dma.c` thay adapter Simple khi link SG; tests/test_rekey_sg_dma.py ghép ledger,
  scheduler/driver thật + mock completion: 305 block, baseline/3 rekey, 9 lỗi PASS.
  Chỉ công nhận nếu đủ BD/TLAST/length, có IRQ hai kênh, auth/sequence/epoch đúng; lỗi đóng DMA/keys.
- `firmware/src/rekey_sg_audio.c` pad zero lên packet4096 rồi trim WAV về số mẫu gốc; fixture có305 BD/kênh,
  39,040 frame (khác Simple39,019 do padding), output vẫn1,248,533 mẫu. Host fault/padding PASS.
- `build_rekey_v3.py --sg` link riêng adapter/audio SG, bật ASYNC+SG, output rekey_sg_firmware_nominal.
  Build với BSP cũ chỉ kiểm tra biên dịch; phải export SG XSA và tạo BSP HasSg=1 trước nạp.
- App SG chỉ cho R/A, chặn B/S; host app21 ca PASS. Runner có sg_baseline/sg_async,
  sg_capture_checks kiểm packet/count/wrap/IRQ; loader và firmware cùng kiểm SGIncluded của phần cứng.
- Hướng dẫn build/export: `docs/STREAMING_SG_BUILD_AND_TEST.md`;SG board/STA đã PASS theo receipt20/10.
- User synth lỗi17-55 sau PS7 generated XDC missing; kiểm hiện tại66/66 XDC tồn tại, synth_1 ERROR.
  `refresh_streaming_sg_products.tcl` chạy trong GUI SG: regenerate/export products, kiểm PS7/XDC,
  reset synth_1 nhưng không launch; mock missing/existing/wrong-project/active-run/failure PASS.
- 20/10 user export design_1_wrapper.xsa có bit SG; run complete/not stale, WNS+0.108843ns,
  WHS+0.049382ns, TNS/THS/TPWS0. Lỗi synth trước không còn chặn bản xuất này; chưa chốt RCA.
- BSP riêng build/security/vitis_sg_20261020; ELF đã link HasSg1/base40000000/BTT26, IRQ61/62,
  UART1E0001000. Bundle build/security/streaming_sg_deploy/manifest.json ghép XSA/bit/PSinit/ELF bằng hash.
- Report docs/results/SG_DEPLOY_READY_20261020.md; hiện không có COM, chưa nạp/test SG board.
- Board20/10 lượt SG baseline đầu FAIL sau258 frame/MAC0; không publish WAV. Đang chẩn đoán DMA.
  firmware/src/rekey_sg_dma.c đã thêm snapshot phase/BD/IRQ/status trước reset, in sau quiesce; host fault tests PASS.
- Đã thấy HWH Control/Status=1, M_AXIS_CNTRL/S_AXIS_STS=__NOC__, ELF HasStsCntrlStrm1.
  Fix yêu cầu c_sg_include_stscntrl_strm=0; prepare Tcl đã sửa, patch GUI fix_sg_status_stream.tcl có mock.
- sg_xilinx từ chối BSP HasStsCntrlStrm1; runner kiểm XSA/hash bit/SG/BTT/ControlStatus0 trước COM/JTAG.
  Test guard mới PASS; bundle cũ đã bị từ chối đúng. 20/10 user rebuild bit/XSA mới (c_sg_include_stscntrl_strm=0).
  Board PASS: sg_baseline (305 BDs, 39040 frame, 0 MAC lỗi, CRC 8c2eec53) và sg_async (3 in-flight rekeys, epoch 4).
  Báo cáo: docs/results/SG_BOARD_PASS_20261020.md; finite RAM replay qua ring SG.
- Soak20/10: 16,321 mẫu/5 BD baseline PASS; async EOF sớm bị chặn, không WAV/TMP,
  JTAG sau lỗi: cả hai DMASR00010009 (halted). 262,144 mẫu/65 BD:7 phiên PASS;
  phiên8 timeout SESSION_READY trước DMA, sau đó JTAG không còn target. Chưa chốt nguyên nhân.
- `tests/test_sg_soak.py`:48 ca host,1/4/5/65/305/512 BD,24 phiên lặp,MAC/lỗi/timeout/close PASS.
- SD multi-buffer đã triển khai cooperative worker,đo xilffs và board PASS20/10;chưa pacing48kHz.
  P0 còn:cleanup failed,sync/close,tail/final count;đọc lại mã18/11 xác nhận,cụ thể tại sd-multibuffer.md.
- Kết quả kỹ thuật20/10: `../results/SG_SOAK_20261020.md`; dùng đặc tả streaming và test hiện hành khi tái lập.

## Checkpoint và bằng chứng
Mốc gốc: `archive/validated_runs/rekey_v3_board_20261017_101155_c5695477.zip`.
User báo âm thanh đạt/giống nhau; bằng chứng agent hiện có UART/readback CRC/model CRC.
SG PC PASS 20/10: AR0003/AR0004 từ SD khớp từng mẫu mô hình Python và khớp nhau;
1,248,533 mẫu/48kHz, sai khác0, CRC8c2eec53; UART SG xác nhận MAC0, rekey0/3.
Receipt: `docs/results/SG_WAV_PC_20261020.json`; WAV đã sao lưu dưới build/security/sg_wav_pc_20261020/.
- Board 17/10: RAM baseline AR0001.WAV và async AR0002.WAV PASS; 1,248,533 mẫu/48kHz,
  39,019 frame, MAC=0; CRC cả hai 8c2eec53 khớp mô hình độc lập.
- Ba rekey epoch2/3/4 đúng slot92/108/124, ARM/switch busy_mask=3; KEM gọi một lần.
  DMA 2,832,853us, bước scheduler tối đa104us, khoảng poll tối đa155us trong lượt đo này.
- Báo cáo: `docs/results/ASYNC_REKEY_BOARD_20261017.md`; chưa chứng minh SG hoặc audio live.
