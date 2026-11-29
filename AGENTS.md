# Dự án: PQ-keyed FHSS Audio Link (Zynq-7020, ZC702)
Đọc file này trước. Rồi chỉ đọc doc của tính năng đang làm trong docs/features/.

## Cấu trúc nguồn hiện hành
- Firmware C: `firmware/src/`; header: `firmware/include/`.
- `api.h`, `board_config.h` giữ ở gốc để tương thích dependency/board.
- Công cụ rời: `tools/python/`, `tools/matlab/`, `tools/tcl/`; build/test entry point ở `scripts/`, `tests/`.
- Mapping, include flags và lưu ý Vitis: `docs/features/repository-layout.md`.
- Đường dẫn trong snapshot/report lịch sử áp dụng mốc trước sắp xếp; không sửa raw evidence để đổi đường dẫn.

## Bản đồ tài liệu
- Tổng quan kiến trúc & luồng dữ liệu: [docs/00_overview.md](docs/00_overview.md)
- Đặc tả tính năng: `docs/features/<feature>.md` (liệt kê đúng file sở hữu & giao diện)
- Thanh ghi V3: [docs/features/rekey-v3.md](docs/features/rekey-v3.md). `docs/interfaces/regmap.md`/YAML và một số API cũ là V2, không dùng thay hợp đồng V3.
- Trạng thái & lỗi đã biết: [docs/status/STATUS.md](docs/status/STATUS.md)
- Phiếu việc theo quy trình: `docs/tasks/TASK-*.md` (mẫu: `docs/tasks/TEMPLATE.md`)
- Quyết định kiến trúc: `docs/decisions/ADR-*.md`

## Lệnh vận hành
- Kiểm thử tự động gọn: `python scripts/run_tests.py` (in <= 30 dòng)
- Kiểm tra giới hạn dòng: `python scripts/check_loc.py`
- Tóm tắt báo cáo Vivado: `python scripts/summarize_util.py <file.rpt>`

## Quy tắc làm việc cho Agent
1. Đọc tối thiểu: `AGENTS.md` + 1 doc tính năng + <= 5 file mã nguồn trong phiếu việc. Không quét toàn bộ repo.
2. Tuyệt đối không đọc: `mlkem_src/`, `*.bd`, `*.xci`, `*.runs/`, `*.gen/`, log/rpt Vivado thô, dump ILA.
3. Tuân thủ giới hạn LOC: RTL <= 300/500 dòng, C <= 300/500, doc <= 120 dòng. Vượt thì tách trước.
4. Một task chỉ sửa <= 5 file. Viết hoặc cập nhật test trước khi sửa logic.
5. Cập nhật doc tính năng và `docs/status/STATUS.md` ngay khi sửa giao diện hoặc phát hiện lỗi mới.
6. Khi thiếu thông tin hoặc gặp rẽ nhánh thiết kế, hỏi người dùng; không tự suy đoán về phần cứng.

## Bất biến mật mã & hệ thống (bắt buộc tuân thủ)
- Không bao giờ tái dùng cặp (key, nonce). Nonce không được reset về 0 khi khởi động lại cùng khóa.
- `k_hop` (TRANSEC) và `k_enc` (COMSEC) là 2 khóa độc lập; đầu vào AES của PRF và CTR phải có nhãn tách miền (MSB khác nhau).
- Ranh giới đổi khóa (rekey) phải căn theo chỉ số slot thời gian; Epoch >= 32-bit.
- Phía thu không được xuất bản rõ ra DMA/audio trước khi xác thực MAC Tag thành công (RX Gating).
- `randombytes` không dùng LCG/hạt giống cố định (`0xDEADBEEF`); phải lấy entropy từ Ring-Oscillator TRNG.
- BPSK Mapper không phát sóng mang trần (CW) khi FIFO rỗng.
- Trung thực kỹ thuật: Không dùng từ "chống phá sóng", "LPI/LPD", "chuẩn Link-16/SINCGARS", "độ hoàn thiện 100%".
