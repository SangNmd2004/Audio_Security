# Kiểm tra implementation/conditioning và chuẩn bị loopback

Phạm vi theo yêu cầu mới: chỉ kiểm tra implementation và conditioning/provider.
Phần đo thêm nhiệt độ/điện áp/tải trên bo đã bỏ qua theo yêu cầu người dùng;
không coi phạm vi môi trường đó là đã được đánh giá.

## Checkpoint đã route hiện tại

Đã mở `build/security/zc702_trng/zc702_trng.runs/impl_1/design_1_wrapper_routed.dcp`
để báo cáo, không chạy synthesis/implementation. Kết quả:

- 8 RO, 96 LDCE latch, 16 FF sampler; ASYNC_REG trên cả16, DONT_TOUCH giữ các nguồn.
- 8 timing cut ở sampler tầng0; đường tầng0 -> tầng1 vẫn được timing.
- 97 net nguồn mang ALLOW_COMBINATORIAL_LOOPS; không hạ mức DRC toàn thiết kế.
- WNS +0.118ns, WHS +0.017ns, không endpoint setup/hold âm.
- DRC 0 Error, 79 Warning, 22 Advisory (DSP/IP); CDC không Critical/Unknown,
  còn CDC-6/CDC-15 warning cho cấu trúc IP/XPM.
- RO latch dùng enable bất đồng bộ nên check_timing ghi 96 no_clock và
  192 unconstrained_internal_endpoints, đã xác minh toàn bộ là D/CLR của latch
  trong RO. Không có endpoint ngoài RO trong danh sách 192 chân này.
  Không được diễn giải thành toàn bộ thiết kế
  đều có ràng buộc timing. Cổng analog còn 1 input/17 output thiếu delay constraint.
  Nguồn RO là mạch bất đồng bộ; sampler và logic điều khiển dùng clock20MHz.

Danh sách cell/LOC/BEL/attributes và báo cáo trong `build/security/trng_audit/`.
Script tái kiểm tra read-only: `scripts/audit_trng_implementation.tcl`.

## Conditioning và provider

NIST ea_conditioning, vetted SHA-256, n_in8192, n_out256, nw256:

- H=0.5bit/mẫu -> h_in4096 -> h_out256bit.
- H thống kê nhỏ nhất0.8409642565 -> h_in6889.179 -> h_out256bit.

Đây là ngân sách entropy có điều kiện trên H đầu vào và mô hình nguồn, không phải
chứng nhận FIPS của implementation SHA-256. Provider lấy hai nhóm raw không chồng nhau
8192 mẫu/nhóm; hash nhóm1 lấy32byte, hash nhóm2 lấy16byte, tổng48byte seed cho
HMAC-DRBG (entropy256 + nonce128). NIST cũng tính riêng đầu ra128bit của nhóm2
và trả h_out128bit với H đầu vào bảo thủ0.5. Không dùng lại raw capture hoặc seed cố định.

Kiểm thử `tests/test_pl_entropy_provider.py` dùng MMIO giả lập kiểm tra mã provider
target thật: packing big-endian, SHA-256 khớp Python, hai nhóm không chồng nhau,
badID/divider/SIM refusal, timeout, nguồn dừng, fault giữa nhóm2 và sau word cuối,
xóa seed/output khi lỗi, DRBG khớp độc lập và policy của hai loại ELF. Tất cả PASS.
Mock không chứng minh entropy vật lý hay xử lý bus abort thật. Các test
HMAC/HKDF/DRBG/ML-KEM hiện có cũng PASS. Kết quả ở `build/security/pl_provider_results.json`,
`crypto_results.json`, và `nist_results/conditioning_*.json`.

Đã sửa cleanup provider: không ghi STOP khi đầu vào/ID/cấu hình sai và nguồn chưa
được bắt đầu. Các lỗi entropy vẫn truyền về KEM, không cài khóa khi lỗi.

## Sửa RTL cần đưa vào bitstream tiếp theo

Phát hiện race khi health fault xuất hiện giữa đọc STATUS và DATA: RTL cũ trả
SLVERR cho DATA rỗng/fault, có thể khiến Cortex-A9 data abort trước cleanup.
`rtl/security_trng_axi.v` đã sửa trả zero + OKAY, không pop FIFO khi invalid.
Firmware luôn kiểm tra STATUS trước/sau DATA và trước nhận seed; lỗi vẫn xóa seed.
Mô phỏng `tests/run_trng_logic.py` PASS cho startup/health/FIFO/AXI và response mới.

**Bitstream hiện tại chưa chứa sửa này.** Người dùng chạy lại synthesis/implementation
và Generate Bitstream trong project zc702_trng, jobs1. Trước đó, trong project mới
đang mở, chạy `source D:/XilinxProjects/project_3/scripts/refresh_trng_source.tcl`
để cập nhật module reference; reset run synthesis của TRNG OOC và các run top phụ thuộc
để không dùng lại checkpoint IP cũ. Script refresh không chạy synthesis/implementation.
Không thay pin DAC/PLL,
clock20/200 hay map thanh ghi. Khi export/include bit, gửi XSA/report mới để đối chiếu.
Nếu RO placement/route thay đổi, dữ liệu entropy của bản cũ không tự động xác nhận
bản mới; cần thu lại capture trên bản route đó nếu muốn dùng kết quả làm entropy credit.

