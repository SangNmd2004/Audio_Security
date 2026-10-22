# TASK-012: Báo cáo tiến độ LaTeX tuần 2

Ngày chốt số liệu: 2026-10-15. Trạng thái: hoàn tất nội dung và kiểm tra PDF 24 trang.

## Mục tiêu
Viết lại Slide_HUST_Week2.tex từ ý tưởng tới tiến độ thực, bám đề cương V3,
phân biệt mục tiêu nghiên cứu, kết quả host/RTL, board và chứng nhận tiêu chuẩn.

## Phạm vi đọc
Feature: docs/features/hop-prf.md; STATUS.md và receipt kết quả có cấu trúc.
User yêu cầu đọc trực tiếp DATN/De_cuong_do_an_tot_nghiep_v3.pdf.
Source mẫu: Slide_HUST_Week2.tex, Slide_HUST.tex và beamerthemeHUST.sty.
Không mở các nguồn/loại file bị AGENTS.md cấm.

## File sửa (5)
- DATN/Slide_HUST_Week2.tex
- DATN/week2_idea.tex
- DATN/week2_architecture.tex
- DATN/week2_results_plan.tex
- Phiếu này

## Ràng buộc nội dung
- Bỏ các khẳng định thiếu bằng chứng từ slide cũ về RF, benchmark và chuẩn hệ thống.
- Hai engine TX riêng, CCM, KEM một nút, rekey giữa khối DMA có khoảng nghỉ.
- SD PASS: 1,248,533 mẫu/48 kHz/38 rekey, baseline_equal=true.
- NIST tool: self-tests và bộ capture/restart danh định; ASSESSED=0, không phải chứng nhận ESV.
- Timing path -0.267 ns do người dùng báo; chưa chốt hopping v2 trên board.
- So sánh tính năng có nguồn, không khẳng định vượt trội hiệu năng khi chưa benchmark.

## Kiểm tra trình bày
UTF-8, font có tiếng Việt; giữ theme HUST, sửa khoảng trống trong file deck.
Chia nội dung để mỗi file <=120 dòng, không sửa theme dùng chung.
Biên dịch portable Tectonic/XeTeX, xem PDF, kiểm tra overflow/missing glyph và nguồn dẫn.
Bản slide cũ được sao lưu tại build/slides_week2/Slide_HUST_Week2.original.tex.

## Kết quả bàn giao
- Deck: DATN/Slide_HUST_Week2.tex, dùng ba file nội dung cùng thư mục.
- PDF: build/slides_week2/Slide_HUST_Week2.pdf (24 trang, khổ 16:9).
- Engine: Tectonic 0.17.0 / XeTeX; font Arial/Consolas được nhúng trong PDF.
- Không có Overfull/Underfull box, missing glyph hoặc font warning trong TeX log.
- Đã xem toàn bộ contact sheet và trang bìa, sơ đồ, bảng entropy ở kích thước lớn.
- Receipt kiểm tra: build/slides_week2/qa.json; source UTF-8, mỗi file <=120 dòng.
- Giữ nguyên theme dùng chung; không thay đổi firmware/RTL hoặc chạy lại test phần cứng.
