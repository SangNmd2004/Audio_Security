# PROGRESS REPORT

**Course:** Kĩ thuật vi xử lí - 2026.1  
**Project No:** QKD-1  
**Project title:** Bộ tạo số ngẫu nhiên thực (TRNG) bằng dao động vòng/jitter trên FPGA + vi điều khiển  
**Task management page (JIRA):** [TRNG board](https://nguyenminhsang2004pv-1792582797088.atlassian.net/jira/software/projects/TRNG/boards/3)

**Members — phần công việc được báo cáo:**

| Họ và tên | MSSV | Phần phụ trách |
|---|---|---|
| Nguyễn Minh Sang | 20226718 | TRNG-9 — FPGA/ZC702 |
| Nguyễn Đức Bách | 20233274 | TRNG-10 — STM32 |

**Reported working period:** from **01/11/2026** to **08/11/2026**.
**Phạm vi:** TRNG-9 và TRNG-10; không tổng hợp đóng góp TRNG-11/12 trong bản này.
> Đối chiếu artifact TRNG-9 và bốn file TRNG-10 trong Downloads ngày 17/11; cần xác nhận ngày capture STM32 thuộc kỳ báo cáo.
> Không dùng kế hoạch giảm phạm vi ngày 17–22/11 làm tiêu chí hoàn thành hồi tố cho kỳ này.

## 1. Tóm tắt tiến độ hiện tại

Trong kỳ báo cáo, nhánh FPGA tập trung phát triển lõi TRNG ứng viên có thể chọn số RO khi build,
thực hiện XOR/lấy mẫu và xuất AXI4-Stream để chuẩn bị tích hợp DMA.
Đã kiểm tra bằng simulation cho các cấu hình 1, 4 và 8 RO; luồng 8 RO truyền 1.000.000 bit synthetic qua scoreboard.
Controller ping-pong được kiểm tra bằng 10 ca host mock; adapter Xilinx SG biên dịch ARM thành object.
Các kết quả này xác nhận phần logic và khả năng biên dịch API, chưa xác nhận DMA/capture vật lý trên ZC702.
TRNG-10 có báo cáo khảo sát hai cấu hình clock và DMA circular/ngắt half/full; metadata báo thu 1.024.000 bit.
File raw cung cấp không khớp kích thước/hash trong metadata, đồng thời metadata ghi một overcapture CC1OF; capture chưa được nghiệm thu.
Chưa có cơ sở từ hồ sơ đã đọc để kết luận hoàn thành mốc capture vật lý ≥1 Mbit trên cả hai nền tảng.

## 2. Các công việc

### Activity 1: Phát triển và kiểm tra lõi TRNG xuất AXI4-Stream

- **Liên quan:** [TRNG-9](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-9).
- **Thực hiện:** Chuẩn bị trng9_capture.sv, chọn RO_COUNT từ 1 đến 8 khi build, mặc định 8; XOR đầu ra và chia tần số lấy mẫu bằng SAMPLE_DIV.
- **Giao diện:** AXI4-Lite điều khiển/chẩn đoán, AXI4-Stream xuất word 32 bit; ID TRN2 phân biệt lõi production TRN1.
- **Kiểm thử:** XOR zero/one-hot/parity; AW/W riêng; stall AXI-Lite/AXI-Stream; packing, TKEEP, TLAST và frame cuối ngắn.
- **Kết quả:** Simulation PASS với RO_COUNT/SAMPLE_DIV lần lượt 1/2, 4/4 và 8/1; cấu hình 8 RO truyền 31.250 word synthetic qua 31 frame.
- **Kiểm tra lỗi:** RCT/APT, FIFO overflow và từ chối restart sai điều kiện; marker tổng `TRNG9_RTL_PASS`.
- **Giới hạn:** Dữ liệu bị ép trong testbench, không phải capture RO vật lý; lõi mới chưa synthesis/route hoặc tích hợp board.
- **Minh chứng:** [RTL log](../../deliverables/TRNG-9_2026-11-08/logs/rtl_tests.txt), source và NOTE trong gói TRNG-9.
- **Hình:** [CHÈN HÌNH 1: terminal XOR/STREAM/FAULT_CASE_PASS và TRNG9_RTL_PASS].

### Activity 2: Chuẩn bị controller ping-pong và kiểm tra adapter DMA SG

- **Liên quan:** TRNG-9; source trng9_pingpong.c và runner run_checks.py.
- **Thực hiện:** Quản lý ownership hai buffer qua callback; kiểm completion, chiều dài, fault, timeout và counters; dữ liệu chỉ hợp lệ sau khi toàn phiên đạt kiểm tra.
- **Kết quả host:** PASS 10 ca, gồm ca 31.250 word/31 completion mock và chín ca lỗi: timeout, DMA error, short buffer, health fault, submit/start error, counters sai, chưa done và sink error.
- **Kết quả compile:** Adapter Xilinx SG compile thành object ARM với API BSP hiện có; chưa link thành firmware dùng BSP mới của lõi TRN2.
- **Giới hạn:** Chưa có pattern DMA, cache coherency, đổi buffer hoặc capture ≥1 Mbit được kiểm chứng trên phần cứng trong kỳ này.
- **Minh chứng:** [Host log](../../deliverables/TRNG-9_2026-11-08/logs/host_tests.txt), [ARM compile log](../../deliverables/TRNG-9_2026-11-08/logs/arm_api_compile.txt).
- **Hình:** [CHÈN HÌNH 2: 10 ca host PASS và ARM_API_COMPILE_PASS, ghi rõ mock/compile-only].

### Activity 3: Khảo sát clock, DMA/ngắt và đối chiếu capture STM32

- **Liên quan:** [TRNG-10](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-10), phụ trách Nguyễn Đức Bách.
- **Mục tiêu giao trong kỳ:** Xác minh cấu hình phần cứng, so sánh các cặp clock khả thi, chuyển nhận mẫu sang DMA/ngắt và capture vật lý ≥1 Mbit.
- **Tài liệu đã đọc:** TRNG_STM32_REPORT.docx, trng_stm32_metadata.json và raw; bản metadata (1).json giống hệt bản đầu, không phải phiên capture thứ hai. Tài liệu ghi nhãn TRNG-6 nhưng nội dung là công việc STM32 tuần 2 của TRNG-10.
- **Phần cứng/tool theo tài liệu:** Blue Pill STM32F103C8T6, CubeIDE 2.2.0, CubeMX 6.18.1, FW_F1 V1.8.7; PA8 MCO nối PA0 TIM2_CH1, USART1 PA9/PA10.
- **Khảo sát tác giả báo cáo:** Config A dùng HSE→PLL làm timebase, HSI MCO làm tín hiệu đo; Config B dùng HSI→PLL làm timebase, HSE MCO làm tín hiệu đo. Chọn A theo nhận xét ổn định hơn; chưa có timestamp gốc/source để xác minh độc lập.
- **DMA theo metadata:** DMA1_Channel5, circular, halfword 16 bit, buffer 1024 mẫu chia hai nửa 512; ngắt half/full và counters own_overrun/CC1OF.
- **Capture tác giả báo cáo:** 2.000 frame ×512 bit=1.024.000 bit (128.000 byte), zero=833.492, one=190.508 (~18,60%); dropped=0, CRC errors=0, ownership overrun=0, CC1OF=1.
- **Kiểm tra file thực nhận:** Raw có 173.955 byte thay vì 128.000; SHA-256 không khớp metadata. Không dùng kích thước file này làm bằng chứng số bit nguồn.
- **Dấu hiệu cần kiểm tra:** Có 23.010 chuỗi byte EF BF BD, toàn file đọc được như UTF-8; có thể đã qua chuyển đổi text gây hỏng nhị phân. Chưa xác định nguyên nhân, không tự khôi phục hoặc loại bỏ byte.
- **Giới hạn:** Chưa có source/IOC, UART log gốc, parser/CRC đầy đủ, thời gian capture hoặc ảnh chạy trong bốn file này; DOCX không chứa hình nhúng. Chưa xác nhận mất mẫu tại nguồn bằng số CRC/sequence riêng lẻ.
- **Minh chứng kiểm tra:** [audit.json](../../deliverables/TRNG-10_artifact_review_2026-11-17/audit.json). Cần bổ sung bản raw nguyên gốc và làm rõ overcapture trước khi nhận capture hợp lệ.

| Cấu hình | Timebase/DUT theo báo cáo | TIM input prescaler | Delta min/max/mean (tick) | Tỷ lệ one theo báo cáo |
|---|---|---|---|---|
| A — được chọn | TIM2 36 MHz / HSI MCO 8 MHz | DIV8 | 0 / 36 / 35,8135 | ~18,60% |
| B — đối chứng | TIM2 64 MHz / HSE MCO 8 MHz | DIV8 | 62 / 66 / ~63,85 | 52,8%→47,1% |

Các số trong bảng là trích báo cáo Bách, chưa tính lại từ timestamp gốc. Không khẳng định stationarity, baud tuyệt đối hoặc entropy từ các mô tả này.
**Hình:** [CHÈN HÌNH 3/4: cấu hình và log capture thật của Bách khi được cung cấp; không dựng hình thay minh chứng].

## 3. Đóng góp cá nhân

| Thành viên | Công việc và kết quả có thể đối chiếu | Minh chứng |
|---|---|---|
| Nguyễn Minh Sang — 20226718 | Phụ trách TRNG-9: chuẩn bị RTL RO/XOR/divider/AXIS, kiểm tra simulation; controller ping-pong host mock PASS 10 ca và adapter SG compile ARM thành object. Source/test được chuẩn bị với công cụ hỗ trợ; chưa nghiệm thu board. | Source, NOTE, logs và offline_results.json trong TRNG-9_submission.zip |
| Nguyễn Đức Bách — 20233274 | Phụ trách TRNG-10: báo cáo khảo sát hai cặp clock, chọn Config A và thiết kế DMA circular/ngắt half/full; metadata ghi 1.024.000 bit. Đã đối chiếu tài liệu; raw thực nhận khác size/hash và CC1OF=1, nên chưa xác nhận capture sạch. | TRNG_STM32_REPORT.docx, metadata, raw; audit.json ghi các sai khác |

## 4. Review

- **Điểm đạt được:** Nhánh FPGA có source ứng viên và các phép thử tái lập được; đã kiểm tra backpressure, frame cuối và các nhánh xử lý lỗi controller.
- **Phạm vi kết quả:** 1.000.000 bit simulation và 31 completion mock kiểm tra logic số; không thay cho capture vật lý hoặc DMA ping-pong trên board.
- **Khoảng cách tích hợp:** Cần ghép lõi TRN2 vào thiết kế thực, kiểm constraints/timing và tạo bộ XSA/bit/BSP/ELF mới khớp nhau.
- **Nhánh STM32:** Đã có hồ sơ thiết kế/cấu hình và số liệu tác giả báo cáo; cần sửa tính nhất quán của bộ artifact, làm rõ CC1OF=1 và xác nhận thời điểm capture trước nghiệm thu.
- **Lưu ý dữ liệu:** Không thể đối chiếu số one/zero và entropy trên raw đang sai hash. Overcapture tại timer cần được giải thích dù metadata báo UART không mất frame/CRC.
- **Bài học:** Phải đối chiếu số mẫu tại nguồn, DMA và file; compile thành công không chứng minh runtime/cache đúng hoặc entropy đạt yêu cầu.

## 5. TODO

### a) List of remaining issues

- TRNG-9 chưa có routed build của lõi mới, pattern DMA/capture vật lý và log counters/fault trên ZC702.
- Chưa chốt đầy đủ byte order/định dạng khi xuất file và giao diện transport của lõi ứng viên.
- TRNG-10: raw thực nhận 173.955 byte, metadata 128.000 byte, hash khác; cần file nhị phân gốc, timestamp/firmware, UART log và kiểm tra CC1OF=1.
- Chưa xác nhận ngày capture STM32 thuộc 01–08/11. Thuộc tính DOCX ghi tạo/sửa 10/11, chỉ là ngày tài liệu, không chứng minh ngày đo; cần tác giả xác nhận.
- Cần xác nhận quyền truy cập Jira/attachment cho người đọc; không đưa dòng “Can't find link” vào báo cáo chính thức.

### b) List of tasks to carry out in the next period

| Phụ trách | Việc tiếp theo sau kỳ 01–08/11 | Minh chứng cần có |
|---|---|---|
| Sang | Tích hợp AXIS→DMA S2MM, kiểm tra constraints/timing, build bộ artifact khớp và thử pattern trước nguồn RO | Build metadata, test pattern DMA và counters, source/README |
| Sang | Chạy capture vật lý ≥1 Mbit, kiểm tra health/fault và số word từ nguồn→DMA→file | Raw, metadata/hash, log thời gian/lỗi, ảnh UART |
| Bách | Xuất/cung cấp lại raw nhị phân đúng phiên, đối chiếu hash/size và counters; làm rõ overcapture, bổ sung ngày đo/source/log | Raw gốc + metadata khớp, firmware/IOC, timestamp/UART log và giải thích fault/loss |
| Lê Văn Vũ | Viết RCT/APT bằng C và chạy trên PC bằng GCC; thử mẫu hằng, xen kẽ và mẫu lệch có đáp án; ghi rõ ngưỡng test và kết quả phát hiện lỗi trước khi tích hợp firmware | Source C, lệnh build/chạy, bộ mẫu có đáp án, log PASS/FAIL và ảnh terminal; ngưỡng bài test chưa phải ngưỡng nguồn vật lý |
| Vũ Trí Hùng | Hoàn thiện script đọc mẫu, kiểm tra định dạng/số mẫu/hash; chạy thống kê và phân tích collision/Markov theo phương pháp đã ghi rõ; tổng hợp bảng kết quả v1 và biểu đồ cho báo cáo | Script, fixture/đáp án, bảng expected/actual, CSV và biểu đồ; chỉ phân tích capture board đã xác minh, không kết luận entropy từ mẫu synthetic |

### c) Milestone (what to do more to reach the next milestone progress?)

Mốc liên quan là phần thu mẫu của G1 đã lên kế hoạch trước đó; bản báo cáo này chưa xác nhận mốc đã đạt.
Để nghiệm thu TRNG-9/10 theo phạm vi giao trong kỳ: có capture vật lý ≥1.000.000 bit trên mỗi nhánh,
log nhận mẫu/DMA/ngắt, cấu hình xác định, metadata/hash và số lượng/fault đối chiếu được.
Ngày hoàn tất điều chỉnh cần nhóm xác nhận; không sửa ngày lịch sử hoặc tự báo đạt G1 chỉ từ simulation.
