# Cách chụp và nộp bằng chứng Jira — task FPGA 17–22/11

Thư mục: D:/XilinxProjects/project_3/deliverables/FPGA_20261122.
Đọc [phương pháp đo](PHUONG_PHAP_DO.md) để giải thích đúng capture, thời gian và dữ liệu.
Các phiên có sẵn đã chạy trên kit; không cần nạp/chạy lại chỉ để chụp log minh chứng.

## 1. Chuẩn bị ảnh từ hồ sơ có sẵn

Mở PowerShell, chạy:
```powershell
Set-Location D:\XilinxProjects\project_3
$evidenceRoot = 'deliverables/FPGA_20261122'
```
Chụp bằng Snipping Tool, lưu PNG riêng; không sửa text log hoặc tạo terminal giả.
Ảnh phải thấy lệnh/tên file và chữ rõ. Ghi “log lần chạy ngày 22/11/2026” nếu mở log đã lưu.

### Ảnh 01 — ID/cấu hình và receipt của cả hai phiên

```powershell
Select-String -Path "$evidenceRoot/20261122_140715_run*/uart.txt" -Pattern '^TRNG_CHECK','^TRNG_RESULT','^CAPTURE_V1 BEGIN','^CAPTURE_V1 END'
```
Lưu 01_board_receipts.png; có thể chia hai ảnh nếu nhiều dòng.
Phải thấy ID=54524E31, div=2000, rc=0, words=31250, samples=1001024,
status=00000011, fault=00000000, elapsed_ms=100102 và END PASS của hai file khác nhau.
Để chứng minh clock/nguồn cấu hình, mở build_info.json trong IDE; chụp thêm 01b_config.png nếu cần.

### Ảnh 02 — Kết quả đo và tổng hợp dữ liệu

```powershell
Import-Csv "$evidenceRoot/results.csv" | Select-Object session,method,bits,capture_seconds,bits_per_second,ones,zeros,fault,source_loss | Format-List
```
Lưu 02_capture_results.png. Phải thấy hai session, mỗi phiên 1.000.000 bit,
100,102 giây, khoảng 9.989,81 bit/s và source_loss=NOT_MEASURED.
Không đổi nhãn NOT_MEASURED thành zero loss.

### Ảnh 03 — File thật và hash

```powershell
Get-Item "$evidenceRoot/20261122_140715_run*/raw_bits.bin","$evidenceRoot/20261122_140715_run*/packed.bin" | Select-Object DirectoryName,Name,Length | Format-Table -AutoSize
Get-FileHash -Algorithm SHA256 -Path "$evidenceRoot/20261122_140715_run*/packed.bin" | Format-List
```
Lưu 03_files_hash.png. Raw mỗi phiên 1.000.000 byte (một byte/mẫu bit), packed mỗi phiên 125.000 byte.
Đối chiếu hash với packed_sha256 trong metadata.json; có thể gửi metadata thay ảnh hash dài.

### Ảnh 04 — Test phát hiện lỗi

```powershell
Get-Content "$evidenceRoot/host_tests.txt"
Select-String -Path "$evidenceRoot/health_logic_test.txt" -Pattern 'TRNG_LOGIC_PASS'
```
Lưu 04_fault_tests.png, thấy năm HOST_TEST_PASS và TRNG_LOGIC_PASS.
Chú thích ảnh: “Host mock + behavioral simulation; không ép lỗi RO vật lý”.
Ảnh chụp kit/cáp có thể bổ sung, không thay receipt/log capture.

## 2. Nếu muốn tự chạy lại capture để chụp trực tiếp

