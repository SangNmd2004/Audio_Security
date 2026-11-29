# Kế hoạch từ hiện tại đến khi hoàn thành đồ án ZC702

Ngày lập: 26/11/2026. Mục tiêu hiện tại: hoàn thành nghiên cứu đối chứng và hệ thống tích hợp ở miền số, chưa gồm DAC/LO/RF.
Ưu tiên cập nhật: đối chứng DDS cùng độ rộng → đo phần cứng → phân tích → chốt đóng góp → báo cáo/slide → demo. PRF/replay là nhánh tùy chọn nếu cần kết luận overhead riêng. Chưa có ngày bảo vệ nên thời lượng là dự kiến, không phải hạn hoàn thành cam kết.

## 1. Phạm vi và kết quả cuối cần đạt

- Một hệ thống ZC702 chạy audio từ SD qua nén, mã hóa/xác thực, loopback số và rekey; đầu ra đúng mô hình.
- Một bài báo chính được tái dựng và so sánh có điều kiện trên cùng kit; dùng số liệu để nêu cả ưu và nhược điểm.
- Bảng tài nguyên, thời gian và bằng chứng phối hợp PRF/rekey/DMA; phân biệt số đo, mô phỏng và số tính toán.
- Báo cáo, slide, demo và gói nguồn/vector/log/WAV/hash để người khác kiểm lại.
- Chốt mục tiêu chính thức với người hướng dẫn theo phạm vi miền số. Nếu yêu cầu bắt buộc truyền vô tuyến hai đầu, phải lập thêm giai đoạn RF; không dùng kết quả số để nhận đã hoàn thành yêu cầu đó.

## 2. Phần đã hoàn thành — dùng lại, không làm lại từ đầu

| Hạng mục | Bằng chứng hiện có |
|---|---|
| Tái dựng Beritelli BPSK/DDS | Có RTL/model/giả thiết; 12.288 mẫu trên kit khớp mô hình |
| So DDS cùng đầu vào/clock | 16.384 cặp đầu ra; resource 11 LUT/10 FF và 66 LUT/202 FF; SFDR số một tone 76,64/90,22 dBc |
| Chi phí phần cứng engine PRF | 2.227 LUT, 1.693 FF; hierarchy trên đúng bitstream đã đối chiếu hash |
| Kiểm lại rekey trên bit hiện tại | 3 cặp pilot; 9 rekey đúng slot; không lỗi MAC; baseline cuối PASS |
| Audio đầu ra trên PC | 16 WAV AR0105–AR0120 được backup và so từng mẫu, không có mẫu sai |
| Bộ đo hệ thống trước đó | 30 cặp ngày 19/11 đã hoàn tất; giữ riêng bit/cohort và lỗi mount, không gộp với pilot mới |

DDS đã có thêm đối chứng cùng P10/W10 trên kit: 32.768 cặp/8 cửa sổ, paper và IP vendor đều 0 bit sai; tài nguyên 11 LUT/10 FF và 11 LUT/43 FF, cùng 0,5 BRAM. Cả hai chế độ pilot rekey đều bật PRF nên chưa đo được ảnh hưởng riêng của PRF trực tiếp.
Trạng thái cuối: baseline AR0121 PASS và dừng sạch, COM3 nhả; SD ở kit. AR0121 mới kiểm CRC/model trên board, chưa so mẫu trên PC. Nhánh PRF/replay vẫn tùy chọn, chưa có RTL hoặc số đo mới.

## 3. Chặng đang thực hiện — DDS cùng độ rộng

Đã dựng biến thể DDS Compiler P10/W10 so với lõi tái dựng P10/W10,SEL0,cùng TW/clock;3tone và quét1024TW.
Real-IP simulation PASS599934mẫu;user đã build,đã nạp và capture đủ32768cặp;8CSV phân tích lại PASS. Ba tone10,35/14,26/29,49MHz có SFDRpaper76,642/IP75,533dBc;không sửa cấu hình production P28/W12.
Gate đo đã hoàn thành: [báo cáo và CSV đã chốt](../reports/dds_matched_board_20261126/REPORT.md). Tiếp theo tạo biểu đồ tài nguyên/phổ từ dữ liệu thật,phân tích đánh đổi và chốt đóng góp;công bố rounding/representation/phase-output/pipeline còn khác.

## 4. Nhánh tùy chọn — Khóa thiết kế đối chứng PRF/replay

**Chỉ mở nếu cần đo overhead PRF riêng; dự kiến 1–2 buổi thiết kế.**

