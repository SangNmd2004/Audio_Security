# TASK-005: Rà soát phát hiện bảo mật và checkpoint

Ngày: 2026-10-15. Trạng thái: rà soát hoàn tất; nâng giao thức và đo board còn mở.

## Mục tiêu
Đối chiếu sáu nhận xét kỹ thuật với mã hiện tại; sửa tài liệu vừa tổ chức lại
để phân biệt lỗi v1, baseline v2 đã PASS và yêu cầu mới chưa đáp ứng.

## Tài liệu và mã nguồn liên quan
- Feature: `docs/features/duc-chain.md`; kết quả hopping kế thừa từ rà soát checkpoint.
- Năm source của đợt đối chiếu sáu nhận xét:
  1. `vitis_main_custom_board.c`
  2. `project_3.srcs/sources_1/new/aes_ccm_stream_wrapper.v`
  3. `project_3.srcs/sources_1/new/loopback_rx_wrapper.v`
  4. `project_3.srcs/sources_1/new/bpsk_mapper.v`
  5. `security_board_profile.h`
- Năm file sửa: phiếu này, `docs/00_overview.md`,
  `docs/features/hop-prf.md`, `docs/features/duc-chain.md`, `docs/status/STATUS.md`.
- Không mở `mlkem_src/`; kết luận entropy dựa trên tích hợp firmware,
  cấu hình policy, kiểm thử provider/crypto và bằng chứng baseline đã có.

## Kết quả
- Khóa hop/enc đều được dẫn xuất với nhãn riêng và nạp vào thanh ghi riêng.
- PRF có MSB khác CTR; RX chỉ RELEASE sau khi tag/header hợp lệ.
- BPSK xuất zero khi hết bit; upstream stall khi còn bit vẫn phải phát hết word đã nhận.
- Mode 1 chia toàn dải 10–30 MHz thành 63 khoảng, không còn bước cố định 10 kHz.
- DSB đúng về nguyên lý; -44 dBm chưa đủ suy ra 0 dBc.
- Đọc mã xác nhận Epoch 1-bit và commit lúc IDLE; chưa đáp ứng bất biến mới.
- ZIP checkpoint SD kiểm lại SHA-256 khớp receipt; không sửa artifact đã lưu.
- Tài liệu mới chưa Git track/commit; nguồn `regmap.yaml` không có tại gốc.

## Kiểm thử và giới hạn
- Runner gọn: 6/6 PASS; RTL security: `SECURITY_RTL_PASS`.
- LOC sau sửa: 0 FAIL, 4 WARN theo policy hiện tại; cả 5 doc sửa <=120 dòng.
- LOC policy còn lệch AGENTS.md; runner gọn chưa đại diện toàn bộ suite.
- Không thay RTL/firmware, không chạy syn/impl, không nạp board hoặc đo RF.

## Công việc tiếp theo
1. Đồng bộ feature/interface/task còn lại; xác lập nguồn thanh ghi, sửa policy kiểm tra.
2. Lưu commit cho tổ chức tài liệu sau khi rà soát; giữ ZIP baseline SD độc lập.
3. Thiết kế Epoch >=32-bit và rekey theo slot bằng task giao thức riêng, test trước logic.
4. Capture ILA hopping trên project hiện tại; người dùng tự build/nạp.