## Hai loại firmware

- Firmware mặc định: ASSESSED=0 và NOMINAL_LOOPBACK_TEST=0, vẫn từ chối tạo khóa.
- ELF riêng `build/security/firmware_nominal/final1_nominal_loopback.elf`: compile
  NOMINAL_LOOPBACK_TEST=1; cấp entropy qua TRNG đã đo cho phép thử loopback ở điều kiện
  nominal. ASSESSED vẫn0; không khẳng định độ tin cậy toàn dải vận hành. Boot in nhãn LAB.
  Build metadata ở cùng thư mục. Không đặt cờ lab vào firmware mặc định.

Các ELF đã build thành công trên BSP TRNG hiện có. Không nạp FPGA/ELF tự động.
Tạo lại bằng `python scripts/build_firmware_security.py --nominal-lab` nếu BSP đổi.

## Các bước test loopback trên ZC702

1. Dùng bitstream TRNG có sửa DATA race ở trên. Trong Vitis Debug Configuration,
   chọn ELF lab theo đường dẫn tuyệt đối:
   `D:/XilinxProjects/project_3/build/security/firmware_nominal/final1_nominal_loopback.elf`.
   Đừng chọn nhầm Debug/final1.elf mặc định vì ASSESSED0 sẽ từ chối menu6.
2. Run/Resume. UART phải có nhãn `[LAB]`. Chọn **6**: đợi KEM/KDF/RNG thành công
   và thông báo separate keys/CCM v2 installed. Nếu lỗi, không bắt đầu DMA.
3. Chọn **1** để cấu hình IF10-30MHz rồi chạy tone/DMA loopback nội bộ. Không khởi tạo
   DAC/PLL SPI trên ZC702 nguyên bản. Không đổi mode hoặc rekey khi DMA busy.
4. Chọn **D** để xem MM2S/S2MM status, kể cả khi busy. Đợi `DMA_COMPLETE` cho cả
   hai chiều, kiểm tra không error bit và RX có nonzero_words. Nếu chưa hoàn tất,
   gửi hai status hex; không gọi đây là PASS khi mới phát được TX.

Firmware đã thêm timeout cho DMA reset, flush cache RX trước S2MM và invalidate
cache RX sau khi cả hai DMA idle. ADPCM là lossy: không yêu cầu RX byte-equal TX.
DMA_COMPLETE/nonzero là kiểm tra smoke, chưa chứng minh chất lượng audio hoặc
đã test mọi trường hợp MAC sai trên phần cứng. Tag/replay/key separation đã kiểm thử RTL
trong bộ tests hiện có; chưa thực hiện fault injection MAC trên bo trong đợt này.

Gửi log boot -> menu6 -> menu1 -> menuD, XSA mới và timing/DRC/CDC. Không cần thu
restart lại chỉ để sử dụng menuD, nhưng phải kiểm tra bản route dùng để cấp entropy.

## RX hoàn tất nhưng TX pending

Nếu status MM2S=00000000, S2MM=00001002: RX có Idle+IOC, TX còn active.
Firmware cũ gửi thêm1024 mẫu để "bù latency" trong khi RX chỉ chờ1.000.000 mẫu;
nhánh RX kết thúc có thể chặn TX ở phần dữ liệu dư. Latency không cần thêm mẫu.
Đã sửa TX/RX cùng1.000.000 mẫu (4.000.000byte), căn số mẫu theo32 cho payload CCM.
ELF lab đã build lại, giữ cùng đường dẫn. Không cần synthesis/implementation mới
cho sửa firmware này, nhưng nạp lại bitstream hiện có để xóa packet/FIFO còn dang dở
rồi download ELF mới và chạy lại6 ->1 ->D.

MenuD nay đọc S2MM_LENGTH sau IOC để xác minh số byte thực nhận; độ dài ghi lúc
launch là sức chứa, không bảo đảm packet đã nhận đủ nếu TLAST đến sớm. Nếu actual_bytes
nhỏ hơn4.000.000, gửi log để kiểm tra decoder TLAST/count; chưa coi là loopback PASS.
Buffer RX được kiểm tra sau khi riêng RX hoàn tất, ngay cả khi TX còn pending,
nhưng chỉ báo DMA_COMPLETE khi cả hai IOC/Idle và nhận đủ độ dài yêu cầu.

## TX hoàn tất nhưng RX pending

Nếu MM2S=00001002 và S2MM=00000000, xem [sửa ADPCM finite stream](ADPCM_LOOPBACK_FIX.md). Đã tái hiện decoder cũ nhận64/xuất62, thiếu TLAST. IP decoder1.2 đã mô phỏng PASS; cần người dùng cập nhật IP và build bitstream mới.

## Loopback WAV tr?n SD qua rekey

?? b? sung menu S (SD c? rekey), B (baseline), decoder1.2 v? ki?m tra model/CRC. D?ng [SD_AUDIO_REKEY_TEST.md](SD_AUDIO_REKEY_TEST.md) cho b?i ?m thanh; menu1/5/D ch? l? tone/DMA smoke test.
