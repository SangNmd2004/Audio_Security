# TASK-007: Bổ sung ILA hopping vào project đã PASS SD

Ngày: 2026-10-15. Trạng thái: APPLIED_REOPEN_VERIFIED; chờ người dùng build bitstream/LTX.

## Mục tiêu
Dùng lại ILA DDS cũ, bổ sung hai ILA sự kiện cho hopping trên project build đã xác nhận.
Người dùng tự synthesis/implementation và tạo bitstream/LTX.

## Tài liệu và source
- Feature: `docs/features/hop-prf.md`.
- Source dùng lại: `scripts/prepare_hop_ila.tcl`, `rtl/hop_test_observer.v`,
  `scripts/security_bd_connect.tcl`, `tests/prepare_hop_ila_smoke.tcl`.
- Project: `build/security/zc702_trng/zc702_trng.xpr`, khớp nhánh SD baseline đã lưu.
- Năm file được sửa: XPR đó, BD được Vivado quản lý trong project đó,
  `docs/features/hop-prf.md`, `docs/status/STATUS.md`, phiếu việc này.
- Không chỉnh trực tiếp nội dung BD/XCI; thao tác bằng API Vivado.

## Điều kiện áp dụng
1. Inventory xác nhận clock 20/200 MHz và ILA DDS cũ có đúng hai net cần đo.
2. Smoke test PASS trên BD đã import vào bản sao, source prepare hai lần.
3. Toàn bộ endpoint dữ liệu/điều khiển cũ được giữ nguyên.

## Kiểm tra sau áp dụng
- `validate_bd_design`; xác nhận 3 ILA cũ và 2 ILA mới.
- ILA mới có probe 128-bit record + 1-bit event, depth 1024, storage qualifier bật.
- Clock source/destination đúng 20/200 MHz; FTW là net thực vào DDS.
- Kiểm tra lại sau đóng/mở project; không chạy synth/impl hoặc nạp board.

## Bất biến
Chỉ thêm đường quan sát; giữ nguyên các khóa, nonce, framing, codec và đường audio.
Lưu ý Epoch >=32-bit/rekey theo slot vẫn là GAP-01 ngoài phạm vi task này.

## Kết quả
- Người dùng xác nhận đúng XPR baseline SD trước khi áp dụng.
- TASK-006 PASS; đã áp dụng prepare vào project đó, đóng và mở lại để kiểm tra.
- `validate_bd_design` PASS; giữ nguyên endpoint của 78 net cũ.
- Có 5 ILA: 3 cũ + `hop_ila_src`/`hop_ila_dst` mới với đúng clock/probe/depth/qualifier.
- Báo cáo API: `build/security/ila_review/applied.txt`.
- Không chạy synthesis/implementation hoặc nạp board; timing/tài nguyên chờ build thực tế.
