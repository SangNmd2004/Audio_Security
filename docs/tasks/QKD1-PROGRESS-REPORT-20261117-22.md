# PROGRESS REPORT

**Course:** Kĩ thuật vi xử lí - 2026.1  
**Project No:** QKD-1  
**Project title:** Bộ tạo số ngẫu nhiên thực (TRNG) bằng dao động vòng/jitter trên FPGA + vi điều khiển  
**Task management page (JIRA):** [TRNG board](https://nguyenminhsang2004pv-1792582797088.atlassian.net/jira/software/projects/TRNG/boards/3)

**Members — phần công việc được báo cáo:**

| Thành viên | MSSV | Phụ trách |
|---|---|---|
| Nguyễn Minh Sang | 20226718 | FPGA/ZC702 — TRNG-9 |
| Vũ | [Bổ sung] | Công cụ kiểm tra frame trên PC — TRNG-11 |
| Hùng | [Bổ sung] | Thống kê và biểu đồ trên PC — TRNG-12 |

**Reported working period:** from **17/11/2026** to **22/11/2026**.  
**Ngày lập báo cáo:** 27/11/2026. Kết quả được đối chiếu bằng hồ sơ và review ngày 23/11; không tính hoạt động review sau kỳ thành công việc thực hiện trong kỳ.
**Phạm vi:** Ba phần việc của Sang, Vũ và Hùng theo kế hoạch rút gọn 17–22/11; không xác nhận trạng thái Jira trực tuyến hoặc hoàn thành toàn bộ các mốc cũ.

## 1. Tóm tắt tiến độ hiện tại

Nhánh ZC702 đã thu được hai phiên dữ liệu TRNG vật lý độc lập, mỗi phiên 1.000.000 bit qua MMIO, có log, metadata và đối chiếu hash. Sang xác nhận đã nộp đủ hồ sơ của phần việc này.
Nhánh PC của Vũ đã thực hiện bộ kiểm tra frame CRC16/sequence và đáp ứng đúng kỳ vọng của cả bảy ca fixture; payload hợp lệ được khôi phục chính xác.
Nhánh PC của Hùng đã thực hiện các phép đếm bit, collision mô tả, chuyển trạng thái và biểu đồ; source cho kết quả đúng bốn bộ mẫu có đáp án.
Phần chức năng chính của hai công cụ PC đã có kết quả kiểm chứng; các điểm sửa và hồ sơ còn thiếu ở lần review được liệt kê tại mục 4–5, chưa coi hai ticket đã nghiệm thu đầy đủ.

## 2. Các công việc

### Activity 1: Thu dữ liệu TRNG vật lý và đo tốc độ trên ZC702

- **Phụ trách:** Nguyễn Minh Sang — [TRNG-9](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-9).
- **Thực hiện:** Dùng bộ build TRN1 đã đối chiếu, nguồn RO theo profile 8 cell/XOR, FCLK0 20 MHz, SAMPLE_DIV=2000; PS đọc MMIO và xuất UART sau khi thu xong.
- **Kết quả:** Hai phiên reset/nạp độc lập ngày 22/11, mỗi phiên 31.250 word ×32=1.000.000 bit nguồn; trạng thái trước stop là 0x11, fault=0, không ở chế độ simulation.
- **Dữ liệu:** Mỗi phiên có raw_bits.bin 1.000.000 byte, mỗi byte chứa một mẫu 0/1; packed.bin 125.000 byte biểu diễn cùng chuỗi bit. Đã đối chiếu raw/packed và SHA-256.
- **Đo thời gian:** XTime trên PS đo 100,102 giây/phiên, gồm startup và polling, không gồm UART dump; tốc độ khoảng 9.989,81 bit/s. Counter 1.001.024 mẫu gồm 1.024 mẫu startup không tính vào một triệu bit lưu.
- **Kiểm tra lỗi:** Năm ca firmware host mock PASS; testbench RTL PASS cho AXI/stall, startup, packing, RCT/APT, overflow và chặn đọc dữ liệu không hợp lệ. Đây là kiểm thử logic, không phải ép lỗi RO vật lý.
- **Minh chứng:** [Bảng kết quả](../../deliverables/FPGA_20261122/results.csv), [phương pháp đo](../../deliverables/FPGA_20261122/PHUONG_PHAP_DO.md), [bộ hồ sơ](../../deliverables/FPGA_20261122/README.md).

| Phiên | Bit nguồn hợp lệ | Giây thu PS | Bit/s | Bit 1 | Bit 0 | Fault |
|---|---|---|---|---|---|---|
| run01 | 1.000.000 | 100,102 | 9.989,81 | 499.780 | 500.220 | 0 |
| run02 | 1.000.000 | 100,102 | 9.989,81 | 499.520 | 500.480 | 0 |

### Activity 2: Kiểm tra CRC16, sequence và lưu payload trên PC

- **Phụ trách:** Vũ — [TRNG-11](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-11).
- **Thực hiện:** Viết chương trình Python đọc một frame hex mỗi dòng; kiểm sync, length, CRC16 và sequence; lưu report.json và chỉ xuất payload khi toàn bộ input hợp lệ.
- **CRC:** Poly=0x1021, init=0xFFFF, refin/refout=false, xorout=0; vector 123456789 cho 0x29B1.
- **Kết quả:** Bảy ca đều đúng kỳ vọng: good hợp lệ; crc_bad, missing, duplicate, reorder, short và bad_hex bị từ chối với loại lỗi tương ứng.
- **Đối chiếu:** good.hex có 3 frame, payload chính xác ABCDEFGHI, 9 byte; sáu ca lỗi không xuất payload.bin. Có fixture, CSV, log, report và ảnh chạy.
- **Phạm vi:** SYNTHETIC PC FILE TEST; kiểm bằng file fixture, chưa xác nhận UART vật lý hoặc CRC trên firmware board.
- **Minh chứng:** [Log kiểm tra lại](../../build/reviews/TRNG_PC_20261123/vu_replay.log), [review chi tiết](../../build/reviews/TRNG_PC_20261123/REVIEW.md).

### Activity 3: Thống kê bit, collision mô tả và chuyển trạng thái

- **Phụ trách:** Hùng — [TRNG-12](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-12).
- **Thực hiện:** Python tính N, n0/n1, tỷ lệ one, C/T của các cặp vị trí có cùng giá trị, bốn số đếm transition và xác suất chuyển trạng thái; xuất CSV/JSON và biểu đồ.
- **Kết quả chức năng:** Source cho kết quả đúng bốn fixture zero, alternating, blocks và biased; từ chối input rỗng và chứa ký tự ngoài 0/1. Hàng xác suất có mẫu số bằng 0 trả null/N/A.
- **Biểu đồ:** Ảnh nộp thể hiện counts.png và transitions.png đúng dữ liệu mẫu. alternating và blocks cùng tỷ lệ one/collision nhưng khác số transition.
- **Cách đối chiếu:** Review dùng fixture dựng lại từ đề để chạy source; kết quả này kiểm chứng thuật toán, không thay cho các file fixture/output gốc còn thiếu trong bộ Hùng đã gửi.
- **Phạm vi:** SYNTHETIC DESCRIPTIVE STATISTICS; không phải estimator collision/Markov NIST hoặc đánh giá min-entropy của nguồn phần cứng.
- **Minh chứng:** [Log kiểm tra lại](../../build/reviews/TRNG_PC_20261123/hung_replay.log), [review và bảng kiểm](../../build/reviews/TRNG_PC_20261123/REVIEW.md).

| Mẫu | N | n0 / n1 | C / T | n00, n01, n10, n11 |
|---|---|---|---|---|
| zero: 00000000 | 8 | 8 / 0 | 28 / 28 | 7, 0, 0, 0 |
| alternating: 01010101 | 8 | 4 / 4 | 12 / 28 | 0, 4, 3, 0 |
| blocks: 00110011 | 8 | 4 / 4 | 12 / 28 | 2, 2, 1, 2 |
| biased: 00000001 | 8 | 7 / 1 | 21 / 28 | 6, 1, 0, 0 |

## 3. Đóng góp cá nhân

| Thành viên | Công việc và kết quả đối chiếu được | Mức hoàn thành theo hồ sơ |
|---|---|---|
| Nguyễn Minh Sang | Phụ trách triển khai và kiểm thử thu TRNG trên ZC702; hai phiên thật đủ một triệu bit, fault=0; đo thời gian/throughput, kiểm dữ liệu, đóng gói source/build/log/raw/metadata. | Đạt phạm vi capture MMIO rút gọn; đã nộp đủ theo xác nhận của Sang. |
| Vũ | Phụ trách parser frame Python, CRC16/sequence, lưu payload và báo cáo; 7/7 ca đúng kỳ vọng, payload 9 byte khớp. | Đạt phần chức năng fixture; còn sửa việc --all xóa output cũ trước nghiệm thu đầy đủ. |
| Hùng | Phụ trách script thống kê, collision mô tả, transition/xác suất và biểu đồ; source đúng bốn đáp án và từ chối input sai. | Đạt phần thuật toán; còn bổ sung file gốc và sửa tính nhất quán log/exit của self-test. |

## 4. Review

- **Kết quả đạt:** Có dữ liệu thật trên ZC702 và hai công cụ PC có chức năng kiểm chứng được; giảm phụ thuộc giữa các thành viên bằng fixture có đáp án.
- **Sang:** Không cần giao lại capture đã hoàn thành. Kết quả áp dụng cho MMIO; chưa chứng minh DMA vật lý, không mất mẫu tại nguồn hoặc entropy đạt chuẩn. UART dump hiện chưa có CRC từng frame.
- **Vũ:** Lệnh --all xóa output cũ, trái yêu cầu giữ hồ sơ qua các lần chạy; cần sửa và chứng minh hai batch cùng được bảo toàn.
- **Hùng:** Bộ đã nhận thiếu fixture, README, CSV/JSON/log và PNG gốc. Khi thiếu hai negative fixture, chương trình có thể in overall PASS nhưng exit 1; cần thống nhất tiêu chí self-test.
- **Giới hạn đánh giá:** Fault=0 hoặc tỷ lệ one gần 50% không tự chứng minh entropy. Kết quả mock/fixture phải tách khỏi bằng chứng board.
- **Nguyên tắc tổng hợp:** Báo cáo phần đã làm dựa trên bằng chứng; các điểm review chưa có bản sửa xác minh vẫn được giữ mở, không tự suy ra trạng thái Done trên Jira.

## 5. TODO

### a) List of remaining issues

- Vũ: bảo toàn output và log/CSV của từng batch; bổ sung assert đúng loại lỗi cho từng negative case.
- Hùng: nộp đủ hồ sơ gốc; sửa overall/exit code, kiểm riêng empty/invalid và trường hợp thiếu fixture.
- Bách: tiếp tục task STM32 chưa hoàn thành theo xác nhận của Sang ngày 25/11; chưa có kết quả mới được đối chiếu trong báo cáo này.
- Kết nối công cụ PC với capture thật chưa được xác nhận trong kỳ này; chưa có đánh giá entropy phần cứng.

### b) List of tasks to carry out in the next period

Sang/Vũ/Hùng thực hiện đợt 25–29/11; phần Bách gồm việc chuyển tiếp và nhiệm vụ kế tiếp có điều kiện.

| Phụ trách | Công việc kỳ tiếp theo / chuyển tiếp | Kết quả cần đối chiếu |
|---|---|---|
| Sang | Task mới: RCT/APT streaming bằng C trên PS, chặn công bố phiên lỗi, đo latency. | Host test và log thực thi ARM; BOARD_RAW/TEST_INJECT tách biệt; state qua chunk đúng; latency theo phép thử ≤5 giây. |
| Vũ | Sửa bảo toàn output; thêm công cụ kiểm tính toàn vẹn hai capture ZC702 có sẵn. | 7 fixture đúng; size/hash/raw↔packed/count khớp; file hỏng bị từ chối; không thay đổi file nguồn. |
| Hùng | Hoàn thiện hồ sơ/self-test; thêm reader byte01 và phân tích hai capture ZC702 có sẵn. | CSV/JSON và PNG so sánh hai phiên; N/n0/n1 khớp metadata; phân biệt self-test và phân tích dữ liệu thật. |
| Bách — việc đang tiếp tục | Hoàn tất task STM32 tuần trước, tham chiếu TRNG-10: xác nhận cấu hình nguồn/timer, thu mẫu thực qua ngắt/DMA, kiểm lỗi và hoàn thiện hồ sơ. Giữ nguyên yêu cầu task đang làm, không giao lại phần đã đạt. | Hai phiên hợp lệ ≥1.000.000 bit/phiên theo tiêu chí cũ; raw/size/hash/metadata khớp, timestamp mẫu và công thức trích bit; log phương thức nhận, lỗi/overcapture, thời gian/bit/s và test lỗi gắn nhãn. |
| Bách — nhiệm vụ kế tiếp | Sau khi task hiện tại hoàn tất: tích hợp RCT/APT streaming bằng C trong firmware STM32, giữ state qua buffer, chặn batch lỗi và đo RAM/Flash trước–sau. Không yêu cầu thu lại toàn bộ capture tuần trước. | Fixture chạy trên STM32 có alarm/index đúng; log BOARD_RAW và TEST_INJECT riêng; fault được giữ và batch lỗi không công bố; hai báo cáo build cùng cấu hình cùng bảng chênh lệch RAM/Flash. |

Chi tiết: [phân công 25–29/11](SPRINT-20261125-29-README.md). Đây là kế hoạch tiếp theo, chưa ghi nhận là kết quả đã hoàn thành.
Riêng Bách: [task đang tiếp tục](SPRINT-20261117-22-BACH.md) và [task kế tiếp](SPRINT-20261125-29-BACH.md). Chưa xác minh được trạng thái/mã ticket hiện hành trên Jira ngày 27/11; nội dung dựa trên phân công và xác nhận của Sang, không tự gán trạng thái In Progress/Done.
Task kế tiếp của Bách chỉ bắt đầu sau task hiện tại; nếu chưa bắt đầu kịp đợt 25–29/11 thì chuyển sang kỳ sau và xác nhận hạn lúc bắt đầu, không mặc định đã được giao hạn mới trên Jira.

### c) Milestone (what to do more to reach the next milestone progress?)

Mốc tiếp theo: nghiệm thu đầy đủ hai công cụ PC, dùng được capture đã xác minh và có health test C chạy trên PS.
Để đạt mốc: hoàn tất các sửa lỗi review, tái lập từ README, đối chiếu dữ liệu/metadata và bổ sung log ARM cho task mới của Sang.
Tiếp tục hoãn DMA mới, UART live mới và khảo sát lớn; không dùng phạm vi rút gọn để tuyên bố hoàn thành hồi tố toàn bộ G1–G6 của kế hoạch ban đầu.
