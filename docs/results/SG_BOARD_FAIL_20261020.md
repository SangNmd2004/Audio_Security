# SG baseline FAIL — cấu hình Control/Status Stream chưa dùng

## Board và phép thử
ZC702, COM3/115200, bit a5d6d3542f29d947b1963c128dc0dd74d90dda94b2fdb86e7f179f15b7b8c784.
XSA20/10 có SG1/BTT26/clock20/200, STA đã đạt; đây không phải bằng chứng datapath SG đạt.
Nạp/ID/SGIncluded/UART/ML-KEM thành công, KEM một lần. Không thử rekey vì baseline chưa đạt.

## Bằng chứng
- Lượt đầu: build/security/rekey_v3_board_runs/20261020_085955_c3cc8836_sg_baseline.
- Lượt có telemetry: build/security/rekey_v3_board_runs/20261020_090151_ae425740_sg_baseline.
- Cả hai FAIL, auth258 frame, MAC0; không công bố WAV, SD input đã đóng trước DMA.
- Telemetry trước reset: timeout30,000,049us; phase3 (poll), TX submit6/done2, RX submit4/done0.
- TX IRQ2, RX IRQ0; TX/RX DMASR00010008, không báo DMA error.
- Abort xóa khóa nên SW_EPOCH=0 sau lỗi; runner báo mismatch không có nghĩa MAC hoặc KEM đã sai.
- CPU quan sát ở usleep_A9 trong vòng poll; chưa có bằng chứng CPU kẹt trong ISR.

## Cấu hình không tương thích đã xác nhận
- HWH trong XSA: C_SG_INCLUDE_STSCNTRL_STRM=1.
- M_AXIS_CNTRL và S_AXIS_STS đều BUSNAME=__NOC__, không có nguồn status trong luồng hiện tại.
- GDB đọc cấu hình tĩnh ELF: XAxiDma_ConfigTable[0].HasStsCntrlStrm=1.
- Tùy chọn này là Enable Control/Status Stream, mặc định1 theo
  [PG021 User Parameters](https://docs.amd.com/r/en-US/pg021_axi_dma/User-Parameters).
- Đây là cấu hình bị bỏ sót trong prepare SG. Hiện tượng RX không hoàn tất phù hợp đường status bị bỏ trống.
  Cần rebuild rồi đo lại để xác nhận hết stall và phát hiện lỗi khác nếu còn; chưa đánh dấu SG PASS.

## Bản sửa đã chuẩn bị
- prepare_streaming_sg.tcl đặt c_sg_include_stscntrl_strm=0; mock regression PASS.
- Patch nhỏ cho project đang dùng: scripts/fix_sg_status_stream.tcl, không tái tạo interconnect/PS.
  Kiểm project/clock và chỉ tắt khi hai interface không nối; validate rồi save, không launch run.
- Đã thử thay đổi trên bản sao build/security/sg_nostatus_check: Vivado validate/save PASS, param0.
  Project streaming_sg chính chưa bị batch sửa khi GUI đang mở; user áp dụng patch trong GUI.
- Firmware sg_xilinx.c từ chối BSP HasStsCntrlStrm1; host mock và ARM compile PASS.
- Runner kiểm XSA/hash bit/SG/BTT/ControlStatus0 trước COM/JTAG; bundle cũ bị từ chối đúng.
- Có telemetry lỗi sau quiesce, không bỏ qua MAC, không tăng timeout hoặc publish output thiếu.

## Việc user cần làm
Theo docs/STREAMING_SG_BUILD_AND_TEST.md: source patch trong SG GUI, regenerate sản phẩm,
reset OOC DMA và synth_1, rồi build lại bit/XSA. Không dùng lại XSA/BSP/bit cũ.
Agent sẽ tạo BSP/ELF/bundle từ XSA mới và chạy baseline trước, rekey sau.
Không cần thay đổi DAC/PLL hoặc clock20/200. Chưa cần sửa thuật toán mã hóa/codec.

## Checkpoint
archive/validated_runs/streaming_sg_board_failure_20261020.zip + .sha256.
Chứa hai lượt FAIL, bản sửa/test, thông số chẩn đoán và hash/pointer bộ nạp cũ.
Checkpoint SD/Simple/async PASS trước đây giữ nguyên; hai lượt SG này không được tính là PASS.