1. Xác định đúng điểm yêu cầu PRF, điểm hop_index/hop_valid và quan hệ epoch/slot trong V3.
2. Dựng S0: phát lại trace hop tính sẵn; S1: tính AES-PRF trực tiếp. Giữ cùng đường audio, clock, dải IF và lịch rekey.
3. Khóa trace/fixture công khai cho phép thử. Không xuất hoặc cố định khóa COMSEC production chỉ để làm hai chuỗi hop giống nhau; khóa mã hóa và session phải mới mỗi lượt.
4. Giải quyết khác biệt phiên KEM: một fixture hop dùng cho hai nhánh phải được tách rõ khỏi chế độ production. Không giả định hai phiên ngẫu nhiên tự tạo cùng chuỗi hop.
5. Định nghĩa hai phép đo: thời gian tính PRF/đọc trace riêng; ảnh hưởng lên toàn luồng với lịch phát hop được căn giống nhau. Ghi riêng độ trễ release nếu có.
6. Tính cả ROM/BRAM, logic đọc và điều khiển replay. S0 phải thực sự ngừng tính PRF; chỉ đổi đầu ra bằng mux khi AES vẫn chạy chưa phải đối chứng PRF-off.

**Điều kiện hoàn thành:** có hợp đồng đo ghi rõ input, trace, epoch/slot, thời điểm hop, ranh giới timing và resource; có cách kiểm hai nhánh tương đương về chức năng. Nếu không bảo đảm được, ghi điểm chặn và điều chỉnh phạm vi trước khi kết luận overhead PRF.

## 5. Chặng 2 — Triển khai và kiểm thử trên PC

**Dự kiến 1–2 buổi; chưa nạp kit.**

1. Tạo nhánh benchmark riêng; giữ source/bundle production đã PASS để phục hồi. Giới hạn thay đổi ở bộ chọn nguồn hop và công cụ đo cần thiết.
2. Viết model, checker và test trước khi sửa logic. Kiểm cùng hop_index, thứ tự, epoch/slot; reset/CLEAR, rekey, wrap và kết thúc trace.
3. Trace thiếu, EOF ngoài dự kiến hoặc bỏ/lặp event phải báo lỗi; không lặp trace âm thầm để che thiếu dữ liệu.
4. Phân biệt test mật mã bằng fixture công khai với chạy KEM production; không suy kết quả benchmark thành chứng minh an toàn mới.

**Điều kiện hoàn thành:** các ca chức năng và chèn lỗi đều đúng; checker phát hiện sai trace/event; có hash nguồn/fixture và tài liệu cách chạy. Không ảnh hưởng RX gating, sequence, nonce, codec/FIR hoặc luồng DMA đang có.

## 6. Chặng 3 — Chuẩn bị project, build và pilot trên kit

**Dự kiến 1–2 buổi, chưa tính thời gian chờ build.**

1. Chuẩn bị project đo dùng cùng part/clock/ràng buộc và cùng mức quan sát cho S0/S1. Tách chi phí ILA/harness khỏi khối cần so.
2. Người dùng tự build Vivado: một tác vụ nặng mỗi lần, jobs=1, maxThreads=1. Không nới clock hoặc thêm false path chỉ để tạo kết quả thuận lợi.
3. Xuất bit/LTX/XSA khớp nhau; ghi timing theo đúng run. Nếu bỏ bước agent kiểm lại theo yêu cầu user, ghi rõ chưa kiểm độc lập.
4. Nạp và xác nhận live probe/metadata, cùng trace và thời điểm hop; chạy 3 cặp pilot S0/S1, đảo thứ tự đã khóa trước.
5. So raw UART/capture với model, kiểm mẫu/block/frame/sequence, MAC và sự kiện rekey; phục hồi baseline, đóng sạch file và nhả COM3.

**Điều kiện hoàn thành:** hai nhánh đúng chức năng; số đo có ranh giới rõ; không thiếu/đổi lịch hop ngoài thiết kế; có receipt của mọi attempt. Lỗi phải dừng và giữ bằng chứng, không tự retry để thay mẫu xấu.

## 7. Chặng 4 — Thu bộ số liệu chính và kiểm WAV

**Dự kiến 1–2 buổi, chỉ chạy khi pilot đạt. Các bước30cặp S0/S1 bên dưới áp dụng khi chọn nhánh PRF/replay; không tính cửa sổ DDS lặp xác định như thử ngẫu nhiên độc lập.**

1. Khóa trước 30 cặp S0/S1, thứ tự cân bằng hoặc ngẫu nhiên hóa bằng seed công khai chỉ cho lịch thử. Mỗi lượt dùng phiên mã hóa mới; không dùng seed đó sinh khóa production.
2. Giữ cùng input, cấu hình, trace và lịch rekey. Không đổi firmware/bit giữa cohort ngoài biến đối chứng đã định; đổi cấu hình thì mở cohort mới.
3. Lưu từng lượt: thời gian worker, khoảng RX progress, latency PRF/replay, hop/rekey, MAC, CRC, tên WAV và hash. Chưa có timestamp phù hợp thì để chỉ tiêu đó chưa đo.
4. Dừng ở lỗi đầu để kiểm tra, giữ cả lỗi và lịch sử khôi phục; không tự xóa outlier. Không reset khi chưa xác nhận DMA/file đã dừng sạch.
5. Sau baseline phục hồi sạch, chuyển SD sang PC, sao lưu rồi so toàn bộ WAV từng mẫu. Không sửa/format thẻ để xử lý một lỗi đọc chưa rõ nguyên nhân.
6. Không chạy lại 30 cặp S1/S2 chỉ để lặp bộ đã có. Chỉ mở bộ mới nếu cần thống kê riêng cho bit hiện tại hoặc một kết luận chưa được bộ cũ hỗ trợ.