Không chạy lại trong thư mục gốc minh chứng: helper sẽ build lại và đổi build_info.json.
Giữ ZIP và hai phiên đã nộp nguyên vẹn. Chạy từ bản source riêng cùng cấp deliverables:
```powershell
$rerunRoot = 'deliverables/FPGA_rerun_20261122'
if (Test-Path -LiteralPath $rerunRoot) { throw 'Thu muc rerun da ton tai; chon ten moi' }
New-Item -ItemType Directory -Path $rerunRoot
Copy-Item -LiteralPath "$evidenceRoot/capture_main.c","$evidenceRoot/test_capture.py","$evidenceRoot/run_capture.py","$evidenceRoot/program.tcl" -Destination $rerunRoot
python deliverables/FPGA_rerun_20261122/run_capture.py
python deliverables/FPGA_rerun_20261122/run_capture.py --run --port COM3
```
Trước --run: kit nối nguồn/JTAG/UART, COM3 rảnh, board được phép reset/nạp và hw_server đang chạy.
Lệnh không --run kiểm bundle và build; --run tự mở UART trước, reset/nạp và thu hai phiên mới.
Chờ khoảng 4–5 phút cho cả hai, không đóng terminal; thấy PHYSICAL_MMIO_CAPTURE_PASS ở mỗi JSON.
Nếu lỗi: giữ log/FAILED.json và dừng để xử lý; chưa tự retry để che lỗi.
Nếu dùng kết quả rerun để nộp, phải đóng gói lại toàn bộ source/build_info/phiên mới/hash thành một bộ riêng.
Không trộn ảnh rerun với metadata phiên cũ hoặc ghi đã kiểm ZIP mới khi chưa kiểm.

## 3. Upload vào Jira

1. Mở task FPGA đã gộp kỳ 17–22/11 (TRNG-9 nếu bạn cập nhật ticket đó).
2. Kiểm tra Description hiện đã dùng phạm vi giảm: capture MMIO được chấp nhận, chưa bắt buộc DMA.
3. Đính kèm FPGA_20261122_submission.zip; gói đã có source, bộ build, raw/packed, log, metadata, bảng và phương pháp đo.
4. Đính kèm 01_board_receipts.png, 02_capture_results.png, 03_files_hash.png và 04_fault_tests.png.
5. Mở lại ảnh/attachment để kiểm tra tải được và đọc được. Không chỉ gửi ảnh mà bỏ raw/source.
6. Thêm comment theo mẫu bên dưới; chỉ nói đã upload sau khi file thực sự có trong ticket.
7. Chỉ chuyển Done nếu phạm vi mới đã được chấp nhận và đủ ảnh/hồ sơ; task DMA cũ chưa được nghiệm thu bằng kết quả MMIO.

## 4. Comment có thể copy sau khi upload

```text
Đã thực hiện capture vật lý ZC702 qua polling/MMIO TRN1, COM3 115200 8N1.
Cấu hình: FCLK0 20 MHz, SAMPLE_DIV=2000, SIM_MODE=0; số RO theo profile source là 8.
Hai phiên reset/nạp riêng, mỗi phiên 31.250 word = 1.000.000 bit nguồn.
Thời gian đo bằng XTime_GetTime trên PS: 100,102 giây/phiên, gồm startup/polling, không gồm UART dump.
Throughput khoảng 9.989,81 bit/s. Tổng thời gian host gồm reset/nạp/dump khoảng 134,33 và 134,53 giây.
Mỗi phiên: rc=0, status=0x11 trước stop, fault=0; raw/packed, hash và số bit đã đối chiếu.
Test lỗi: 5 ca firmware host mock PASS; RTL simulation RCT/APT/overflow/AXI gating PASS.
Kèm ZIP source/build/log/raw/metadata/results, phương pháp đo và ảnh minh chứng.
Giới hạn: capture MMIO, chưa nghiệm thu DMA vật lý; mất mẫu tại nguồn chưa đo độc lập.
UART dump chưa có CRC từng frame; SHA-256 kiểm file lưu. Chưa đánh giá entropy/NIST.
```

Checklist cuối: đúng ticket/kỳ; hai phiên đủ bit; phương pháp đo rõ; hash khớp;
ảnh có nhãn board/mock/simulation; không báo DMA/zero loss/NIST ngoài bằng chứng hiện có.
