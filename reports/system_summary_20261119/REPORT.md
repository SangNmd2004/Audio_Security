# Báo cáo tổng hợp hệ thống ZC702 — 19/11/2026

## 1. Kết luận và phạm vi

- Đã kiểm chứng loopback số theo file, xác thực và rekey trên board; 76 WAV, 88.682.487 phép so mẫu, 0 sai khác.
- Hopping V3/SG quanh rekey chưa có capture được xác minh; observer ban đầu vi phạm timing, bản sửa Debug Hub đã khép timing trên các đường ràng buộc.
- Các kết quả baseline đã đo giữ riêng với observer đang xử lý; chưa kết luận toàn hệ thống RF/live/PFS/entropy đạt yêu cầu.

## 2. Bài toán và lý do tích hợp

Bài toán: PS quản lý/chuẩn bị khóa, PL xử lý luồng và chuyển khóa theo slot khi DMA hoạt động, giữ đúng dữ liệu và xử lý lỗi có kiểm soát.
Tích hợp cần thiết để kiểm chứng phối hợp slot/epoch, CDC, descriptor/cache/buffer và điều kiện công bố đầu ra.
Đóng góp hiện có là kiến trúc phối hợp và bằng chứng triển khai; chưa xác lập thuật toán mật mã mới hoặc mức tăng tốc so với PS-only.

## 3. Thống kê chiến dịch

| Phạm vi | Kết quả | Cách hiểu |
|---|---:|---|
| Ma trận chính | 30 baseline + 30 rekey | Hai cohort 15 cặp, trước/sau tháo cắm thẻ |
| Frame của ma trận chính | 2.342.400; MAC lỗi 0 | Chỉ 60 lượt chính, không gồm các thử lỗi |
| Rekey của ma trận chính | 90; observed−target 0..1 slot | ARM/switch khi cả hai DMA hoạt động |
| Receipt vật lý ngày 19/11 | 82 = 74 thành công + 7 lỗi chủ động + 1 mount lỗi | Lỗi chủ động được giữ riêng, không tính là truyền thành công |
| Rekey trong 74 lượt thành công | 93 | Gồm 90 ở ma trận chính và 3 ở file lớn |
| WAV đã so từng mẫu | 76; 88.682.487 phép so | 74 WAV mới và 2 WAV ngày 18/11; dữ liệu có lặp lại |
| Bộ bổ sung | 13 WAV; 10.024.908 phép so, 0 lệch | File lớn, EOF, no-op và phục hồi |

## 4. Thời gian phần cứng — ma trận chính

| Đại lượng | Baseline n=30 | Rekey n=30 |
|---|---:|---:|
| Worker median (ms) | 2839,936 | 2839,890 |
| Worker P95 (ms) | 2876,554 | 2872,879 |
| Worker max (ms) | 2878,272 | 3441,428 |
| Cực đại RX progress lớn nhất trong tập đo (ms) | 48,195 | 138,085 |
| KEM setup median (ms) | 5,527 | 5,527 |
| KDF khởi tạo median (ms) | 0,201 | 0,201 |

- elapsed_us chỉ đo vòng worker; không gồm KEM và hoàn tất/công bố WAV, không phải độ trễ đầu-cuối.
- Chênh lệch rekey−baseline theo cặp: median −5,5µs; mean +17,0572ms; max +568,889ms.
- Chênh lệch gồm nhiễu SD/lập lịch; không suy median âm thành rekey tăng tốc hoặc chi phí bằng 0.
- max_gap_us là khoảng worker quan sát RX reap, không phải timestamp mẫu hoặc audio dropout; giữ nguyên outlier.

## 5. File lớn, EOF và xử lý lỗi

- File lớn 2.497.066 mẫu: baseline/rekey và ca chọn đường dẫn diagnostic đều PASS; các WAV khớp model.
- EOF board:4031,4032,4033,4068,4095,4096,4097,8192 mẫu; toàn bộ khớp từng mẫu.
- Pool cấu hình cố định N=8,128KiB mỗi chiều; đây là cấu hình/mã nguồn, chưa phải đo peak toàn DDR/stack/heap.
- MAC negative control:29 lỗi chủ động, dừng sạch và không COMPLETE.
- Năm lỗi driver chèn:read/write/sync/close/DMA reap; có no-op control và kiểm thử host trước.
- Ca close báo files_closed=0 trung thực; không được gọi là tất cả lỗi đều đóng sạch.
- RX DMA thật đã được dừng khi active:DMASR00010008→00011009; firmware timeout/abort,quiesced1,files_closed1.
- Baseline sau lỗi PASS; so thư mục PC không có WAV/TMP mới ngoài các lượt thành công dự kiến.

## 6. Tài nguyên và timing baseline SG

| Tài nguyên | Dùng / có | Tỷ lệ |
|---|---:|---:|
| Slice LUTs | 18698 / 53200 | 35.15% |
| Slice Registers | 23971 / 106400 | 22.53% |
| Block RAM Tile | 9.5 / 140 | 6.79% |
| DSPs | 31 / 220 | 14.09% |
| Bonded IOB | 48 / 200 | 24.00% |
| BUFGCTRL | 3 / 32 | 9.38% |

