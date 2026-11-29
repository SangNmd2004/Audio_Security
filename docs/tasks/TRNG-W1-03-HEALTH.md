# TRNG-3 — Chạy lại RCT/APT và giải thích kết quả

Ticket: [TRNG-3](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-3).
Thời gian dự kiến: 1–1,5 giờ. Dùng lại RTL/testbench; không cần board.
Chuẩn bị thư mục theo [hướng dẫn chung](TRNG-W1-REUSE-GUIDE.md).

## 1. Đọc đúng phần cần hiểu

Mở rtl/security_trng_axi.v, tìm bad_rct, bad_apt, repetition,
apt_count, apt_matches và faults.
Mở tests/tb_trng.sv, tìm case(mode) và các kiểm tra $fatal.

- RCT theo dõi độ dài chuỗi bit lặp cùng giá trị.
- APT đếm số lần trùng bit tham chiếu đầu cửa sổ.
- Tham số code: RCT cutoff 41; APT window 1024/cutoff 793.
- Comment code giả định H=0.5, alpha=2^-20; chưa chứng minh phù hợp nguồn vật lý.
- Testbench ép raw_bit và source_ready; không đo RO thật.

## 2. Đối chiếu ba tình huống

| Stimulus trong testbench | Điều kiện code kiểm tra | Bạn ghi vào note |
|---|---|---|
| mode=0: xen kẽ 0/1 | startup/packing trước các fault test | Mẫu đa dạng nhưng dự đoán được |
| mode=1: all-one | faults=1 và samples=41 | RCT phát hiện chuỗi hằng |
| mode=2: 8 one/1 zero | faults=2 | APT phát hiện mẫu lệch |

Testbench còn kiểm tra overflow bằng cách để FIFO đầy; đây là fault riêng.
Không nhầm overflow=4 với APT=2 hoặc RCT=1.
Runner chỉ in một dòng PASS tổng; không tự tạo log PASS riêng cho từng case.
Trong NOTE, phân biệt “assertion trong source” với “kết quả chạy tổng”.

## 3. Chạy và lưu kết quả

Nếu vừa chạy TRNG-1 trên cùng source, có thể dùng lại log và ghi rõ dùng chung:

```powershell
Copy-Item -LiteralPath build/security/trng_week1/submission/TRNG-1/simulation.txt -Destination build/security/trng_week1/submission/TRNG-3/simulation.txt
```

Nếu chưa chạy hoặc đã đổi source, chạy trực tiếp:

```powershell
python tests/run_trng_logic.py 2>&1 | Tee-Object -FilePath build/security/trng_week1/submission/TRNG-3/simulation.txt
if ($LASTEXITCODE -ne 0) { throw 'Simulation failed; chua bao health test PASS' }
```

Chỉ ghi PASS khi tiến trình thành công và có TRNG_LOGIC_PASS.
Nếu lỗi, giữ log, đọc lỗi và ghi blocker; không suy ra PASS chỉ từ source assertion.

## 4. Chụp minh chứng

- 01_stimulus_assertions.png: IDE mở testbench, thấy tên file và case stimulus.
- Thêm 01b_assertions.png nếu cần để thấy điều kiện RCT/APT trong testbench.
- 02_health_pass.png: terminal thấy lệnh chạy và dòng PASS tổng, không có lỗi.
- Nếu dùng ảnh/log TRNG-1, nêu rõ đó là cùng một lần chạy; không cần diễn lại.

Waveform là tùy chọn; chỉ chụp nếu đã mở tín hiệu và hiểu nội dung đang quan sát.
Không cần sửa testbench để tạo thêm hình cho task tuần 1.

## 5. Viết NOTE 0,5–1 trang

Gồm nguyên tắc RCT/APT, bảng ba mẫu, tham số hiện tại, kết quả lần chạy,
và giới hạn của kết luận. Tự trả lời câu hỏi:
“Vì sao 010101... có thể qua RCT/APT mà vẫn không có tính khó dự đoán?”
Ghi rõ chưa đánh giá entropy vật lý hoặc hoàn thiện NIST SP 800-90B.

## 6. Upload

Đính kèm NOTE, tests/tb_trng.sv, tests/run_trng_logic.py, simulation.txt và ảnh.
Có thể đính kèm thêm ZIP source TRNG-1 để đủ phụ thuộc chạy lại.
Comment nêu nguồn mẫu là synthetic trong testbench và kết quả quan sát thực tế.
Đủ note, source và bằng chứng chạy đạt mới hoàn thành task theo phạm vi tuần 1.
