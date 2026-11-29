# Thu gọn và đóng gói Git project_3 — 29/11/2026

## Phạm vi

Theo yêu cầu của chủ dự án: thu gọn project và đẩy nguồn/tài liệu lên remote hiện có `SangNmd2004/Audio_Security`, nhánh main. Chủ dự án đã xác nhận giữ public, thay yêu cầu private cũ trong SECURITY.md.

## Thu gọn trên máy

- Kiểm kê ban đầu khoảng 8,62 GiB, không tính `.git` của repo chính.
- Chọn cache/simulation và waveform WDB; đối chiếu tham chiếu/hash trước khi tác động.
- Lệnh xóa đệ quy bị cơ chế kiểm duyệt tự động chặn với thông báo “blocked by policy”; lệnh đó chưa xóa tệp.
- Phương án thực hiện là chuyển có thể khôi phục sang `D:/XilinxProjects/project_3_cleanup_backup_20261129/generated_cache/`.
- Receipt ghi 199 target chuyển được, tổng 2.313.763.379 byte (~2,155 GiB); hai thư mục pycache còn lại không bị ghi đè vì destination đã có.
- Thao tác chuyển trên cùng ổ D không giải phóng dung lượng ổ đĩa. Không gọi số byte trên là dung lượng đã được xóa khỏi ổ.
- Giữ nguồn, reports, WAV, raw board evidence, archive/checkpoint và bundle deployment. Các thư mục cache chứa file được bảo vệ không bị chuyển nguyên thư mục.
- Có bản patch các thay đổi tracked trước dọn ở `D:/XilinxProjects/project_3_cleanup_backup_20261129/working_tree_before_cleanup.patch`.

## Phạm vi commit

- Bỏ 277 file generated của `project_3.gen/` khỏi index Git, giữ cây này trên máy để không mất thay đổi riêng chưa truy nguồn.
- Nguồn, cấu hình project/IP, firmware, test, báo cáo, JSON/CSV, checker, model và dữ liệu văn bản được đưa vào commit.
- Không đưa build/cache, WAV, waveform, bit/XSA/DCP/ELF và các binary lớn đã nêu trong `.gitignore` vào lần upload này.
- Checkout PQClean giữ local; ghi upstream commit trong `docs/DEPENDENCIES.md`; bản `mlkem_src/` target vẫn được giữ trong nguồn.
- README ở gốc là hồ sơ toàn hệ thống; các báo cáo/sơ đồ và hướng dẫn review vẫn được giữ.
- Không rewrite lịch sử Git. Generated products đã có trong commit cũ vẫn tồn tại trong lịch sử.
- Payload index trước thêm các receipt cuối khoảng 98,1 MiB; đây là kích thước tệp hiện tại, không phải kích thước pack/clone hoặc toàn bộ lịch sử Git.

## Kiểm tra

- Quét heuristic không thấy credential hoặc dòng khai báo khóa hex cần review; không coi đó là một cuộc audit bảo mật hoàn chỉnh.
- Không có gitlink/submodule vô tình hoặc tệp quá ngưỡng 95 MB trong index lúc kiểm.
- Hai bộ đã seal vẫn khớp hash toàn bộ 49+71=120 file local sau dọn.
- Git chứa 47/49 file sealed matched, hai file bit/XSA giữ local; chứa 54/71 file sealed pilot, một bit và 16 WAV giữ local.
- Manifest tham chiếu file không upload được giữ nguyên. Clone repo không đủ để kiểm các artifact binary còn thiếu hoặc tự nạp kit.
- Host suite có 15/15 nhóm chức năng PASS. Kiểm LOC FAIL: có tài liệu một-file dài theo yêu cầu user và các file lịch sử vượt giới hạn; không đánh dấu toàn runner PASS.
- Không chạy Vivado build, nạp kit, đo RF hoặc thay RTL/firmware trong tác vụ dọn/đóng gói này. Các thay đổi nguồn trước đó của user được đưa vào snapshot để chia sẻ.

## Hồ sơ

`inventory_before.json`, `cleanup_candidates.json`, `approved_cache_cleanup.json`, `quarantine_receipt.json`, `publication_scan.json`, `evidence_publication_scope.json`, `host_tests.txt` ghi phạm vi và kết quả trước commit. Trạng thái commit/push và remote HEAD được ghi riêng sau khi hoàn tất.
