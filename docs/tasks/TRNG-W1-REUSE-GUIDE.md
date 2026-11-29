# Làm và nộp minh chứng TRNG tuần 1 — Nguyễn Minh Sang

Áp dụng cho ZC702/Zynq-7020 và TRNG hiện có trong project_3.
Cập nhật 25/10/2026 theo phạm vi 4 ticket đã chỉnh trên Jira.
Phần PC đã được Codex chạy và đóng gói bên dưới; bạn rà soát, bổ sung ảnh và nộp.

## Gói đã chuẩn bị trong workspace

Thư mục: `build/security/trng_week1/submission/<ticket>/`.
Mỗi ticket có NOTE.md, log thực tế và `<ticket>_submission.zip` chứa source.

| Ticket | Phần đã làm | Bạn còn cần làm |
|---|---|---|
| TRNG-1 | Note RTL, simulation PASS, ZIP source/giấy phép | Rà soát note, chụp RTL + kết quả, upload ZIP/ảnh |
| TRNG-3 | Note RCT/APT, log dùng chung TRNG-1, ZIP | Chụp stimulus/assertion + kết quả, upload ZIP/ảnh |
| TRNG-4 | Note, script/mẫu/JSON/log, 1024 bit=512 zero+512 one | Chụp số đếm, upload ZIP/ảnh |
| TRNG-2 | Demo C + native compile/mock PASS 10 ca, note/ZIP | Chụp host mock; cung cấp bộ build để làm BSP/board |

Không cần upload script riêng nếu đã đính kèm ZIP tương ứng.
Có thể chụp log đã lưu, ghi rõ là lần chạy Codex; không gọi là lần tự chạy mới.
Mở NOTE.md từng ticket để lấy comment nộp bài và danh sách ảnh cụ thể.
TRNG-2 chưa BSP-build/chạy board; tất cả gói đều chưa có ảnh chụp màn hình.

## 1. Làm theo thứ tự này

| Thứ tự | Ticket | Hướng dẫn chi tiết | Việc chính |
|---|---|---|---|
| 1 | TRNG-1 | [Rà soát RTL](TRNG-W1-01-RTL.md) | Đọc code, viết note, chạy simulation |
| 2 | TRNG-3 | [RCT/APT](TRNG-W1-03-HEALTH.md) | Đối chiếu stimulus/assertion và kết quả |
| 3 | TRNG-4 | [Thống kê mẫu](TRNG-W1-04-SAMPLE.md) | Chạy script, lưu mẫu và số đếm |
| 4 | TRNG-2 | [Firmware PS](TRNG-W1-02-PS.md) | Chuẩn bị C/build; chạy board nếu đủ điều kiện |

TRNG-1/3/4 làm được trên PC. TRNG-2 cần Vitis/BSP để build;
muốn báo đã chạy phần cứng phải có bộ XSA/bitstream/BSP khớp và ZC702.

## 2. Chuẩn bị thư mục nộp bài

Mở PowerShell ở thư mục dự án, chạy:

```powershell
Set-Location D:\XilinxProjects\project_3
$submitRoot = 'build/security/trng_week1/submission'
foreach ($ticket in @('TRNG-1','TRNG-2','TRNG-3','TRNG-4')) {
    New-Item -ItemType Directory -Force -Path "$submitRoot/$ticket"
}
Get-Date -Format 'yyyy-MM-dd HH:mm:ss K'
```

Trong mỗi thư mục lưu NOTE.md, ảnh PNG, source hoặc ZIP và log liên quan.
Trong NOTE ghi người thực hiện, ngày chạy, lệnh/công cụ, kết quả và giới hạn.
Các đường dẫn lệnh đều tính từ thư mục gốc dự án.

## 3. Nguyên tắc chụp ảnh

- Ảnh terminal phải thấy lệnh đã chạy và kết quả, chữ đủ đọc; có thể chụp 2 ảnh.
- Ảnh code phải thấy tên file và đoạn code liên quan.
- Chụp cửa sổ thật bằng công cụ chụp màn hình; lưu PNG vào đúng thư mục ticket.
- Log đầy đủ đi cùng ảnh; không chỉ chụp một dòng PASS rồi bỏ ngữ cảnh.
- Có thể dùng cùng một lần simulation cho TRNG-1 và TRNG-3, ghi rõ dùng chung.
- Sơ đồ tự vẽ chỉ minh họa; ảnh code chỉ chứng minh nội dung source.
- Chỉ ghi kết quả thực sự quan sát. Simulation/mock/build khác chạy board.

## 4. Danh sách minh chứng tối thiểu

| Ticket | Ảnh cần có | File cần đính kèm |
|---|---|---|
| TRNG-1 | 01_rtl.png, 02_sim_pass.png | NOTE, source ZIP, simulation.txt |
| TRNG-2 | 01_mmio_code.png, 02_build.png | NOTE, C/header cần thiết, build log |
| TRNG-2 nếu chạy board | Thêm 03_uart.png | Thêm UART log và thông tin bộ build |
| TRNG-3 | 01_stimulus_assertions.png, 02_health_pass.png | NOTE, testbench/runner, simulation log |
| TRNG-4 | 01_counts.png | NOTE, script, mẫu, counts.json, counts.txt |

Đây là bộ minh chứng đề xuất để dễ kiểm tra; waveform/ảnh BD không bắt buộc
nếu đã có ảnh source và kết quả simulation phù hợp yêu cầu ticket.

## 5. Upload lên Jira

1. Mở đúng ticket bằng link ở trang hướng dẫn chi tiết.
2. Đọc tiêu chí hoàn thành và kiểm tra file nộp khớp với kết quả đã chạy.
3. Đính kèm NOTE, ảnh và các file tương ứng trong bảng trên vào ticket.
4. Nếu nhiều source, nén thành ZIP có tên ticket; giữ tên file/cấu trúc thư mục.
5. Mở lại attachment để kiểm tra ảnh rõ, ZIP tải được, NOTE đọc được.
6. Thêm comment theo mẫu bên dưới, thay toàn bộ phần trong ngoặc vuông.
7. Chỉ chuyển Done khi sản phẩm đáp ứng phạm vi ticket; nếu còn thiếu,
   giữ In Progress và ghi cụ thể phần còn thiếu.

Mẫu comment:

```text
Đã thực hiện: [các bước thực sự làm].
Môi trường: [PC/simulation/build-only/ZC702; phiên bản công cụ].
Kết quả: [PASS/FAIL/chưa chạy; số liệu thật].
Minh chứng: [tên NOTE, ảnh, source, log đã đính kèm].
Giới hạn/còn thiếu: [chưa chạy board/chưa đánh giá entropy/lỗi đang gặp].
```

Không upload cả workspace Vivado/Vitis; chỉ gửi source/bằng chứng liên quan.
Không gửi secret key, seed hoặc dữ liệu bí mật của phiên mật mã đang sử dụng.

## 6. Ranh giới kết luận

Luồng hiện có: RO/XOR → lấy mẫu → RCT/APT → packer → FIFO → AXI4-Lite → PS.
TRNG-2 không yêu cầu DMA. Chưa có AXI4-Stream trong module TRNG đã đọc.
TRNG_LOGIC_PASS chỉ xác minh các tình huống logic được testbench kiểm tra.
Mẫu synthetic 1024 bit cân bằng 0/1 không chứng minh entropy phần cứng.
Không lấy số entropy trong tài liệu PQC cũ làm kết quả đo của lần nộp này.
