# TRNG-4 — Lưu mẫu, đếm bit và nộp kết quả

Ticket: [TRNG-4](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-4).
Thời gian dự kiến: 1–1,5 giờ. Làm PoC synthetic trên PC trước.
Chuẩn bị thư mục theo [hướng dẫn chung](TRNG-W1-REUSE-GUIDE.md).

## 1. Hiểu mẫu đang dùng

Script build/security/trng_week1/count_sample.py tạo chuỗi 01 lặp 512 lần,
lưu file, đọc lại và đếm bit. Script không kết nối board và không nhận file capture.
Mỗi lần chạy sẽ tạo lại mẫu synthetic/JSON trong thư mục chứa script.
Không đổi nhãn hardware_capture thành true cho dữ liệu này.

| Thuộc tính | Giá trị của mẫu PoC |
|---|---|
| Nguồn | SYNTHETIC_DETERMINISTIC_ALTERNATING |
| Định dạng | ASCII ký tự 0/1; bỏ whitespace khi đếm |
| Thứ tự | Từ trái sang phải theo thứ tự chuỗi |
| Tổng | 1024 bit, 512 zero, 512 one |
| Tỷ lệ one | 0.5 |

File ASCII dùng byte ký tự, khác file packed chứa 8 bit dữ liệu trong một byte.
Không diễn giải kích thước file ASCII là số bit entropy.

## 2. Chạy và lưu log

```powershell
python build/security/trng_week1/count_sample.py 2>&1 | Tee-Object -FilePath build/security/trng_week1/submission/TRNG-4/counts.txt
if ($LASTEXITCODE -ne 0) { throw 'Script failed; xem loi truoc khi nop' }
```

Kiểm tra terminal có hardware_capture: false, total_bits=1024,
zeros=512, ones=512 và ones_fraction=0.5.
Trong JSON thật, tên trường có dấu ngoặc kép; đừng chỉ nhìn một dòng tỷ lệ.
Kiểm tra tổng zero + one = total_bits.

## 3. Copy sản phẩm và script vào thư mục nộp

```powershell
Copy-Item -LiteralPath build/security/trng_week1/count_sample.py -Destination build/security/trng_week1/submission/TRNG-4/
Copy-Item -LiteralPath build/security/trng_week1/sample_synthetic_bits.txt -Destination build/security/trng_week1/submission/TRNG-4/
Copy-Item -LiteralPath build/security/trng_week1/counts.json -Destination build/security/trng_week1/submission/TRNG-4/
```

Mở file mẫu để xem chuỗi; mở JSON để đối chiếu nhãn nguồn và số đếm.
Trường SHA-256 giúp nhận diện file mẫu đi kèm; không phải chỉ số chất lượng entropy.

## 4. Chụp ảnh

01_counts.png: chụp PowerShell có lệnh, nhãn SYNTHETIC, hardware_capture=false,
tổng bit và các số đếm. Nếu không vừa, chụp hai ảnh liên tiếp.
Có thể thêm 02_sample.png chụp file ASCII trong IDE, thấy tên file và chuỗi mẫu.
Ảnh board không phù hợp để chứng minh nguồn dữ liệu cho lần chạy synthetic này.

## 5. Viết NOTE khoảng 0,5 trang

- Mục tiêu: kiểm tra quy trình lưu/đọc/đếm mẫu bit.
- Nguồn: mẫu synthetic xác định trước, tạo bằng script trên PC.
- Định dạng/bit order: ASCII 0/1, trái sang phải; bỏ whitespace.
- Lệnh và kết quả thực tế; dẫn tên file mẫu, JSON và ảnh.
- Giới hạn: cân bằng 0/1 không chứng minh ngẫu nhiên hoặc entropy phần cứng.
- Việc tiếp theo: xác minh bộ build và MMIO ở TRNG-2 để có capture board hợp lệ.

## 6. Nếu bạn đã có mẫu thật từ ZC702

Giữ file gốc riêng, lưu UART/capture log và thông tin bộ build đi kèm.
Ghi nguồn dữ liệu, kiểm tra fault, số word và cách xuất file.
Cần script đọc đúng định dạng capture đó; script PoC hiện tại không làm việc này.
Với packed word, mô tả byte order/bit order và cách chuyển thành chuỗi bit.
Không ghi đè file gốc và không dùng synthetic để bù dữ liệu board còn thiếu.
Tuần 1 cho phép nộp nhánh synthetic rõ nhãn; không bắt buộc capture thật hoặc ≥1 Mbit.

## 7. Upload

Đính kèm NOTE, count_sample.py, sample_synthetic_bits.txt, counts.json,
counts.txt và ảnh vào TRNG-4.
Comment ghi kết quả thực tế và “synthetic; chưa đo entropy phần cứng”.
Đủ các sản phẩm trên và số đếm khớp là đáp ứng PoC synthetic của task tuần 1.
