# TRNG-1 — Bạn làm gì, chụp gì, nộp gì?

Ticket: [TRNG-1](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-1).
Thời gian dự kiến: 2–3 giờ. Làm trên PC; chưa cần nạp board.
Chuẩn bị thư mục theo [hướng dẫn chung](TRNG-W1-REUSE-GUIDE.md).

## 1. Đọc và ghi lại luồng

Mở trong IDE, lần lượt đọc:

1. rtl/security_trng_raw.vhd: 8 neoTRNG_cell, XOR đầu ra, tín hiệu ready.
2. rtl/security_trng_axi.v: divider, startup, RCT/APT, packer, FIFO và AXI4-Lite.
3. tests/tb_trng.sv: stimulus giả lập và điều kiện kiểm tra.
4. tests/run_trng_logic.py: các bước compile/elaborate/simulate.

Viết lại bằng lời của bạn: dữ liệu đi qua khối nào trước khi PS đọc DATA?
Ghi phụ thuộc third_party/neoTRNG/neoTRNG.vhd và giữ giấy phép đi kèm.
Chưa cần thay RTL hoặc tạo bitstream mới để hoàn thành task này.

## 2. Viết NOTE.md khoảng 1 trang

Lưu tại build/security/trng_week1/submission/TRNG-1/NOTE.md, gồm:

- Mục tiêu: rà soát module TRNG được tái sử dụng trên ZC702.
- Luồng: RO/XOR → lấy mẫu → health test → packer → FIFO → AXI4-Lite → PS.
- Clock/reset: reset active-low; tốc độ mẫu = clock AXI / SAMPLE_DIV.
- Default SAMPLE_DIV=2000; chỉ suy ra 10 ksample/s nếu clock thật là 20 MHz.
- AXI: AW/W nhận riêng; đọc DATA pop tại AR handshake; RDATA giữ khi stall.
- Nguồn RO phụ thuộc synthesis/implementation; simulation chưa chứng minh jitter thật.
- Điểm chưa rõ: clock thật, bộ bitstream/XSA đang dùng, kết nối SoC chưa đối chiếu.

## 3. Chạy simulation và lưu log

Runner hiện trỏ đến Vivado D:/Xilinx/Vivado/2020.2/bin.
Nếu máy không có đường dẫn này, ghi lỗi công cụ; chưa báo PASS.

```powershell
python tests/run_trng_logic.py 2>&1 | Tee-Object -FilePath build/security/trng_week1/submission/TRNG-1/simulation.txt
if ($LASTEXITCODE -ne 0) { throw 'Simulation failed; xem output, chua bao PASS' }
```

Kết quả đạt: lệnh thành công và có TRNG_LOGIC_PASS.
Nếu lỗi, giữ log lỗi và ghi bước bị chặn; không dùng ảnh PASS cũ thay lần chạy mới.
Runner tạo file trong build/security/trng_sim; không sửa RTL chỉ để tạo ảnh.

## 4. Chụp hai ảnh

| Tên ảnh | Chụp màn hình nào? | Phải thấy gì? |
|---|---|---|
| 01_rtl.png | IDE mở RTL | Tên file và raw_source/FIFO hoặc logic AXI liên quan |
| 02_sim_pass.png | PowerShell sau lệnh chạy | Lệnh, TRNG_LOGIC_PASS, kết thúc không lỗi |

Nếu một ảnh RTL không đủ, thêm 01b_raw_source.png để thấy adapter 8 cell/XOR.
Ảnh code chứng minh source được rà soát; ảnh terminal chứng minh simulation chạy.
Không cần chụp BD nếu chưa mở/đối chiếu thiết kế thực tế.

## 5. Chuẩn bị source ZIP

```powershell
Compress-Archive -Path rtl/security_trng_axi.v,rtl/security_trng_raw.vhd,tests/tb_trng.sv,tests/run_trng_logic.py,third_party/neoTRNG -DestinationPath build/security/trng_week1/submission/TRNG-1/TRNG-1_source.zip -Force
```

ZIP chứa neoTRNG và giấy phép đi kèm; xem lại nội dung ZIP trước khi nộp.
Nếu dùng commit thay ZIP, phải có link repo/commit người chấm truy cập được.

## 6. Upload và tự kiểm tra

Đính kèm NOTE, source ZIP, simulation.txt và ảnh vào TRNG-1.
Comment nêu “behavioral simulation; chưa xác minh entropy/RO vật lý trên board”.
Đọc lại note: có giải thích luồng và ít nhất 3 điểm tích hợp hay chưa?
Nếu simulation chưa chạy được, ghi blocker; ảnh source không thay bằng chứng chạy.