- Baseline:xc7z020clg484-1,clock danh định20/200MHz,WNS+0,133571ns,WHS+0,017349ns,TNS/THS/TPWS0.
- Đây là toàn thiết kế baseline gồm debug, không phải tài nguyên riêng của AES hoặc KEM.
- Coverage:no_clock96 và internal-unconstrained192 đều truy về RO-TRNG; còn1 input/17 output thiếu delay.
- Không suy slack dương thành STA đầy đủ của toàn hệ thống; không thêm false-path để che cảnh báo.

## 7. Ảnh timing mới và trạng thái observer

- Ảnh người dùng:Path21,clk_fpga_1,5ns,setup slack−0,337ns; ảnh ẩn endpoint; truy vấn API đã xác nhận project D:/PVHop/pvhop.xpr.
- Data path4,984ns gồm logic1,905ns/route3,079ns (61,781%);6 levels,fanout hiển thị302,đường khác402.
- Trước sửa:10 setup path xấu nhất trong XSDB/readback ILA; tối ưu vật lý chỉ cải thiện WNS tới−0,199ns.
- Trước sửa:PVHop synth/bitstream Complete nhưng WNS−0,337313ns,TNS−1,803357ns; cấu hình Debug Hub khai báo300MHz/divider tắt.
- Đã sửa XDC riêng PVHop:input Debug Hub200MHz,MMCM divider100MHz;85 XSDB address register có chu kỳ10ns,clock xử lý/lấy mẫu vẫn20/200MHz.

- Sau sửa:WNS+0,048ns,WHS+0,012ns,WPWS+1,100ns;TNS/THS/TPWS0;không còn endpoint vi phạm setup/hold/pulse width đã ràng buộc.
- DRC0 Error/0 Critical Warning;bit/LTX mới ở timing_diagnosis_20261119/debughub100_trial;chưa nạp board/chưa xuất XSA.
- Coverage giữ no_clock96/internal-unconstrained192 và1 input/17 output thiếu delay;không suy thành STA phủ mọi đường.
| Bản observer đã sửa | Dùng / có | Tỷ lệ |
|---|---:|---:|
| LUT | 27670 / 53200 | 52,01% |
| FF | 37319 / 106400 | 35,07% |
| BRAM tile | 29,5 / 140 | 21,07% |
| DSP | 31 / 220 | 14,09% |
| BUFG | 4 / 32 | 12,50% |
| MMCM | 1 / 4 | 25,00% |
- Chênh với baseline gồm instrumentation,divider và khác biệt tối ưu;không gán mọi chênh lệch cho riêng một module.
## 8. Trade-off và minh chứng đóng góp

| Lựa chọn | Giá trị được kiểm chứng | Chi phí/giới hạn |
|---|---|---|
| PS–PL và rekey theo slot | 93 rekey trong các lượt thành công | Giao tiếp,staging,deadline,epoch |
| SG và multi-buffer | File lớn/biên EOF qua pool hữu hạn | Cache,ownership,descriptor,stall SD |
| MAC/gating và guard công bố | Thử MAC/driver/DMA và kiểm WAV/TMP | Tag,bộ đệm,độ trễ; chưa bao phủ mọi lỗi thực |
| Observer/ILA | Clock XSDB100MHz và timing/DRC đạt trong build riêng | LUT52,01%,BRAM21,07%,thêm1MMCM;capture board còn mở |

## 9. Hạn chế và phép đo tiếp theo

- Một board/thẻ/fixture chính; thứ tự baseline→rekey chưa ngẫu nhiên hóa; không suy độ tin cậy sản phẩm từ tập hữu hạn.
- Một mount failure và một lần PC đọc SD lỗi đã giữ bằng chứng; tháo/cắm phục hồi, nguyên nhân chưa xác định.
- Ưu tiên:xuất XSA/bundle khớp với bit/LTX đã sửa→baseline trên board→capture hopping quanh rekey.
- Còn thiếu:PS-only đối chứng,peak RAM/stack,đo công suất,pacing live,RF/OTA/hai nút và PFS giao thức.
- TRNG/hopping lịch sử được ghi trong MODEL_AND_CLAIMS.md; không coi là số đo tích hợp mới.

## 10. Bằng chứng và mô hình

- analysis_all.json/all_runs.csv của integration_measurement_20261119_resume:30 cặp và thống kê.
- priority_validation_20261119:large/eof/fault/DMA/PC verification và tài nguyên.
- statistics.csv:thống kê máy đọc;receipt_hashes.json:82 receipt và SHA256.
- MODEL_AND_CLAIMS.md:mô hình toán,mapping đóng góp và giới hạn lịch sử.
- Hai checkpoint ZIP integration_measurement_20261119_board/final giữ nguyên; chưa chốt observer mới.
