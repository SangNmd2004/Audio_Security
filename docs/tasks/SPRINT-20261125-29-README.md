# QKD-1 — Phân công 25–29/11/2026

Hạn ba task mới đã lên kế hoạch: 23:59 Chủ nhật 29/11/2026, giờ Việt Nam.
Bách có thêm task kế tiếp có điều kiện; mỗi người tối đa một task đang làm.
Đã chốt ngày với Sang. Đây là bản giao việc để đưa lên Jira; chưa tạo/gán/sửa ticket trực tuyến.
Phiên hiện tại chưa có kết nối Atlassian. Không coi các trạng thái dưới đây là trạng thái Jira live.

## Căn cứ tiến độ đã kiểm tra

| Người / việc trước | Bằng chứng hiện có | Khoảng trống cần xử lý |
|---|---|---|
| Sang / TRNG-9 | Hai capture ZC702 ngày 22/11; Sang xác nhận đã hoàn thành và nộp đủ | Không giao lại capture; chuyển sang RCT/APT bằng C chạy trên PS |
| Bách / TRNG-10 | Sang xác nhận ngày 25/11: Bách đang làm task tuần trước | Hoàn thành task cũ trước; sau đó mới bắt đầu task RCT/APT firmware và RAM/Flash |
| Vũ / TRNG-11 | Review 23/11: 7/7 fixture đúng, payload ABCDEFGHI | --all xóa output cũ; cần sửa rồi mở rộng kiểm hồ sơ offline |
| Hùng / TRNG-12 | Review 23/11: source tính đúng; ảnh có kết quả | Thiếu fixture/output/README gốc; log overall PASS không khớp exit khi thiếu negative test |

Audit bộ STM32 cũ ngày 17/11 chỉ là lịch sử, không dùng để suy ra kết quả task Bách đang làm.
Nếu Jira có bản sửa mới hơn, đối chiếu bản đó trước; không yêu cầu làm lại phần đã có bằng chứng đạt.

## Ba nhiệm vụ mới và task kế tiếp có điều kiện cho Bách

| Người | Tiêu đề task | Kết quả phải đối chiếu | Hướng dẫn |
|---|---|---|---|
| Nguyễn Minh Sang | ZC702: RCT/APT bằng C trên PS và đo thời gian phát hiện lỗi | Host test + thực thi ARM, fault giữ qua chunk, chặn output lỗi và latency ≤5 s theo chế độ thử | [Sang](SPRINT-20261125-29-SANG.md) |
| Bách / dbach | Sau khi xong task cũ: RCT/APT firmware STM32 và đo RAM/Flash | Test thực thi trên STM32, chặn batch lỗi, bảng bộ nhớ trước/sau | [Bách — task kế tiếp](SPRINT-20261125-29-BACH.md) |
| Vũ Lê | PC: sửa lưu kết quả và tự kiểm hồ sơ capture | 7 fixture đúng; không mất output cũ; kiểm được hai bộ ZC702 có sẵn và dữ liệu lỗi | [Vũ](SPRINT-20261125-29-VU.md) |
| Hùng Vũ trí | PC: hoàn thiện bài và phân tích hai capture ZC702 | Đủ hồ sơ gốc; self-test đúng; CSV/đồ thị trên hai file thật | [Hùng](SPRINT-20261125-29-HUNG.md) |

Vũ/Hùng dùng sẵn hai phiên trong deliverables/FPGA_20261122, không chờ capture mới của Sang/Bách.
Hai bạn chỉ làm PC, không cần mượn board hoặc thống nhất giao thức UART với người khác.
Sang giữ ZC702; Bách giữ STM32. Không chuyển board, không cần thiết kế kết nối trực tiếp giữa chúng.

## Lịch thực hiện

- 25/11: giữ bản nộp cũ; xử lý lỗi review, xác nhận bộ đầu vào và chạy một ca nhỏ.
- 26–27/11: Sang làm phần ZC702; Bách tiếp tục task cũ; Vũ/Hùng làm PC trên dữ liệu có sẵn.
- 28/11: chạy lại từ README trong thư mục mới; đối chiếu file, số liệu và ảnh.
- 29/11: ba task mới nộp ZIP; Bách báo kết quả task cũ và tiến độ task kế tiếp nếu đã bắt đầu.

## Cách cập nhật Jira

1. Với Sang: tạo task mới tiếp nối TRNG-9; không sửa phạm vi hoặc yêu cầu nộp lại phần đã hoàn thành.
   Với Vũ/Hùng: đọc trạng thái và attachment mới nhất của TRNG-11/12 trước khi sửa nội dung.
2. Nếu task cũ còn mở: giữ lịch sử phạm vi cũ, cập nhật phạm vi tuần này và hạn 29/11;
   phần chưa đạt từ đợt cũ phải ghi rõ carry-over, không đổi hạn để che lịch sử quá hạn.
3. Nếu task cũ đã Done: giữ nguyên; tạo một task tiếp nối và liên kết ticket cũ.
4. Mỗi người chỉ một task đang làm của đợt này; dùng checklist trong description thay vì thêm subtask.
5. Assignee theo bảng trên; Start date=25/11/2026; Due date=29/11/2026 nếu Jira có các trường đó.
6. Không tự đặt số ticket mới hoặc báo đã gán khi chưa có phản hồi thành công từ Jira.
7. Riêng Bách: giữ nguyên task đang làm. Có thể tạo task kế tiếp ở To Do, liên kết task cũ;
   chỉ chuyển In Progress sau khi task cũ hoàn tất. Không đổi description/hạn của task cũ.
   Hạn task mới dự kiến 29/11 nếu bắt đầu kịp đợt; nếu chưa xong task cũ, chốt lại khi bắt đầu.

## Phạm vi được cắt giảm

Hoãn DMA/AXI-Stream mới, UART live mới, khảo sát ma trận RO/clock lớn, XADC/nhiệt độ,
tải CPU/ISR chuyên sâu, log 30 phút và estimator NIST. Không đổi công nghệ đang chạy chỉ để đủ tên.
Giữ CRC/sequence fixture của Vũ; không gọi dump UART ZC702 hiện tại là đã có CRC16 từng frame.
Collision/chuyển trạng thái của Hùng là thống kê mô tả, không phải kết luận min-entropy.

## Hồ sơ nộp

TEN_20261129.zip: source, README chạy lại, config, log, results.csv/JSON, dữ liệu gốc và 2–3 ảnh thật.
Gói PC thêm fixture; gói board thêm raw/metadata/hash. Test giả lập ghi SYNTHETIC/MOCK cạnh kết quả.
Nộp tiến độ nếu chưa đạt, ghi chính xác phần thiếu; không đánh Done theo số lượng ảnh hoặc file ZIP.

Nguồn: deliverables/FPGA_20261122/results.csv và metadata; build/reviews/TRNG_PC_20261123/REVIEW.md;
deliverables/TRNG-10_artifact_review_2026-11-17/audit.json. Các nguồn này không chứng minh Jira hiện tại đã được cập nhật.
