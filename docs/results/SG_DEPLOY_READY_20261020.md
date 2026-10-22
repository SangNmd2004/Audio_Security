# Bộ nạp SG sẵn sàng, chưa test board — 2026-10-20

**Cập nhật sau khi chạy board:** baseline FAIL do cấu hình Control/Status Stream bật nhưng không nối.
Bundle này bị chặn; cần bit/XSA/BSP mới. Xem SG_BOARD_FAIL_20261020.md; nội dung dưới là mốc trước test.

## Đã xác nhận
- XSA user cung cấp: build/security/streaming_sg/design_1_wrapper.xsa, có bit và ps7_init.tcl.
- SHA256 XSA: cdee80c986ba5a20bda337d5473795f7c4bd3427afce7449269ec009e74fc464.
- HWH: DMA SG=1/BTT26/base40000000, AES TX/RX V3, decoder1.2, TRNG, DDR tới3fffffff.
- Clock20/200MHz, UART1 MIO48..49, interrupt fabric bật.
- impl_1: write_bitstream Complete!, NEEDS_REFRESH=0; WNS+0.108843ns/WHS+0.049382ns.
- TNS/THS/TPWS đều0. Đọc qua API Vivado; agent không chạy synthesis/implementation.
- Lỗi PS7 XDC trước không chặn bản build user đã xuất; chưa kết luận nguyên nhân cuối cùng đã được sửa thế nào.

## BSP và ELF mới
- Workspace riêng: build/security/vitis_sg_20261020, platform streaming_sg_platform.
- BSP: export/streaming_sg_platform/sw/streaming_sg_platform/standalone_domain dưới platform trên.
- BSP đã build với xilffs; XSA platform export khớp SHA256 XSA đầu vào.
- Header: INCLUDE_SG1, IRQ61/62, STDIN/STDOUTE0001000, DDR high3fffffff.
- ELF build với --sg --nominal-lab và BSP mới; -Werror cho các module SG/V3.
- GDB đọc cấu hình tĩnh trong ELF: XAxiDma_ConfigTable[0].HasSg=1,
  BaseAddr40000000, SgLengthWidth26; không chỉ dựa vào macro header.
- ELF SHA256: f9de597269779d3a6f3ec9af719a04d024d81886d2109d2949481cf54e0d026c.
- Capture/loader guards: test_sg_capture_checks.py và test_rekey_v3_board.py PASS.
- Không sửa platform finalv3 hoặc bộ nạp baseline đã PASS.

## Bộ nạp và checkpoint
- Manifest: build/security/streaming_sg_deploy/manifest.json.
- Bộ ba rekey_v3.bit / ps7_init.tcl / rekey_v3.elf có hash từng file; timing_verified=true.
- Các cờ sg=true, async_rekey=true; required_modes sg_baseline/sg_async.
- Checkpoint: archive/validated_runs/streaming_sg_deploy_20261020.zip + .sha256.
- Nguồn SG trước: archive/validated_runs/streaming_sg_ready_20261017.zip.
  Thư viện PQC/SDK vẫn là dependency ngoài snapshot nguồn; không đọc/copy mlkem_src.

## Chưa thực hiện
Máy không có cổng COM khi kiểm tra; chưa nạp hoặc chạy SG trên board.
Chưa có kết quả DMA/IRQ/rekey/CRC/WAV thực nghiệm cho bản SG mới.
TRNG policy vẫn là nominal-lab, không phải xác nhận entropy toàn dải.

## Chạy tiếp
Kết nối nguồn/JTAG/USB UART; xác nhận COM3/115200, SD có input.wav fixture và đóng PuTTY.
Khởi động hw_server nếu chưa chạy, rồi dùng runner trong docs/STREAMING_SG_BUILD_AND_TEST.md.
Mỗi lượt runner nạp PL/ELF và tạo phiên mới: baseline trước, async sau.
Expect305 BD/kênh,39040 frame/seq39039, MAC0; epoch1/4, output đủ1248533 mẫu/48kHz.
CRC expected8c2eec53 cần kiểm lại trên board; chưa ghi nhận PASS.
