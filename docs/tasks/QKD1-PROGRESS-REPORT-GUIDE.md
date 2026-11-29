# Cách hoàn thiện báo cáo QKD-1 theo template môn học

Bản nháp: [QKD1-PROGRESS-REPORT-W1.md](QKD1-PROGRESS-REPORT-W1.md).
Tên đề tài đã điền; hai người làm TRNG-6 và TRNG-8 có dòng riêng, chờ họ tên/MSSV chính thức.
Nguồn kiểm tra: Jira và artifact; bổ sung đối chiếu TRNG-6/8 ngày 26/10/2026 (UTC+7).
Đây là hướng dẫn biên tập; không đưa toàn bộ trang hướng dẫn này vào báo cáo nộp.

## 1. Hoàn thiện thông tin đầu trang

1. Giữ Course, Project No và Project title đã điền.
2. Giữ Nguyễn Minh Sang — 20226718; điền họ tên/MSSV riêng cho người làm TRNG-6 và người làm TRNG-8.
3. Kỳ 21/10–25/10/2026 là dự kiến theo task W1, không phải ngày đã được bạn xác nhận.
4. Nếu giảng viên quy định kỳ khác, thay cả hai ngày và chỉ giữ kết quả trong kỳ đó.
5. Thử link Jira bằng tài khoản được phép xem của giảng viên; không dựa vào việc máy bạn mở được.

## 2. Những gì Jira xác nhận

| Ticket | Người phụ trách trên Jira | Trạng thái | Attachment quan sát được |
|---|---|---|---|
| TRNG-1 | Sang Nguyễn Minh | Done | ZIP và 3 ảnh |
| TRNG-2 | Sang Nguyễn Minh | Done | TRNG-2_board_submission.zip và 1 ảnh |
| TRNG-3 | Sang Nguyễn Minh | Done | ZIP và 3 ảnh |
| TRNG-4 | Sang Nguyễn Minh | Done | ZIP và 1 ảnh |
| TRNG-5 | Chưa gán | Done | QKD1_TRNG_de_cuong_v2.docx |
| TRNG-6 | dbach | Done | BT VXL.docx, main.c, 2 ảnh, video |
| TRNG-7 | Vũ Lê | To Do | Chưa kiểm tra attachment |
| TRNG-8 | Hùng Vũ trí | Done | Test.py, BT1 VXL.txt, BT1 VXL.png, 2.png |

Tổng snapshot: 7 Done, 1 To Do trên toàn dự án; không diễn giải là phần trăm hoàn thiện đề tài.
Theo cập nhật của bạn, người làm TRNG-6 và TRNG-8 là hai người khác nhau, ngoài phần của Sang.
Bảng đóng góp ghi riêng dbach/TRNG-6 và Hùng Vũ trí/TRNG-8; chưa suy đoán họ tên chính thức/MSSV hoặc thêm người làm TRNG-7.
Task Done và file đã upload không tự chứng minh mọi yêu cầu kỹ thuật đều đạt.
Đã đọc BT VXL.docx của TRNG-6 và Test.py của TRNG-8; chưa xem ảnh/video STM32 hay TXT TRNG-8.
DOCX mô tả Blue Pill STM32F103C8T6, CubeMX + PlatformIO, ST-Link V2 và LED PC13 mỗi 5 giây.
Đó là kết quả tác giả báo cáo, chưa kiểm chứng độc lập bằng video/source trong lần đọc này.
Test.py thiếu dấu ':' ở khai báo hàm dòng 1, Python báo SyntaxError; chưa thể ghi script chạy PASS.
Theo yêu cầu chỉ bổ sung báo cáo, giữ nguyên source và Jira.

## 3. Viết theo đúng năm mục template

- **Tóm tắt:** Giữ khoảng 5–7 câu về kết quả chính, phạm vi và giới hạn.
- **Các công việc:** Mỗi Activity nêu mục tiêu → đã làm → kết quả → ticket/hình → giới hạn.
- **Đóng góp cá nhân:** Chỉ ghi công việc thực sự thuộc từng người, có minh chứng đối chiếu.
- **Review:** Nhận xét cái đạt/chưa đạt và bài học; không lặp lại danh sách công việc.
- **TODO:** Tách vấn đề còn mở, task kỳ sau và điều kiện đạt milestone.

Bốn Activity đã nhóm sẵn: RTL/health test; firmware ZC702/thống kê; kiến trúc/STM32; đếm bit TRNG-8.
Không cần ép mỗi ticket thành một Activity riêng nếu nội dung cùng một mục tiêu.

## 4. Chọn hình minh chứng

