# QKD-1 — Gộp việc nhiều tuần thành đợt nước rút 17–22/11/2026

Đây là nội dung sẵn để copy vào Jira; chưa sửa hoặc tạo task trực tuyến.
Nguồn: kế hoạch tuần 2–7 người dùng gửi, phân công đã xác nhận và snapshot cũ trong cuộc trò chuyện.
Chưa đọc được trạng thái Jira hiện tại; kiểm tra ticket trước khi thay nội dung để giữ kết quả/attachment đã có.
Hạn chung: hết Chủ nhật 22/11/2026, UTC+7. Mỗi người chỉ một task tổng hợp.

## 1. Cách gộp trên Jira

| Người | Ticket nên cập nhật nếu còn mở | Nội dung gộp | File mô tả để copy |
|---|---|---|---|
| Sang — ZC702 | TRNG-9 | Thu mẫu + health test + thời gian + một bảng cấu hình nhỏ | [Sang](SPRINT-20261117-22-SANG.md) |
| Bách/dbach — STM32 | TRNG-10 | Lấy mẫu thực + ngắt/DMA khả thi + kiểm tra lỗi + đo cơ bản | [Bách](SPRINT-20261117-22-BACH.md) |
| Vũ Lê — PC | TRNG-11 | CRC/sequence + lưu file tự động + báo lỗi + bảng tổng hợp | [Vũ](SPRINT-20261117-22-VU.md) |
| Hùng Vũ trí — PC | TRNG-12 | Thống kê + collision/Markov mô tả + biểu đồ + kiểm thử đáp án | [Hùng](SPRINT-20261117-22-HUNG.md) |

Không tạo thêm ticket tuần 3/4/5/6 cho cùng sản phẩm. Nếu đã có, chuyển nội dung chưa làm
vào bốn task tổng hợp, liên kết ticket nguồn và ghi lý do; không đánh Done như thể phần cũ đã đạt.
Trước khi thay mô tả: giữ bản cũ/attachment; đặt Start date=17/11, Due date=22/11.
Đầu mô tả ghi: “Giảm phạm vi theo kế hoạch nước rút; nghiệm thu theo tiêu chí mới từ 17/11”.
Nếu task đã Done, không mở lại hoặc ghi đè bằng mô tả này; tạo một task tiếp nối cho đúng người.
Các task không cần thiết chỉ đóng bằng lý do hủy/hoãn nếu workflow hỗ trợ; nếu không, ghi chú và chuyển khỏi đợt này.

## 2. Phần nào từ các tuần được gộp?

| Kế hoạch cũ | Xử lý đến 22/11 |
|---|---|
| Nguồn RO/clock, nhận dữ liệu, capture | Gộp trong task Sang/Bách, ưu tiên một cấu hình chạy thực |
| RCT/APT và ép lỗi | Gộp vào kiểm tra lỗi của hai board; test bằng nguồn giả phải có nhãn |
| Throughput/tải CPU/RAM/ISR | Chỉ giữ số mẫu/thời gian/file và RAM/Flash nếu có số build; hoãn đo CPU/ISR chuyên sâu |
| Ma trận RO/clock/prescaler/vị trí | Chỉ tối đa hai cấu hình hợp lệ nếu nền tảng đã chạy; hoãn quét vị trí và ma trận lớn |
| UART CRC16, tự lưu file, tên cấu hình, cảnh báo | Gộp thành công cụ PC của Vũ, tự nghiệm thu bằng fixture |
| Collision/Markov, biểu đồ, bảng kết quả | Gộp thành một công cụ PC của Hùng, tự nghiệm thu bằng fixture |
| So sánh polling/ngắt/DMA, XADC nhiệt độ | Hoãn; không đổi phương thức nhận đang ổn chỉ để đủ bảng |
| Nhiều lần chạy, log ≥30 phút | Giữ hai lần capture ngắn; hoãn soak 30 phút |

Sự giảm phạm vi phải được ghi trong báo cáo; không gọi mốc G1–G6 cũ đã hoàn thành.
Collision/Markov trong bài PC được giảm thành thống kê mô tả, không thay cho estimator min-entropy NIST.
Capture ≥1 Mbit vẫn là mục tiêu cuối; nếu thiếu thì chỉ nộp tiến độ, không nhận task board Done.

## 3. Làm độc lập và lịch thực hiện

- 17–18/11: Sang/Bách xác nhận bộ build/kit và một đường lấy mẫu thật; Vũ/Hùng tạo fixture đúng file hướng dẫn.
- 19–20/11: Sang/Bách chạy capture và kiểm tra lỗi; Vũ/Hùng hoàn thành test PC có đáp án.
- 21/11: chạy lại từ lệnh đã ghi, sửa lỗi, lưu log và ảnh. Hai bạn PC không chờ capture board.
- 22/11: mỗi người nộp một ZIP; Sang tổng hợp trạng thái thực tế và báo cáo giới hạn.

Vũ và Hùng dùng fixture cố định ngay trong mô tả, không cần mượn board, hỏi clock, chờ file hoặc tích hợp firmware.
Kết nối công cụ PC với dữ liệu board là phần bổ sung nếu tự đọc được định dạng; không chặn Done của bài PC đã giảm phạm vi.
Sang/Bách tự dùng tool/định dạng sẵn có của mình; không bắt buộc đợi UART protocol mới.

## 4. Nộp bài thống nhất

Mỗi ZIP chứa source hoặc commit truy cập được, README lệnh chạy, cấu hình, log gốc,
results.csv/JSON và 2–3 ảnh thật. Gói board thêm raw.bin và metadata/hash; gói PC thêm fixtures và đáp án.
Đặt tên: `TEN_20261122.zip`; giữ nhãn HARDWARE, SYNTHETIC hoặc MOCK cạnh kết quả.
Không yêu cầu slide/video riêng hoặc chụp lại hàng loạt source; ảnh chỉ cần chứng minh lệnh/kết quả liên quan.
Nếu chưa đạt một tiêu chí bắt buộc, để In Progress và ghi thiếu gì. Chưa tự upload hoặc chuyển Jira trong phiên này.
