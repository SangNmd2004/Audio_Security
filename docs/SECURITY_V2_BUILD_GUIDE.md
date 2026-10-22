# Security v2: thay đổi, build và kiểm thử

Các artifact mới nằm tại `build/security/`; bản nền tại `archive/security_baseline/`.
Các kết quả đo và XSA cũ được giữ lại. Synthesis, implementation, build Vitis và nạp bo
do người dùng thực hiện. Hiện có ZC702 nguyên bản; người dùng xác nhận cấu hình DAC/PLL
đã nạp được trên cả hai bo, nên giữ nguyên các khối và pin DAC/PLL.

Hướng dẫn TRNG PL và bước tiếp theo: [SECURITY_ZC702_TRNG_GUIDE.md](SECURITY_ZC702_TRNG_GUIDE.md).
Kiểm tra XSA người dùng xuất: [SECURITY_XSA_AUDIT.json](SECURITY_XSA_AUDIT.json).

## Giao thức và khóa

- Hai lõi AES riêng cho TRANSEC và COMSEC, tránh đổi key schedule giữa hai tác vụ.
- HKDF-SHA256 Extract/Expand, salt mặc định 32 byte zero; nhãn
  `TRANSEC_HOP_KEY/v2` và `COMSEC_PAYLOAD_KEY/v2`, mỗi khóa 16 byte.
- CCM cho đúng một payload 16 byte (32 nibble ADPCM), tag 16 byte, AAD 4 byte header.
  Nonce 12 byte = `session64 || header32`, big endian; L=3.
- Header 32 bit = `sequence31 || epoch1`. Epoch chỉ là lựa chọn phiên cục bộ,
  không phải bằng chứng xác thực. RX không đổi khóa theo header từ bên ngoài.
- B0 = `0x7a || nonce || 0x000010`; AAD block = `0x0004 || header || zero80`.
  CTR A0/A1 = `0x02 || nonce || counter24` (counter 0/1).
- PRF block = `0x80 || session64 || zero23 || epoch1 || slot32`.
  Khóa PRF khác khóa CCM; miền PRF và CTR khác bit MSB.
- RX giữ 128 bit bản rõ; chỉ xuất 32 mẫu sau khi so toàn bộ tag, epoch và sequence.
  Có chống replay trong phiên bằng sequence tăng nghiêm ngặt. Gói sai không cập nhật
  replay counter. Gói cụt bị loại; sau timeout/mất TLAST, đợi TLAST để đồng bộ lại.
- Sequence dừng trước khi quay vòng; slot PRF cũng không quay vòng. Cần khóa mới
  sau reset; không có resume một phiên cũ qua mất nguồn. Phần mềm phải dừng cả
  hai chiều DMA trước rekey. Chuyển cả hai khóa TX cùng lúc tại IDLE sau khi hop
  đang tính hoàn thành. RX được commit trước TX, trước khi DMA phát dữ liệu mới.
- Đây vẫn là ML-KEM loopback một node, chưa có xác thực hai đối tác hay RF receiver.

## Thanh ghi mới (offset byte)

| TX, base 0x40020000 | Chức năng |
|---|---|
| 0x10–0x1c | Pending k_hop, word thấp trước |
| 0x24–0x30 | Pending k_enc, word thấp trước |
| 0x34 / 0x38 | Pending session, low32 / high32 |
| 0x20 | Commit: bit1=1, bit0=epoch |
| 0x3c | Chu kỳ sinh hop, đơn vị clock 20 MHz, tối thiểu 32 |

| RX, base 0x40030000 | Chức năng |
|---|---|
| 0x10–0x1c | Pending k_enc |
| 0x24 / 0x28 | Pending session, low32 / high32 |
| 0x20 | Commit: bit1=1, bit0=epoch |

