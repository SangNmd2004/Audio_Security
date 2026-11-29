# Phụ thuộc, phạm vi Git và tái lập

Cập nhật 29/11/2026. Ghi chú đóng gói nguồn, không phải xác nhận clean-room build PASS.

## Công cụ và upstream

- Cấu trúc nguồn mới: C ở `firmware/src/`, header ở `firmware/include/`; `api.h` và `board_config.h` giữ gốc. Xem `docs/features/repository-layout.md` khi import/relink Vitis app cũ.

- Vivado/Vitis 2020.2, ZC702/xc7z020clg484-1, BSP phù hợp XSA.
- Python và thư viện theo từng script/test; không suy mọi test chỉ cần Python tiêu chuẩn.
- KAT bổ sung dùng `cryptography` và `pycryptodome`; phiên bản cụ thể được khóa trong `tests/fixtures/ccm_v3_kat.json`. Vector dự án nonce12/AAD12/payload16/tag16 không được gọi là vector do NIST cấp; mẫu ACVP NIST đính kèm chỉ kiểm hai software oracle ở kích thước riêng của nó.
- PQClean: https://github.com/PQClean/PQClean, checkout local commit `0586a824fc0d49df0b6b6e9179d8d15d06d0974f` lúc kiểm kê.
- Checkout `PQClean/` giữ local, bỏ khỏi Git dự án để tránh gitlink thiếu `.gitmodules`.
- `mlkem_src/` là bản target đã chỉnh RNG/error propagation, giữ trong gói nguồn. Không tùy tiện chạy `tools/python/prepare_mlkem_src.py`: sao chép upstream có thể thay file target ngoài các guard đang có.
- Giữ core/IP và hệ số tùy chỉnh trong `ip/`, `ip_repo/`, `project_3.srcs/`. IP AMD cần đúng tool/license.

## Artifact không upload lần này

Build/cache/run/simulation generated; WAV/WDB/VCD; bit/DCP/XSA/HDF/ELF; executable/library/object; archive ZIP và credential. Loại khỏi Git không đồng nghĩa xóa khỏi máy. Không dùng `git clean -xfd` vì có thể mất dữ liệu đo và bundle đã PASS.

`reports/` giữ báo cáo, JSON/CSV, model/checker và bằng chứng văn bản. Một số manifest tham chiếu binary ngoài repo hoặc `build/`; chỉ kiểm được hash khi có thêm artifact. `.gitattributes` giữ byte của dữ liệu đã seal; không tự chuyển line ending raw data.

Repo chỉ publish phần kỹ thuật: DATN, deliverables, Word/slide/LaTeX, bản xuất báo cáo văn xuôi và audit bảo trì được ignore, giữ local. Giữ PDF bài báo nguồn và biểu đồ kỹ thuật. README gốc là bản tổng hợp chính; các bản MD trùng và prompt bàn giao cũ đã xóa. Firmware hiện còn 19 file C; `vitis_main.c` cũ không thuộc build/test hiện hành đã loại.

## Tái lập

1. Chọn thí nghiệm và đúng manifest/source hash, đọc phạm vi và test.
2. Khôi phục dependency/artifact ngoài Git; không tự thay phiên bản thư viện/IP.
3. Tái tạo generated products. Rà đường dẫn máy cũ trong XPR; chưa xác nhận clone mới có thể build hoàn toàn độc lập.
4. Kiểm bit/XSA/BSP/ELF và SG metadata trước nạp. User tự build Vivado, jobs=1/maxThreads=1 trên máy 8 GB.
5. Checker/public fixture trước, phép đo board được cho phép sau. Production dùng KEM/session mới, không tái dùng key/nonce.
6. Giữ mọi attempt/raw evidence và phục hồi baseline; không ghi đè sealed checkpoint.

## Dọn ngày 29/11

Chọn cache/mô phỏng có thể tái tạo, bỏ qua thư mục chứa file được manifest/hash bảo vệ. Chi tiết ở `reports/cleanup_git_20261129/`. Giữ nguồn, raw board evidence, `archive/validated_runs/`, báo cáo, WAV và bundle deployment. `project_3.gen/` bỏ khỏi index Git nhưng giữ local để tránh mất thay đổi riêng chưa truy nguồn.
