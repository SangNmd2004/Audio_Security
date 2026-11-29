# Tổng quan hệ thống ZC702

Cập nhật tài liệu 29/11/2026; số liệu phần cứng đến 26/11/2026. Bản kỹ thuật đầy đủ: [README](../README.md).

## Kiến trúc hiện hành

- Zynq-7020/ZC702, một nút loopback số; clock danh định 20/200 MHz.
- ARM: SD/FatFS, DDR, DMA SG, ML-KEM-768 cục bộ, HKDF và scheduler rekey.
- PL: ADPCM, AES-CCM TX/RX gating, FIR, AES-PRF, CDC và DDS.
- Đường audio: SD PCM → DDR/DMA → ADPCM → CCM → RX xác thực → ADPCM/FIR → DMA → WAV.
- Nhánh phát BPSK/DUC/DDS chưa được phép loopback này chứng minh là đường RF hoàn chỉnh.

## Giao thức V3

- Epoch, sequence và slot mỗi trường 32 bit; AAD 12 byte, payload ADPCM 16 byte, tag 16 byte.
- Nonce `session64 || sequence32`; sequence không reset khi rekey.
- Khóa enc/hop tách vai trò qua HKDF, session/epoch và direction.
- TX switch bank theo target slot; frame đang xử lý giữ key/header đã chốt.
- RX chỉ RELEASE sau xác thực và chỉ promote pending sau frame epoch mới hợp lệ.
- DMA SG dùng pool hữu hạn, kiểm ownership/cache, EOF/tail và điều kiện publish WAV.

## Điểm vào kỹ thuật

- [V3](features/rekey-v3.md), [SG/rekey](features/streaming-rekey.md), [SD worker](features/sd-multibuffer.md).
- [Hopping](features/hop-prf.md), [DDS matched](features/dds-matched.md), [phép đo tích hợp](features/integration-measurement.md).
- [Layout](features/repository-layout.md), [phụ thuộc/artifact](DEPENDENCIES.md), [trạng thái](status/STATUS.md).

## Phạm vi đã kiểm

Có board baseline/rekey, negative control, file lớn/EOF, capture hopping, đối chứng DDS và so WAV theo mô hình codec/FIR. Không suy dữ liệu đúng sau ADPCM thành nén lossless. KEM chưa là handshake peer; chưa xác nhận RF, audio live, PFS hoặc chứng nhận entropy. Số đo dùng các bit/cohort riêng theo từng receipt; không gộp hoặc dùng slack của một build cho build khác.

`api.h`, `board_config.h`, XPR/XDC/COE giữ ở gốc; firmware C/H ở `firmware/src` và `firmware/include`. Các đặc tả V2 còn lại là lịch sử, không dùng thay wire/thanh ghi V3. Word/slide/DATN và audit bảo trì giữ local, không thuộc bản Git kỹ thuật.