AXI AW và W được nhận độc lập. Commit thiếu word hoặc dùng lại khóa active bị
SLVERR. Các offset active 0x00–0x0c cũ không còn cho ghi trực tiếp. Không dùng
firmware cũ với bitstream mới. Định dạng khung vẫn 9 word: header, ciphertext,
tag; giao thức mật mã đã đổi. Testbench cũ và `ref_hops.txt` không chứng minh v2.

## Entropy và DRBG

`mlkem_src/randombytes.c` dùng HMAC-DRBG-SHA256, giới hạn 65,536 byte/request,
reseed sau tối đa 65,535 request. Lỗi entropy được truyền qua `kem.c` lên firmware;
không nạp khóa khi RNG/KEM/KDF lỗi. Seed và khóa tạm được xóa bằng volatile writes.

Trên Windows, provider mặc định dùng BCryptGenRandom. Trên Zynq bare-metal,
provider mặc định chuyển đến `security_pl_entropy_get()` trong `mlkem_src/pl_trng.c`.
Provider này vẫn trả lỗi khi chưa bật cả hai cờ `SECURITY_PL_TRNG_PRESENT` và
`SECURITY_PL_TRNG_ASSESSED` trong `security_board_profile.h`.
48 byte phải đáp ứng entropy 256 bit và nonce độc lập 128 bit; thu 384 bit entropy
nguồn là chính sách đủ mạnh. Nếu dùng TRNG RO, phải thiết kế placement, kiểm tra
startup/continuous RCT/APT và đánh giá min-entropy trên dữ liệu thực. Có thể dùng
TRNG ngoài đã được đánh giá. Đã chuẩn bị nguồn RO PL tham khảo neoTRNG,
nhưng XSA hiện tại chưa chứa nguồn này và chưa có đánh giá entropy trên bo.

Không có seed cố định hoặc fallback timestamp/jitter. Đây là phần phụ thuộc bo
chưa thể chứng nhận bằng mô phỏng RTL. Menu 6 sẽ báo entropy unavailable cho đến
khi provider được tích hợp. `tests/entropy_test_provider.c` chỉ dành cho host test;
không import vào Vitis và không dùng cho vận hành.

Menu 6 chỉ tạo/nạp khóa; sau khi thành công chọn mode IF để bắt đầu audio DMA.
Không bắt đầu DMA trước khi chọn dải IF, và không đổi mode/rekey khi DMA còn chạy.

