# Sắp xếp mã nguồn project_3 — 29/11/2026

## Phạm vi thay đổi

Theo yêu cầu gom code vào folder và thu gọn thư mục gốc. Không đổi thuật toán, cấu trúc RTL/Vivado, bitstream, fixture hoặc raw board evidence. Branch local `backup/pre-layout-20261129` giữ commit trước sắp xếp.

| Nhóm | Thư mục mới | Số file |
|---|---|---:|
| Firmware C | `firmware/src/` |20|
| Header firmware | `firmware/include/` |14|
| Công cụ Python | `tools/python/` |4|
| Công cụ MATLAB | `tools/matlab/` |3|
| Công cụ Tcl | `tools/tcl/` |1|
| Tài liệu cũ ở gốc | `docs/legacy/` |4|

Tổng 46 file được chuyển. Hai header `api.h`, `board_config.h` và XPR/XDC/COE giữ gốc để bảo toàn các điểm tham chiếu board/Vivado. Không sửa file BD/XCI hoặc project IDE ngoài repo để đổi đường dẫn trong lượt này.

## Cập nhật phụ thuộc

- 31 consumer Python ban đầu được sửa đường dẫn C/H và include; bổ sung sửa các ca include dùng f-string và stub khi kiểm thử phát hiện.
- `scripts/project_paths.py` tập trung resolve source/header cho build và archive helper có danh sách tên động.
- Build plan thêm include `firmware/include` và `firmware/src`, giữ root cho hai header board và harness tham chiếu `tests/`.
- Source receipt của regression V3 lấy thêm hai thư mục firmware mới.
- Rebase các liên kết tương đối của Markdown đã chuyển; cập nhật README chính, AGENTS, feature docs, dependency notes và status.
- Thêm test layout vào runner cùng build-plan test; kiểm năm profile từ cwd ngoài repo, không nạp kit hoặc build Vivado.

42 file code đã chuyển (C/H/Python/MATLAB/Tcl) được đối chiếu byte/hash với trước chuyển. Các script/test consumer có thay đổi đường dẫn; không dùng hash source cũ để mô tả các consumer đã sửa.

## Kiểm thử và bằng chứng

Test layout được viết và ghi nhận FAIL trước di chuyển vì firmware còn ở gốc. Sau di chuyển, test layout và build plan PASS. Có bốn ca kiểm rộng hơn thất bại do thiếu include/stub; log gốc được giữ và log chạy lại ghi riêng sau khi sửa test path.

Kết quả cuối xem `validation.json`, `host_suite_final.txt`, `additional_tests.json` và `retested_failures.json`. Chỉ tính trạng thái cuối sau chạy lại; không xóa các log FAIL ban đầu. Kiểm LOC vẫn là một gate riêng, không biến thành PASS chỉ vì chức năng đạt.

Trạng thái cuối: 17/17 nhóm chức năng trong runner và 17/17 nhóm bổ sung PASS, tổng 34 nhóm; LOC FAIL. AST Python hiện hành PASS, 42 code file đã chuyển khớp byte trước chuyển và 120 file sealed khớp hash.

Hai bộ sealed matched/pilot được kiểm lại 120 file local; không thay raw data, manifest, nguồn snapshot hoặc số liệu đo. Helper lịch sử trong `reports/` vẫn phản ánh layout lúc đo; không sửa snapshot để chạy với cấu trúc mới. Dùng entry point hiện hành và mapping khi tái lập.

## Thu gọn file thừa

Lệnh xóa hai crash artifact JVM bị automatic review chặn, thông báo “blocked by policy”. Không vòng qua để thực hiện xóa. Thay bằng chuyển có thể khôi phục hai file sang `D:/XilinxProjects/project_3_cleanup_backup_20261129/old_crash_files/`.

18 log/journal Vivado/webtalk ở gốc được chuyển sang `D:/XilinxProjects/project_3_cleanup_backup_20261129/root_generated_logs/`; receipt `root_log_quarantine.json` có hash và đường dẫn. Raw UART, TRNG capture, XSA và dữ liệu đo không bị coi là rác để xóa.

Các thao tác chuyển trên cùng ổ D không giải phóng dung lượng ổ đĩa. Không tuyên bố đã xóa vĩnh viễn các bản backup. Cache được xử lý từ lượt trước theo `reports/cleanup_git_20261129/`.

## Giới hạn và sử dụng

Chưa chạy build ARM/Vivado mới hoặc board test trong tác vụ này. Build plan/host test xác nhận đường dẫn và chức năng theo mock/model tương ứng, không thay kiểm compiler/BSP/bit thật. Vitis IDE có source link tuyệt đối cũ cần import/relink từ thư mục firmware khi sử dụng; không tự sửa workspace đang có ngoài repo.

Chi tiết nguồn cũ/mới và hash trước chuyển ở `layout_plan.json`; danh sách consumer ở `updated_consumers.json`; tài liệu hiện hành ở `docs/features/repository-layout.md`. Chạy công cụ Python/MATLAB cũ với cwd gốc nếu chúng dùng dữ liệu tương đối; không tự tạo lại COE/KEM chỉ vì đường dẫn công cụ đã đổi.
