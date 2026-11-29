# Quy tắc tối ưu Token và Tốc độ Codex / AI Agent

Áp dụng cho mọi phiên làm việc trên repository này nhằm tiết kiệm token và tăng tốc độ xử lý.

## 1. Kiểm soát đầu ra lệnh (Command Outputs)
- Không chạy lệnh in ra hàng trăm dòng không kiểm soát (như dir /s, Get-ChildItem không lọc).
- Luôn giới hạn đầu ra bằng Python hoặc PowerShell (`Select-Object -First 25`).
- Kiểm thử tự động: Dùng `python scripts/run_tests.py` (in <= 30 dòng).
- Báo cáo tài nguyên: Dùng `python scripts/summarize_util.py <file.rpt>` thay vì đọc file rpt thô.

## 2. Thao tác tập tin tiết kiệm (File Operations)
- Đọc file: Luôn dùng `StartLine` và `EndLine` khi file > 50 dòng, tránh view toàn bộ file.
- Tuyệt đối không đọc: `mlkem_src/`, `build/`, `*.runs/`, `*.gen/`, `archive/`, `*.rpt`.
- Sửa code: Dùng `replace_file_content` cho đúng block cần sửa, không ghi đè toàn bộ file.

## 3. Giao tiếp ngắn gọn (Zero Redundancy)
- Báo cáo kết quả trực diện: trạng thái (PASS/FAIL), số liệu chính, và bước tiếp theo.
- Không diễn giải lại nội dung dài dòng của artifact đã tạo.
