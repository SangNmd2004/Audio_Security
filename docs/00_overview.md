# Tổng quan: PQ-keyed FHSS Audio Link

Cập nhật: 2026-10-15. Mốc phần cứng xác nhận: SD audio loopback, ADPCM, có đổi khóa.

## Nền tảng và miền clock
- Zynq-7020 / ZC702; board hiện dùng kiểm thử nội bộ, chưa xác nhận đường analog DAC/LO.
- Giữ logic DAC3171/PLL trong thiết kế; profile bare ZC702 bỏ khởi tạo SPI DAC/PLL.
- Clock thiết kế: FCLK0 20 MHz cho điều khiển, crypto và đường audio;
  FCLK1 200 MHz cho hopper/DDS và đường phát IF.
- Hop CDC dùng `xpm_cdc_handshake`, đồng bộ 4 FF mỗi hướng.

## Luồng chức năng
```text
ARM: ML-KEM-768 loopback -> shared secret -> HKDF -> k_hop và k_enc độc lập
     PL RO-TRNG -> xử lý entropy/DRBG -> nguồn ngẫu nhiên cho phần mềm

SD PCM16 mono -> DMA -> ADPCM encoder -> AES-CCM -> RX xác thực/gating
             -> ADPCM decoder -> FIR -> DMA -> SD WAV

k_hop -> AES PRF -> hop_index6 -> handshake 20/200 MHz -> tuning word DDS
Luồng phát số: BPSK -> bộ lọc/nội suy -> nhân DDS -> giao diện DAC3171
```

Nhánh loopback nội bộ không đi qua thu RF. KEM hiện là tự kiểm trong một nút;
chưa có trao đổi khóa được xác thực với một thiết bị từ xa.

## Giao thức bảo mật v2 hiện có
- Hai khóa AES độc lập; đầu vào PRF có nhãn `0x80`, CTR của CCM có byte đầu `0x02`.
- CCM: payload 16 byte, AAD/header 4 byte, tag 16 byte, nonce 12 byte.
- Nonce: `session64 || header32`; header: `sequence31 || epoch1`.
- RX chỉ phát dữ liệu sau khi xác thực thành công; có kiểm tra replay.
- Baseline v2 dùng PL RO-TRNG và DRBG thay LCG hạt giống cố định.
- BPSK xuất 0 khi hết bit trong bộ đệm; bước kênh tính từ toàn dải IF chia 63 khoảng.
- `SECURITY_PL_TRNG_ASSESSED=0` mặc định; firmware thử nghiệm danh định
  là cấu hình phòng thí nghiệm, chưa xác nhận entropy toàn dải điều kiện vận hành.

## Mốc kiểm chứng
- SD loopback PASS: 1,248,533 mẫu, 48 kHz, 38 lần đổi khóa.
- Từng mẫu đầu ra khớp mô hình codec/FIR độc lập và bản chạy không đổi khóa.
- CRC32 đầu ra `8c2eec53`; ADPCM là nén mất dữ liệu, không yêu cầu PCM bằng input từng bit.
- Phiếu lưu: `docs/results/sd_loopback_20261015_094207_052314.json`.
- SHA-256 ZIP lưu trữ đã được kiểm lại và khớp phiếu lưu.
- Hopping v2: mô phỏng RTL PASS; capture ILA trên board đang chờ.
- Không suy kết quả loopback thành xác nhận phổ DAC, LO, RF hoặc đường thu vô tuyến.

## Yêu cầu mới chưa được đáp ứng
AGENTS.md yêu cầu Epoch >=32-bit và đổi khóa theo chỉ số slot.
Giao thức v2 đã PASS vẫn dùng epoch1 và chốt khóa khi khối xử lý rảnh.
Cần task nâng cấp giao thức và kiểm thử hồi quy riêng trước khi tuyên bố đáp ứng yêu cầu mới.

## Ràng buộc board
- Giữ lệnh ghi DAC3171 `0x46FC` ở trạng thái comment; không gọi `ATT_Init`.
- `board_config.h` và `api.h` tiếp tục nằm tại thư mục gốc.
- Dải 10–90 MHz là IF. Khi có mixer và LO 2.47 GHz, RF DSB là `LO +/- IF`.
- Tài nguyên, timing và số đo RF phải gắn đúng build và cấu hình đo.
