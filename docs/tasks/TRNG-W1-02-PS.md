# TRNG-2 — Firmware PS đọc TRNG qua AXI4-Lite

Ticket: [TRNG-2](https://nguyenminhsang2004pv-1792582797088.atlassian.net/browse/TRNG-2).
Thời gian dự kiến: 2–3 giờ. Mục tiêu tuần 1 là đoạn C thử và bằng chứng tương ứng.
Chuẩn bị thư mục theo [hướng dẫn chung](TRNG-W1-REUSE-GUIDE.md).

## 1. Xác định điều kiện trước khi chạy board

- Có ZC702, nguồn, JTAG và UART để nạp/chạy/đọc log.
- Xác định chính xác XSA, bitstream, BSP và application đang dùng.
- Đối chiếu base address TRNG từ cấu hình đã export/BSP; không đoán địa chỉ.
- Xác nhận bộ thiết kế chứa module TRNG này và SIM_MODE=0.
- Nếu chưa đủ thông tin, làm source/build và ghi giới hạn; dừng trước MMIO/nạp.

Ghi tên/đường dẫn bộ build vào NOTE để người xem biết bạn thử phiên bản nào.
Chưa có lệnh build/nạp chung ở đây vì application/XSA/BSP hiện dùng chưa xác định.

## 2. Chuẩn bị đoạn C đang thử trong application Vitis

Tái sử dụng driver TRNG của application nếu có; không cần viết lại thuật toán KEM.
Đoạn C cần thể hiện luồng thao tác sau:

1. Đọc ID tại base+0x00, so sánh 0x54524e31; sai thì dừng và in lỗi.
2. Khởi động nguồn qua CONTROL base+0x04 theo driver hiện dùng.
3. Poll STATUS base+0x08 với timeout hữu hạn: chờ startup và word available.
4. Kiểm tra fault/SIM; fault hoặc simulation bật thì không báo capture hardware hợp lệ.
5. Đọc DATA base+0x0c, kiểm tra fault lại, chỉ nhận word khi điều kiện hợp lệ.
6. Đọc số word nhỏ đã chọn, ví dụ 8 word; lưu buffer và in số word/giá trị UART.
7. Khi timeout/fault: ghi lỗi, không công bố buffer là capture thành công.

DATA=0 có thể là word zero hoặc empty/fault; phải dựa vào trạng thái.
Trong RTL, CONTROL bit0=run, bit1=restart; ghi 3 vừa run vừa restart.
Restart là thao tác có chủ đích khi khởi tạo, không lặp để che health fault.

| Thanh ghi | Offset | Nội dung cần ghi vào note |
|---|---|---|
| ID | 0x00 | 0x54524e31 |
| CONTROL | 0x04 | run/restart |
| STATUS | 0x08 | bit0 startup, bit1 available, bit2 fault, bit3 SIM, bit4 running |
| DATA | 0x0c | Word 32 bit; đọc hợp lệ làm pop FIFO |
| FAULT | 0x14 | RCT=1, APT=2, overflow=4 |

Task này không yêu cầu AXIS/DMA, ping-pong hoặc thu liên tục.

## 3. Build và chọn đúng mức bằng chứng

Trong Vitis, build application và lưu kết quả build thực tế.
Nếu lỗi, lưu log lỗi, tên file/lỗi chính và bước dự định sửa; chưa ghi build PASS.

| Bạn đã làm được | Bằng chứng cần nộp | Cách mô tả |
|---|---|---|
| Mới có source | Source + ảnh code + note blocker | Chưa build, chưa chạy board |
| Build thành công | Thêm build log + ảnh kết quả | Build-only; chưa xác minh MMIO trên board |
| Chạy ZC702 | Thêm UART log + ảnh UART + bộ build | Chỉ báo capture khi ID/status/fault hợp lệ |

Nếu phần cứng đã sẵn, dùng quy trình nạp hiện có của bộ build đã xác minh.
Ghi thông số UART từ firmware/cấu hình thực tế; không đoán baud rate.
Lưu log trước khi chạy; quan sát ID, trạng thái, số word và kết thúc/lỗi.
Không tự thử địa chỉ MMIO hoặc bitstream khác để tìm xem cái nào chạy.

## 4. Chụp ảnh gì?

- 01_mmio_code.png: tên file C, kiểm tra ID, timeout và fault; thêm ảnh nếu cần.
- 02_build.png: tên application và kết quả build hoặc lỗi thật.
- 03_uart.png nếu chạy board: ID, status/fault, số word và kết quả cuối.
- Ảnh board có thể bổ sung; không thay UART log hoặc kết quả đọc thanh ghi.

## 5. NOTE và upload

NOTE khoảng 1 trang: môi trường, bộ XSA/bit/BSP, base address đã đối chiếu,
luồng C, kết quả thực tế, phần chưa xác minh và bước tiếp theo.
Đính kèm C/header cần thiết, NOTE, build log/ảnh; thêm UART log/ảnh nếu có.
Không chỉ gửi ELF mà thiếu source; không gửi cả workspace Vitis.
Nếu chưa có bộ build phù hợp, nộp tiến độ kèm blocker và giữ In Progress.
Ticket cho phép bằng chứng build/debug kèm giới hạn khi chưa chạy phần cứng;
chỉ cân nhắc Done khi đủ sản phẩm theo phạm vi đó, không mô tả là board PASS.