Nguồn: [RFC 5869](https://www.rfc-editor.org/rfc/rfc5869),
[SP 800-90A](https://csrc.nist.gov/pubs/sp/800/90/a/r1/final),
[SP 800-90B](https://csrc.nist.gov/pubs/sp/800/90/b/final),
[CCM SP 800-38C](https://csrc.nist.gov/pubs/sp/800/38/c/upd1/final).
Các test PASS là kiểm chứng triển khai, không phải chứng nhận FIPS/ACVP.

## DSP và IF

Mapper phát đủ 32 bit/word, MSB trước, giữ mẫu khi backpressure. Khi rỗng nó phát
symbol zero hợp lệ để FIR/CIC xả đuôi lọc; DAC có thể còn đuôi hữu hạn, cần đo trên
bo. Việc này không loại rò LO analog 2470 MHz. Lát cắt DAC vẫn giữ nguyên.

FTW = floor(f * 2^28 / 200 MHz). Step FTW = floor((stopFTW-startFTW)/63).
Mode 1 phủ 10–30 MHz, mode 2 phủ 30–60 MHz, mode 3 phủ 60–90 MHz; các mode còn
lại phủ dải tương ứng với 64 kênh. Kênh cuối có thể thấp hơn stop dưới 63 LSB
FTW (~47 Hz). Block Design thực tế cấu hình FCLK0=20 MHz, FCLK1=200 MHz;
đã được xác nhận lại qua Clock Summary của implementation. Dwell của hopper miền
200 MHz được chia 10 khi nạp timer AES miền 20 MHz; tốc độ thực còn có lượng tử
chu kỳ và thời gian tính PRF. Mô tả FCLK0=50 MHz trong hồ sơ cũ không khớp project.
FIR ghi tham số clock 50 MHz nhưng chạy từ FCLK0=20 MHz; không thể lấy 1.25 Msym/s
làm tốc độ đã chứng minh của bản build này. Cần đo/chuẩn hóa DSP rate khi có bo.
RF sau mixer vẫn là DSB: 2470 MHz ± IF.

## Chạy lại kiểm thử và build

Từ PowerShell tại workspace:

```powershell
python tests/test_security_crypto.py
python tests/run_rtl_security.py
python scripts/build_firmware_security.py
& D:/Xilinx/Vivado/2020.2/bin/vivado.bat -mode batch -source scripts/refresh_security_bd.tcl -log build/security/bd_refresh.log -journal build/security/bd_refresh.jou
& D:/Xilinx/Vivado/2020.2/bin/vivado.bat -mode batch -source scripts/build_vivado_security.tcl -log build/security/vivado_build.log -journal build/security/vivado_build.jou
```

Host test cần GCC MinGW và Python `cryptography`. RTL dùng xsim Vivado 2020.2.
Firmware script dùng ARM GCC và BSP hiện có, đồng bộ bản hardened vào
`D:/VitisFinal/final1/src`, đặt IDE optimization O2 và tạo ELF riêng. Bản sao source
cũ trong Vitis được giữ tại `archive/security_baseline/vitis_src/`.

Script refresh cập nhật BD gốc và nối `hop_src_clk`, `hop_src_aresetn` của hopper
với clock/reset AES TX. Nó không chạy lại các run gốc.
Vivado build script tạo/mở project riêng `build/security/vivado/security_v2.xpr`, refresh
module references, Validate BD, regenerate output products, synthesis và
implementation. Kiểm tra `timing_summary.rpt`, `drc.rpt`, `cdc.rpt`, utilization;
không coi việc sinh bitstream là bằng chứng timing/CDC đã đạt.

Sau khi XSA mới được xuất thành công:

```powershell
& D:/Xilinx/Vitis/2020.2/bin/xsct.bat scripts/update_vitis_platform.tcl
python scripts/build_firmware_security.py
```

Script XSCT cập nhật platform `final` bằng `build/security/security_v2.xsa`, generate
BSP và build `final1`, hoàn toàn không kết nối bo. Khi có bo, dùng bitstream mới,
LTX đúng build, ELF được build với BSP mới, rồi kiểm tra SPI/DMA/auth/idle DAC/RF.

Lệnh DAC `0x46FC` luôn comment-out; không gọi ATT_Init; `board_config.h`, `api.h`
luôn ở gốc. Không sửa các ràng buộc chân hoặc tăng gain DAC trong đợt này.

## Giới hạn cần kiểm chứng tiếp

- Nguồn entropy/TRNG thật, min-entropy và health tests cần bo.
- CDC hop đã chuyển sang XPM_CDC_HANDSHAKE (4 FF mỗi chiều, automatic ACK).
  Source clock/reset lấy từ cùng net với AES TX; payload được giữ tới khi ACK.
  Chu kỳ tối thiểu 32 source clock lớn hơn thời gian round trip handshake.
  Broad false-path cũ đã bỏ, dùng constraints scoped của XPM.
- RF/IF spectrum, idle settling, DMA qua DSP thật, rekey PER cần đo trên bo.
- Bộ ACVP/KAT ML-KEM chính thức và các thí nghiệm hai node chưa được thực hiện.

## WAV v? SD v? ??i kh?a

D?ng [SD_AUDIO_REKEY_TEST.md](SD_AUDIO_REKEY_TEST.md), decoder1.2. Menu S ??i kh?a ? ranh gi?i kh?i ?? drain c? hai DMA; gi? tr?ng th?i codec/FIR. Ch?a h? tr? commit kh?a gi?a m?t DMA ?ang active.
