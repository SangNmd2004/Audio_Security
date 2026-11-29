# Phương pháp đo và capture — ZC702, 22/11/2026

## 1. Mục tiêu và cấu hình

Hai phiên riêng, mỗi phiên thu 1.000.000 bit từ nguồn RO vật lý qua MMIO TRN1.
Clock FCLK0=20 MHz, SAMPLE_DIV=2000 theo HWH trong XSA đã đối chiếu bit/PS init/BSP.
Tốc độ mẫu danh định: 20.000.000 / 2000 = 10.000 mẫu bit/giây.
Source profile hiện có XOR tám neoTRNG cell; số RO không có thanh ghi readback.
Không thay đổi số RO, clock hay ngưỡng RCT/APT trong phép thử này.

Luồng dữ liệu:
`RO/XOR → sampler → RCT/APT → packer/FIFO → MMIO PS → RAM → UART → file PC`.
Phương thức nhận trên PS là polling/MMIO; không chạy DMA trong phép đo này.

## 2. Trình tự capture thực tế

1. Host kiểm hash XSA, bitstream, PS init, BSP header/lib và build firmware capture_main.c.
2. Host mở COM3 115200 8N1 trước khi reset/nạp/chạy ELF; lưu bytes UART nguyên dạng.
3. JTAG reset/nạp bit đã đối chiếu, khởi tạo PS, dừng core1 và chạy firmware trên core0.
4. Firmware kiểm ID=0x54524e31, SIM/fault không bật, divider=2000; sai thì không start nguồn.
5. Lấy mốc timer begin ngay trước ghi CONTROL=3; đây là một lần restart/run có chủ đích.
6. Chờ startup/word available, kiểm status/fault trước và sau mỗi DATA read, thu đủ 31.250 word.
7. Lấy mốc end sau vòng thu; đọc samples/status/fault trước khi stop. Nếu lỗi thì phiên bị loại.
8. Ghi CONTROL=0 dừng nguồn, rồi mới in receipt và 31.250 word hex ra UART.
9. Host chỉ tạo raw khi có đầy đủ BEGIN/END PASS, rc=0, số word đúng, không SIM/fault và log JTAG start.
10. Lặp lại bằng reset/nạp riêng, file mới; không ghép hai phiên thiếu thành một phiên đạt.

Receipt chuẩn trong mỗi uart.txt:
```text
TRNG_CHECK id=54524E31 status=00000000 fault=00000000 div=2000
TRNG_RESULT rc=0 words=31250 samples=1001024 status=00000011 fault=00000000 elapsed_ms=100102 polls=71457077
CAPTURE_V1 BEGIN bits=1000000 words=31250 order=MSB_FIRST
[31250 word hex của chính phiên đó]
CAPTURE_V1 END PASS
```
STATUS=0x11 ở cuối là startup+running tại snapshot trước stop, không bật SIM/fault.
samples=1.001.024 gồm 1.024 mẫu startup không được đưa vào 1.000.000 bit output.

## 3. Phương pháp đo thời gian và throughput

Firmware dùng XTime_GetTime() của BSP Cortex-A9; đổi tick theo COUNTS_PER_SECOND của chính BSP.
```text
capture_ms = floor((end_tick - begin_tick) * 1000 / COUNTS_PER_SECOND)
capture_seconds = capture_ms / 1000
throughput = 1.000.000 / capture_seconds
```
Điểm begin ở trước CONTROL start; end ở sau word cuối, trước stop và UART dump.
Thời gian này gồm startup, polling/MMIO và overhead firmware; không phải đo riêng tốc độ RO analog.
Giá trị được báo tới millisecond, không khẳng định sai số đo là ±1 ms.
Hai phiên đều capture_ms=100102 → 100,102 giây → 9.989,81 bit/s.
Tốc độ thấp hơn 10.000 bit/s vì mẫu startup/overhead cũng nằm trong khoảng đo.

Host dùng time.monotonic() riêng để đo cả reset/nạp, thu và dump UART:
run01≈134,328 giây; run02≈134,531 giây. Không dùng các thời gian này làm tốc độ thu RO.
started/ended trong metadata là timestamp UTC+7 để nhận diện phiên, không thay bộ đếm thời gian đơn điệu.

## 4. Định dạng raw và cách kiểm

| File mỗi phiên | Dung lượng | Ý nghĩa |
|---|---|---|
| raw_bits.bin | 1.000.000 byte | Mỗi byte 0 hoặc 1 biểu diễn đúng một bit nguồn |
| packed.bin | 125.000 byte | Cùng chuỗi dữ liệu đóng 8 bit/byte |
| uart.txt | Thay đổi | Log receipt và word hex thực nhận |
| metadata.json | Thay đổi | Kết quả, định dạng, counters, thời gian và hash |

Một word hex được đổi sang 4 byte big-endian; bit đầu là bit31, lần lượt tới bit0.
Giải packed theo bit7→bit0 mỗi byte phải tạo đúng raw_bits.bin từng phần tử.
Tổng bit hợp lệ=31.250×32=1.000.000; không tính header, ký tự hex, CR/LF hoặc startup.
Không lấy 1.000.000 byte của raw_bits.bin rồi nhân 8 thành 8 Mbit nguồn.
Kiểm tra length, giá trị byte raw∈{0,1}, zero+one, round-trip và SHA-256 đối chiếu metadata.
Hash dùng kiểm tra file lưu không bị thay đổi; không chứng minh chất lượng entropy hoặc sửa được bit lỗi UART.

## 5. Test phản ứng lỗi

host_tests.txt là native C với MMIO giả: đủ word, ID sai, SIM bật, fault sau DATA và timeout.
Test xác nhận phiên lỗi không in BEGIN/raw; đây là bằng chứng xử lý lỗi firmware bằng MOCK.
health_logic_test.txt là behavioral simulation: startup/packing, AXI stall, RCT chuỗi hằng,
APT mẫu lệch, overflow, DATA gating khi empty/fault và stop/flush.
Đó là SYNTHETIC logic test, không phải ép lỗi hoặc đo phản ứng lỗi vật lý trên kit.

## 6. Kết luận được phép ghi

Hai phiên vật lý MMIO đủ số bit, không có SIM/fault được báo, file/hash/round-trip đã đối chiếu.
Nguồn chưa có sequence counter để đo mất mẫu độc lập; ghi NOT_MEASURED, không ghi zero loss.
UART dump chưa có CRC từng frame; kiểm receipt/framing/count không phát hiện mọi lỗi bit im lặng.
Chưa đánh giá entropy/NIST, DMA vật lý, tính ổn định toàn dải vận hành hoặc timing RO analog.
