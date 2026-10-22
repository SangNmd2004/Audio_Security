# Quản Lý Khóa & Chuyển Đổi Khóa (Key Management & Rekeying)
Cập nhật lần cuối: 2026-10-15 | Trạng thái: Đang nâng cấp (Sửa lỗi dùng chung khóa)

## Mục đích
Quản lý vòng đời cặp khóa mật mã: nhận `k_hop` (TRANSEC) và `k_enc` (COMSEC) từ phân hệ PQC, nạp vào thanh ghi chờ (Pending), chuyển khóa sang Active tại ranh giới an toàn không làm gián đoạn luồng âm thanh (Hitless Rekeying), và đồng bộ chỉ số Epoch.

## File sở hữu
| File | LOC | Vai trò |
|---|---|---|
| `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v` | 385 | Lưu trữ thanh ghi khóa Pending/Active, FSM chốt khóa và Epoch |
| `security_registers.h` | 21 | Định nghĩa offset thanh ghi khóa (`SEC_TX_HOP_PENDING`, `SEC_TX_ENC_PENDING`) |
| `vitis_main_custom_board.c` | 573 | Nạp khóa từ KDF xuống thanh ghi AXI và phát xung commit |

## Giao diện
- **Cổng/tín hiệu:** `slv_pending_hop[127:0]`, `slv_pending_enc[127:0]`, `slv_active_hop[127:0]`, `slv_active_enc[127:0]`, `current_epoch[0]`.
- **Thanh ghi AXI-Lite:** `0x40020010-0x1C` (Hop Pending), `0x40020024-0x30` (Enc Pending), `0x40020020` (Control).
- **API C:** `int setup_mlkem_and_trigger_fpga(void)` (xem `docs/interfaces/sw-api.md`).

## Bất biến mật mã
1. `k_hop` và `k_enc` phải là hai khóa hoàn toàn độc lập sinh ra từ HKDF với hai chuỗi info khác nhau; không bao giờ dùng chung một giá trị.
2. Quá trình đổi khóa Active chỉ được thực hiện tại ranh giới kết thúc khối âm thanh (`sample_count == 31`), tuyệt đối không đổi khóa giữa chừng khối gây vỡ bản mã.
3. Phần mềm phải kiểm tra DMA rảnh rỗi (`!dma_busy()`) trước khi nạp khóa mới.
4. Mọi mảng khóa tạm trên RAM ARM phải được xóa sạch (`security_zero`) ngay sau khi nạp xuống PL.

## Luồng hoạt động FSM
```text
[ARM: Ghi Pending k_hop & k_enc] -> [Ghi SEC_COMMIT | new_epoch vào 0x20]
  -> [FSM: Đợi khối audio hiện tại hoàn tất (sample_count == 31)]
  -> [Trạng thái ST_WAIT_KEY: chốt slv_pending -> slv_active, current_epoch <= new_epoch]
  -> [Chuyển ST_IDLE / ST_CTR_ENC với khóa mới: 0 mẫu âm thanh bị mất]
```

## Cách kiểm thử
- Mô phỏng chuyển khóa: `python tests/run_audio_rekey.py` (Kỳ vọng: PASS, không lệch mẫu tại biên rekey).
- Kiểm tra thanh ghi: Đọc lại `0x40020000` kiểm tra bit Epoch đảo trạng thái.

## Lỗi đã biết & Việc dang dở
- Lõi RTL cũ chỉ nạp 1 khóa `k_hop` vào `slv_active` và dùng chung cho cả PRF lẫn CTR; `k_enc` bị vứt bỏ trên C. (Đang khắc phục theo TASK-001).
- Epoch hiện tại chỉ là 1-bit (`0` hoặc `1`), cần mở rộng lên 32-bit theo chuẩn.

## Ngoài phạm vi
- Chưa hỗ trợ giao thức thỏa thuận khóa 2 chiều qua sóng vô tuyến (hiện đang chạy vòng lặp nội bộ kit đơn).