**Điều kiện hoàn thành:** đủ số cặp hợp lệ theo protocol hoặc ghi rõ cohort chưa đủ và lý do; mọi attempt có log; WAV đúng mô hình; baseline và trạng thái COM3 được ghi nhận. Bộ 30 cặp PRF/replay mới không bị nhầm với bộ 30 cặp rekey cũ.

## 8. Chặng 5 — Phân tích và chốt đóng góp

**Dự kiến 1 buổi.**

- Lập bảng riêng cho DDS, PRF/replay và tích hợp rekey; từng dòng có cấu hình, đơn vị, nguồn và phạm vi.
- Tính chênh lệch theo cặp, mean/median/P95/max; CI nếu đủ dữ liệu và nêu phương pháp. Đơn vị thống kê là lượt/phiên, không phải hàng triệu mẫu tương quan.
- Resource/power/timing chỉ so cùng ranh giới. Không dùng 13 LUT hoặc 120 mW của bài báo để xếp hạng toàn hệ thống; không gọi SFDR số là SFDR RF.
- Nếu PRF chạy song song nên worker gần như không đổi, vẫn báo kết quả đó. Không buộc thiết kế của mình phải thắng mọi chỉ tiêu.
- Chốt C1: tái dựng và quy trình tái lập; C2: đánh đổi DDS; C3: phối hợp khóa/slot/DMA và dữ liệu đúng. Chỉ bổ sung kết luận overhead PRF khi đối chứng thực sự hỗ trợ.

**Điều kiện hoàn thành:** mỗi kết luận có bảng/log/checker tương ứng; nêu cả ưu, nhược và giới hạn. Tính mới triển khai được phân biệt với thuật toán hoặc IP đã có.

## 9. Chặng 6 — Báo cáo, slide, demo và bàn giao

**Dự kiến 2–3 buổi; thực hiện sau khi khóa bộ số liệu chính.**

1. Hoàn thiện báo cáo: bài toán → công trình liên quan → kiến trúc → phương pháp đối chứng → kết quả → đánh đổi/đóng góp → giới hạn; trích đúng bài báo và tài liệu IP.
2. Rà sơ đồ tổng quan, mã hóa/RX gating và rekey theo mã cuối. Nêu rõ TX đổi bank tại target, RX promote sau xác thực, và KEM hiện là self-test trên một ARM.
3. Soạn slide ngắn và bảng trả lời: vì sao tích hợp, hơn/kém ở đâu, số nào đo thật, số nào tính/mô phỏng, đóng góp nằm ở phần nào.
4. Chuẩn bị demo: baseline → rekey → kiểm kết quả; có receipt/capture/video dự phòng. Không ghi đè bundle đã PASS trước buổi bảo vệ.
5. Bàn giao nguồn, phiên bản tool, hướng dẫn build/nạp/chạy, fixture, raw data, WAV, manifest/hash và danh sách giới hạn. Chạy kiểm lại một quy trình tái lập đại diện.

**Đồ án theo phạm vi miền số hoàn thành khi:** có đối chứng đúng và diễn giải công bằng; hệ thống chạy demo ổn định; dữ liệu gốc truy được; báo cáo/slide đã rà; các giới hạn phù hợp mục tiêu đã chốt. Không mặc định hoàn thành RF, live audio, PFS hoặc chứng nhận entropy.

## 10. Thứ tự ưu tiên và hồ sơ để bắt đầu

Việc hiện tại là **biểu đồ, phân tích và hoàn thiện báo cáo** sau khi DDS cùng độ rộng đã đo xong;chưa mở bài báo thứ hai hay RF. Các chặng PRF/replay chỉ thực hiện nếu chọn nhánh tùy chọn;không cam kết ngày bảo vệ khi chưa có hạn nộp.
Tùy chọn sau đường chính: đo điện năng khi có điều kiện; RF/live audio chỉ khi đổi mục tiêu. Không mở thêm codec/cipher/AFH trong gói hiện tại.
Hồ sơ gốc: [tổng hợp hiện trạng](../reports/integration_pilot_20261126/TONG_HOP_KET_QUA_DOI_CHUNG_ZC702_20261126.md), [DDS đã đo](../reports/dds_paired_board_20261126/REPORT.md), [pilot và WAV](../reports/integration_pilot_20261126/REPORT.md), [30 cặp cũ](../reports/integration_measurement_20261119_resume/REPORT.md).
