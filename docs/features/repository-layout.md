# Cấu trúc mã nguồn sau sắp xếp 29/11/2026

## Thư mục

| Đường dẫn | Nội dung |
|---|---|
| `firmware/src/` | 20 file C ứng dụng/driver/audio/rekey, giữ nguyên nội dung lúc chuyển |
| `firmware/include/` | 14 header firmware tương ứng |
| `tools/python/` | Công cụ RRC, tham chiếu hopping và chuẩn bị nguồn KEM |
| `tools/matlab/` | Ba công cụ phân tích audio/ILA/hopping |
| `tools/tcl/` | Công cụ JTAG cũ |
| `scripts/` | Build, kiểm tra và vận hành dự án; entry point hiện hành giữ vị trí |
| `tests/` | Kiểm thử host/RTL và stub |
| `rtl/`, `project_3.srcs/`, `ip/`, `ip_repo/` | Giữ cấu trúc phần cứng để không đổi tham chiếu Vivado |
| `docs/legacy/` | Bốn tài liệu gốc chuyển khỏi thư mục gốc, không coi là đặc tả mới |
| `research/`, `reports/`, `archive/` | Giữ vị trí thí nghiệm và bằng chứng |

Hai header `api.h`, `board_config.h` giữ ở gốc vì là giao diện ổn định với dependency/board. `project_3.xpr`, XDC và COE giữ chỗ cũ; không tự sửa đường dẫn IP/BD hoặc build lại Vivado.

## Quy tắc đường dẫn

Compiler cần `-I<root>`, `-I<root>/firmware/include` và `-I<root>/firmware/src`; include src phục vụ các harness host nhúng app C. Không đổi logic C/H để thích nghi thư mục.

`scripts/project_paths.py` có `project_file(name)` để build/archive helper tìm C/H đúng thư mục. Tên có thành phần thư mục hoặc hai header board ở gốc vẫn được giữ đường dẫn của nó. Đường dẫn build output và dependency `mlkem_src/` không thay đổi.

Chạy công cụ ở cwd gốc dự án, ví dụ `python tools/python/generate_rrc.py`; công cụ cũ có thể ghi đè COE tại cwd nên chỉ gọi khi thực sự muốn tái tạo hệ số. Sắp xếp thư mục không tự chạy công cụ tạo nguồn/KEM/RRC hoặc nạp board.

## Kiểm chứng và lịch sử

`tests/test_repository_layout.py` kiểm năm build profile từ cwd ngoài repo: source closure, không trùng source, include flags và workspace_mutation=false. `scripts/run_tests.py` có thêm test layout và build plan.

`reports/repository_layout_20261129/layout_plan.json` ghi đường dẫn cũ/mới, commit gốc và hash trước chuyển. Thay đổi script được ghi riêng. Báo cáo/source snapshot đã seal không bị sửa để “cập nhật” đường dẫn; nếu chạy lại helper lịch sử trong reports, dùng mapping và entry point hiện hành thay vì sửa snapshot.

XPR hoặc Vitis app bên ngoài repo có thể chứa đường dẫn source tuyệt đối cũ. Build script offline đã cập nhật; không khẳng định workspace IDE bên ngoài tự cập nhật. Import/relink nguồn từ firmware khi làm việc trong IDE, không dùng một build không phù hợp làm bằng chứng cho board.

Backup branch local `backup/pre-layout-20261129` giữ mốc trước sắp xếp; không rewrite lịch sử Git và không xóa dữ liệu đo.
