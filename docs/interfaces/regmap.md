# Bảng Địa Chỉ Thanh Ghi AXI-Lite (Register Map)

> **LỊCH SỬ V2 — KHÔNG DÙNG CẤU HÌNH V3.** Epoch1/commit và clock ở bảng này thuộc thiết kế cũ. Hợp đồng đang dùng: [V3](../features/rekey-v3.md); kiểm base address theo XSA/BSP đúng bundle.

Cập nhật lần cuối: 2026-10-15 | Sinh từ nguồn: [regmap.yaml](regmap.yaml)

## 1. AES_EN (Mã hóa TX & Sinh Hop TRANSEC) - `0x40020000`
| Offset | Tên Thanh Ghi | Quyền | Miền Clock | Chức năng chi tiết |
|---|---|---|---|---|
| `0x00` | `SEC_CONTROL_STATUS` | RW | 50 MHz | Bit 0: Epoch hiện tại; Bit 1: Commit strobe nạp Pending sang Active |
| `0x10-0x1C` | `SEC_TX_HOP_PENDING[0..3]` | WO | 50 MHz | 128-bit khóa TRANSEC Hop chờ kích hoạt |
| `0x20` | `SEC_CONTROL` | RW | 50 MHz | Điều khiển Commit (`0x02`) và chuyển đổi Epoch (`0x01`) |
| `0x24-0x30` | `SEC_TX_ENC_PENDING[0..3]` | WO | 50 MHz | 128-bit khóa COMSEC Payload chờ kích hoạt |
| `0x34-0x38` | `SEC_TX_SESSION_[LO/HI]` | WO | 50 MHz | 64-bit Nonce / Session Identifier cho phiên truyền |
| `0x3C` | `SEC_TX_HOP_PERIOD` | RW | 50 MHz | Chu kỳ dwell time của hop (clock ticks; mặc định 2600 @ 76.9k) |

## 2. AES_DE (Giải mã RX Loopback & Xác thực) - `0x40030000`
| Offset | Tên Thanh Ghi | Quyền | Miền Clock | Chức năng chi tiết |
|---|---|---|---|---|
| `0x10-0x1C` | `SEC_RX_ENC_PENDING[0..3]` | WO | 50 MHz | 128-bit khóa COMSEC giải mã chờ kích hoạt |
| `0x20` | `SEC_CONTROL` | RW | 50 MHz | RX Commit strobe (`0x02`) & Epoch select |
| `0x24-0x28` | `SEC_RX_SESSION_[LO/HI]` | WO | 50 MHz | 64-bit Nonce / Session Identifier kiểm tra bên thu |

## 3. FREQ_SWEEPER (DDS Synthesizer Hopper) - `0x43C00000`
| Offset | Tên Thanh Ghi | Quyền | Miền Clock | Chức năng chi tiết |
|---|---|---|---|---|
| `0x00` | `SWEEPER_CTRL` | RW | 200 MHz | Bit 0: Cho phép phát DDS; Bit 1: Kích nạp cấu hình mới |
| `0x04` | `START_FTW` | RW | 200 MHz | Tần số bắt đầu $f_{start}$ đổi sang 28-bit FTW |
| `0x0C` | `STOP_FTW` | RW | 200 MHz | Tần số kết thúc $f_{stop}$ đổi sang 28-bit FTW |
| `0x10` | `LENGTH_FTW` | RW | 200 MHz | Khoảng quét tổng $(\text{STOP} - \text{START})$ |
| `0x14` | `STEP_FTW` | RW | 200 MHz | Bước nhảy tần số giữa các kênh (63 khoảng chia) |
| `0x18` | `NUM_CHANNELS` | RW | 200 MHz | Số kênh nhảy (mặc định 63 cho bus 6-bit) |
| `0x1C` | `DWELL_TIME` | RW | 200 MHz | Thời gian dừng mỗi kênh tính theo chu kỳ xung 200 MHz |

## 4. SECURITY_TRNG (Lõi IP RO-TRNG) - `0x40050000`
| Offset | Tên Thanh Ghi | Quyền | Miền Clock | Chức năng chi tiết |
|---|---|---|---|---|
| `0x00` | `TRNG_CTRL` | RW | 50 MHz | Bật/tắt thu mẫu RO, kích trích xuất, reset bộ đếm |
| `0x04` | `TRNG_STATUS` | RO | 50 MHz | Trạng thái sẵn sàng dữ liệu (Data Ready) & cảnh báo lỗi NIST SP800-90B |
| `0x08` | `TRNG_DATA` | RO | 50 MHz | Đọc từ dữ liệu entropy 32-bit từ bộ đệm phần cứng |