| Hình | Lấy từ đâu? | Chú thích đề xuất |
|---|---|---|
| 1 | Ảnh RTL hoặc stimulus/assertion trong TRNG-1/3 | Source và các điều kiện kiểm tra logic |
| 2 | Ảnh terminal simulation trong TRNG-1/3 | Behavioral simulation: TRNG_LOGIC_PASS |
| 3 | Ảnh UART trong TRNG-2 | ZC702: ID đúng, rc=0, fault=0, words=8 |
| 4 | Ảnh counts trong TRNG-4 | Mẫu synthetic 1024 bit; 512 zero, 512 one |
| 5 | Ảnh từ TRNG-6 sau khi xem và xác nhận | Blue Pill/PlatformIO/LED PC13 theo tài liệu đã nộp |
| 6 | BT1 VXL.png hoặc 2.png trong TRNG-8 sau khi xem | Đếm hai mẫu synthetic; đối chiếu với Test.py còn lỗi cú pháp |

Chọn ảnh rõ chữ, thấy kết quả liên quan; ghi ngày/môi trường và ticket trong chú thích.
Một ảnh có thể phục vụ nhiều nhận xét nếu dẫn chiếu rõ; không cần chụp thêm chỉ để đủ số lượng.
Với bản Word/PDF, chèn ảnh thật thay các dòng [CHÈN HÌNH ...] trong bản nháp.
Với bản Markdown, lưu ảnh vào thư mục cạnh báo cáo rồi thêm liên kết ảnh tương đối đúng file.
Chưa cần render hoặc xuất PDF trong công việc tạo hướng dẫn Markdown này.

## 5. Đối chiếu số liệu FPGA

- Simulation: build/security/trng_week1/submission/TRNG-1/simulation.txt.
- Board: build/security/trng_week1/board_probe/result_20261025_184201.json.
- UART gốc: build/security/trng_week1/board_probe/uart_20261025_184201.txt.
- Thống kê synthetic: build/security/trng_week1/counts.json.
- NOTE board: build/security/trng_week1/submission/TRNG-2/NOTE.md.

8 word board là 8 word đọc qua MMIO; báo cáo không gọi đó là bộ mẫu đánh giá entropy.
1024 bit/512 zero/512 one thuộc mẫu synthetic, không thuộc capture 8 word board.
Không dùng số entropy trong doc PQC cũ làm số liệu đo kỳ này.

## 6. Hoàn thiện phần người làm TRNG-6 và TRNG-8

1. Điền danh tính/MSSV của hai người riêng biệt, đối chiếu đúng tài khoản Jira.
2. Với người làm TRNG-6, mở BT VXL.docx, main.c, hai ảnh/video và đối chiếu kết quả.
3. Xác nhận thông tin DOCX: Blue Pill STM32F103C8T6, PlatformIO thay CubeIDE, LED PC13; bổ sung clock/peripheral từ source/ảnh.
4. Chọn một ảnh chứng minh đúng kết quả; không tự suy ra timer jitter hoặc TRNG đã hoạt động.
5. Với TRNG-5, có đề cương chưa thay được note cá nhân; xác nhận từng người đã đọc/làm gì.
6. Giữ riêng đóng góp TRNG-8 (Hùng Vũ trí) và TRNG-6 (dbach), không gộp vào một người.
7. Với TRNG-8, ghi số đếm all-zero/alternating là kỳ vọng; chưa gọi là kết quả chạy Test.py hiện đính kèm.

## 7. Checklist trước khi nộp

- [ ] Kỳ báo cáo đúng yêu cầu; có đủ họ tên/MSSV của Sang và hai người làm TRNG-6/8.
- [ ] Hai người làm TRNG-6/8 đã xác nhận riêng phần cá nhân và mức kiểm chứng kết quả.
- [ ] Không còn chỗ [ĐIỀN ...], [BỔ SUNG ...], [CHÈN HÌNH ...] hoặc ghi chú nháp.
- [ ] Mỗi kết quả có hình/log/ticket; phân biệt simulation, mock, synthetic và board.
- [ ] Đã đối chiếu source tái sử dụng và phần có công cụ hỗ trợ trước khi nhận đóng góp.
- [ ] TRNG-7 To Do và TRNG-8 Done được ghi đúng; lỗi artifact TRNG-8 không bị che bởi trạng thái Done.
- [ ] Giảng viên truy cập được Jira/attachment hoặc có bộ minh chứng đính kèm báo cáo.
- [ ] TODO có người phụ trách, kỳ thực hiện và điều kiện kiểm tra sau khi nhóm thống nhất.
- [ ] Review/TODO ghi kế hoạch tuần 2 (27/10–02/11/2026), mốc G1 ngày 02/11; chưa biến kế hoạch thành kết quả.
- [ ] Chốt người phụ trách UART/CRC16, giao diện DMA và tham số đo/CRC trước khi triển khai.

Không thay đổi Jira hoặc đăng báo cáo chỉ vì file Markdown này đã được tạo.
