# PROGRESS REPORT

**Course:** Kĩ thuật vi xử lí - 2026.1  
**Project No:** QKD-1  
**Project title:** Bộ tạo số ngẫu nhiên thực (TRNG) bằng dao động vòng/jitter trên FPGA + vi điều khiển  
**Task management page (JIRA):** [TRNG board](https://nguyenminhsang2004pv-1792582797088.atlassian.net/jira/software/projects/TRNG/boards/3?filter=&groupBy=none)

**Members:**

| Họ và tên | MSSV |
|---|---|
| Nguyễn Minh Sang | 20226718 |
| [HỌ TÊN NGƯỜI LÀM TRNG-6 — tài khoản dbach] | [ĐIỀN MSSV] |
| [HỌ TÊN NGƯỜI LÀM TRNG-8 — tài khoản Hùng Vũ trí] | [ĐIỀN MSSV] |

**Reported working period:** from **21/10/2026** to **25/10/2026**.
> Kỳ dự kiến theo task tuần 1; xác nhận lại trước khi nộp.
> Đối chiếu bổ sung Jira/artifact ngày 26/10/2026; trạng thái hiện tại không tự xác định ngày hoàn thành trong kỳ.

## 1. Tóm tắt tiến độ hiện tại

Trong kỳ báo cáo, nhóm tập trung rà soát kiến trúc TRNG và chuẩn bị các thử nghiệm nền tảng trên FPGA/vi điều khiển.
Nhánh FPGA tái sử dụng module RO-TRNG hiện có trên ZC702, kiểm tra logic AXI4-Lite và RCT/APT bằng simulation.
Firmware thử đã build bằng Vitis/BSP và chạy trên ZC702, đọc đủ 8 word qua MMIO, ID đúng và không báo fault trong lần thử.
PoC thống kê trên PC dùng mẫu synthetic 1024 bit, đếm được 512 bit 0 và 512 bit 1.
Jira ghi nhận TRNG-1 đến TRNG-6 và TRNG-8 Done; TRNG-7 vẫn To Do. Tài liệu TRNG-6 mô tả thử LED PC13 trên STM32; script TRNG-8 đính kèm còn lỗi cú pháp.
Các kết quả hiện tại chưa đủ để kết luận min-entropy, chất lượng nguồn trên toàn dải vận hành hoặc hoàn thiện đánh giá NIST.

## 2. Các công việc

### Activity 1: Rà soát RTL và kiểm tra RCT/APT bằng simulation

- **Liên quan:** [TRNG-1](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-1), [TRNG-3](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-3) — Done.
- **Thực hiện:** Rà luồng RO/XOR → lấy mẫu → RCT/APT → packer → FIFO → AXI4-Lite → PS; ghi nhận clock/reset và AXI handshake.
- **Kiểm thử:** Dùng testbench với mẫu xen kẽ, all-one và mẫu lệch; kiểm tra startup, packing, RCT/APT và overflow.
- **Kết quả:** `TRNG_LOGIC_PASS`; RCT assertion kiểm tra fault tại mẫu 41 của chuỗi all-one, APT assertion kiểm tra phát hiện mẫu lệch.
- **Minh chứng:** Source, note, simulation log và ảnh đã đính kèm các ticket.
- **Giới hạn:** Testbench ép dữ liệu số vào nguồn mẫu, không đo jitter/entropy vật lý.
- **Hình trong báo cáo:** [CHÈN HÌNH 1: stimulus/assertion hoặc luồng RTL; HÌNH 2: simulation PASS].

### Activity 2: Thử firmware đọc TRNG trên ZC702 và thống kê mẫu

- **Liên quan:** [TRNG-2](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-2), [TRNG-4](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-4) — Done.
- **Chuẩn bị:** Đối chiếu XSA/bitstream/PS init, tạo BSP từ XSA và build ELF32 ARM bằng Vitis/XSCT 2020.2.
- **Firmware:** Kiểm tra ID, startup/available, SIM, fault và timeout; loại bỏ buffer khi phiên đọc lỗi. Host mock PASS 10 ca.
- **Kết quả board:** UART nhận `rc=0 id=54524E31 status=00000011 fault=00000000 words=8`; verifier `BOARD_TRNG_MMIO_PASS`.
- **Kết quả PC riêng:** Mẫu deterministic synthetic 1024 bit, zero=512, one=512, tỷ lệ one=0.5; không lấy từ 8 word board nêu trên.
- **Minh chứng:** TRNG-2_board_submission.zip và ảnh UART; TRNG-4_submission.zip và ảnh số đếm đã có trên Jira.
- **Giới hạn:** 8 word chỉ xác minh đọc MMIO trong lần thử; tỷ lệ 0/1 của mẫu synthetic không chứng minh entropy phần cứng.
- **Hình trong báo cáo:** [CHÈN HÌNH 3: UART board với 8 word; HÌNH 4: thống kê có nhãn synthetic].

### Activity 3: Tìm hiểu kiến trúc và làm quen môi trường vi điều khiển

- **Liên quan:** [TRNG-5](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-5), [TRNG-6](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-6) — Done trên Jira.
- **Nội dung:** Đọc đề cương, tìm hiểu kiến trúc và chuẩn bị môi trường vi điều khiển; thử ví dụ GPIO cơ bản.
- **Hồ sơ đã nộp:** TRNG-5 có QKD1_TRNG_de_cuong_v2.docx; TRNG-6 có BT VXL.docx, main.c, hai ảnh và một video.
- **Theo BT VXL.docx đã đọc:** Dùng Blue Pill STM32F103C8T6; cấu hình bằng STM32CubeMX, build bằng VS Code/PlatformIO với framework STM32Cube/HAL 1.8.7; nạp qua ST-Link V2.
- **Kết quả tác giả báo cáo:** LED PC13 nhấp nháy mỗi 5 giây. Tác giả dùng PlatformIO vì không tải được STM32CubeIDE từ st.com; không ghi thành đã sử dụng CubeIDE.
- **Mức kiểm chứng:** Đã đọc nội dung DOCX và xác nhận có main.c, ảnh/video đính kèm; chưa xem ảnh/video hoặc đối chiếu source để xác minh độc lập hành vi LED.
- **Phân công:** TRNG-6 do tài khoản dbach thực hiện, là người khác với người thực hiện TRNG-8; họ tên chính thức/MSSV chờ bổ sung.
- **Hình trong báo cáo:** [CHÈN HÌNH 5: build PlatformIO/LED PC13, sau khi kiểm tra ảnh/video TRNG-6].

### Activity 4: Tìm hiểu health test và viết chương trình đếm bit cơ bản

- **Liên quan:** [TRNG-8](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-8) — Done trên Jira, do tài khoản Hùng Vũ trí thực hiện, khác người làm TRNG-6.
- **Artifact đã nộp:** BT1 VXL.txt, BT1 VXL.png, 2.png và Test.py. Đã tải/đọc Test.py, chưa xem nội dung hai ảnh và TXT.
- **Nội dung source:** Hàm đếm tổng bit, số 0, số 1 và tỷ lệ bit 1; gọi với hai chuỗi synthetic `00000000` và `01010101`.
- **Kết quả kỳ vọng từ mẫu:** All-zero: 8 bit, zero=8, one=0, tỷ lệ one=0%; alternating: 8 bit, zero=4, one=4, tỷ lệ one=50%. Đây chưa phải output xác nhận từ script đính kèm.
- **Kiểm tra artifact:** Phân tích cú pháp bằng Python báo `SyntaxError: expected ':'` ở dòng `def kiem_tra_bit(chuoi)`; phiên bản Test.py đính kèm chưa chạy được.
- **Review:** Ghi nhận đã nộp source và minh chứng, nhưng trạng thái Done chưa tương đương script chạy PASS. Chỉ báo cáo lỗi, chưa sửa artifact hoặc Jira.
- **Hình trong báo cáo:** [CHÈN HÌNH 6: ảnh đếm bit TRNG-8 sau khi xem; ghi rõ cần đối chiếu với phiên bản source bị lỗi cú pháp].

## 3. Đóng góp cá nhân

| Thành viên | Công việc và kết quả có thể đối chiếu | Minh chứng |
|---|---|---|
| Nguyễn Minh Sang — 20226718 | Phụ trách TRNG-1/2/3/4: tái sử dụng/rà soát RTL, simulation health test, thử firmware MMIO trên ZC702, PoC thống kê synthetic | Ticket, source, log và attachment tương ứng |
| Người làm TRNG-6 — dbach; [họ tên/MSSV] | Chuẩn bị môi trường STM32; tài liệu mô tả Blue Pill STM32F103C8T6, CubeMX/PlatformIO, nạp ST-Link V2 và LED PC13 mỗi 5 giây. Đã đối chiếu nội dung DOCX; hành vi LED chưa được kiểm chứng độc lập bằng video/source. | TRNG-6: BT VXL.docx, main.c, hai ảnh và video |
| Người làm TRNG-8 — Hùng Vũ trí; [họ tên/MSSV] | Viết source đếm tổng bit, zero/one và tỷ lệ one với hai mẫu synthetic. Kỳ vọng all-zero: 8/0 bit zero/one; alternating: 4/4. Đã đọc Test.py và kiểm tra cú pháp: thiếu ':' dòng 1, nên chưa xác nhận chạy PASS. | TRNG-8: Test.py, BT1 VXL.txt, BT1 VXL.png và 2.png; chưa xem nội dung TXT/ảnh |

Không sử dụng số giờ ước lượng trong mô tả task làm số giờ thực tế; chỉ bổ sung thời gian nếu có ghi chép.
Source FPGA được tái sử dụng từ module đã có; thành viên phụ trách cần rà soát source/log và mô tả đúng phần tự thực hiện/có công cụ hỗ trợ.

## 4. Review

- **Điểm đạt được:** Có mô phỏng RTL/health test, host mock và lần đọc MMIO thực tế trên ZC702; TRNG-6 có hồ sơ môi trường STM32, TRNG-8 có source đếm bit mẫu.
- **Khoảng cách đến tuần 2:** Lần đọc 8 word chưa chứng minh DMA ping-pong ổn định hoặc thu ≥1 Mbit; thống kê synthetic chưa thay được capture vật lý.
- **FPGA:** RTL hiện có xuất thanh ghi AXI4-Lite, nên đường stream sang DMA và cơ chế chọn số RO cần được thiết kế/kiểm tra riêng trước tích hợp.
- **STM32:** Cần xác minh clock/peripheral của kit thực tế trước khi so sánh cặp clock và chuyển sang DMA/ngắt; LED blink chỉ là bước làm quen môi trường.
- **Truyền dữ liệu/phân tích:** Chưa có minh chứng UART framing/CRC16, kiểm tra mất dữ liệu, collision/Markov đối chiếu dữ liệu có đáp án trong báo cáo này.
- **Chất lượng minh chứng:** DOCX TRNG-6 là kết quả tác giả báo cáo; Test.py TRNG-8 còn lỗi cú pháp. Trạng thái Done không thay cho kiểm chứng; chưa chỉnh sửa artifact theo yêu cầu.
- **Phân công:** Người làm TRNG-6 và TRNG-8 là hai người riêng. Bổ sung họ tên/MSSV và chốt người phụ trách UART/CRC16, không tự gộp đóng góp.

## 5. TODO

### a) List of remaining issues

- Xác nhận họ tên/MSSV hai người làm TRNG-6/8; đối chiếu ảnh/video và phiên bản source, ghi nhận lỗi cú pháp Test.py mà chưa tự sửa.
- Chưa có bằng chứng thu ≥1 Mbit từ từng nhánh phần cứng, DMA ổn định, CRC16/sequence hoặc kiểm chứng collision/Markov trong phạm vi báo cáo này.
- Chưa chốt giao diện TRNG→DMA, tham số chọn RO/clock, định dạng capture và đầy đủ tham số CRC16; không mặc định phần cứng đã hỗ trợ.
- Chốt người phụ trách từng đầu việc tuần 2 và phạm vi TRNG-7; kiểm tra quyền giảng viên xem Jira/attachment.

### b) List of tasks to carry out in the next period

**Tuần 2: 27/10–02/11/2026.** Các mục sau là kế hoạch, chưa phải kết quả đã đạt.

| Đầu việc | Nội dung cần thực hiện | Kết quả cần đối chiếu |
|---|---|---|
| FPGA | Nhiều RO có chọn số RO, XOR, chia tần số lấy mẫu; tích hợp DMA ping-pong | Source/cấu hình, test handshake và log vận hành ổn định; capture vật lý ≥1 Mbit, trạng thái fault rõ |
| Vi điều khiển | Khảo sát/chọn cặp clock tốt nhất theo tiêu chí đã thống nhất; chuyển DMA/ngắt | Bảng so sánh cấu hình và dữ liệu thực đo, log DMA/ngắt; capture vật lý ≥1 Mbit |
| UART/transport | Đóng khung UART + CRC16; kiểm tra mất dữ liệu | Đặc tả frame/CRC, sequence và số lượng dữ liệu; thử lỗi CRC, thiếu/lặp/thứ tự frame |
| Phân tích | Thêm collision và Markov; kiểm chứng bằng dữ liệu có đáp án | Source, nguồn bộ dữ liệu, đáp án tham chiếu và bảng kết quả/sai số theo tiêu chí thống nhất |

Phân công đề xuất để nhóm chốt: Sang phụ trách FPGA; người làm TRNG-6 phụ trách STM32; người làm TRNG-8 phụ trách phân tích; UART/CRC16 chưa chỉ định.

### c) Milestone

**G1 — hạn 02/11/2026:** Hoàn thành các đầu việc tuần 2 theo kế hoạch trên, có minh chứng tái lập được.
Điều kiện kiểm tra: mỗi nhánh FPGA/STM32 có capture vật lý ≥1 Mbit, log DMA/fault; UART có kiểm tra CRC16/sequence; collision/Markov đối chiếu được dữ liệu có đáp án.
Hồ sơ G1 gồm source/build/cấu hình, mẫu gốc với số bit và bit order, log, ảnh và hướng dẫn chạy. Không kết luận entropy/NIST chỉ từ dung lượng mẫu hoặc CRC đúng.
