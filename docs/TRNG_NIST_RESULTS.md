# Kết quả đánh giá NIST và build firmware restart — 2026-10-14

Đã build bộ công cụ chính thức SP800-90B_EntropyAssessment 1.1.8 bằng GCC/MinGW64
trên máy hiện tại. Thuật toán upstream không sửa; archive hash và giấy phép lưu trong
third_party/nist_entropy. Thư viện libdivsufsort được build riêng, không cài đè thư viện hệ thống.

**11/11 vector self-test upstream PASS**, đối chiếu theo compareresults.pl, ngưỡng
delta 1e-10. Log và số liệu ở `build/security/nist_results/selftest.json`.

Đã chạy `ea_non_iid -i -a -vv <capture> 1`, tuần tự, 1 OpenMP thread:

| Capture | Số mẫu | Ước lượng non-IID, bit/mẫu |
|---|---:|---:|
| raw_samples.bin | 1.000.000 | 0.8532825216615832 |
| raw_samples_run2.bin | 1.000.000 | 0.8796606407355839 |

Giá trị nhỏ nhất từ hai capture là 0.8532825216615832, cao hơn mức ứng viên
0.5 bit/mẫu dùng để thiết kế health test. Đây là kết quả trên các dataset hiện có;
chưa tính giới hạn từ phân tích vật lý của nguồn, row/column restart, môi trường
nhiệt độ/điện áp và conditioning assessment. Không phải chứng nhận entropy/FIPS.
Giữ `SECURITY_PL_TRNG_ASSESSED=0`.

## Restart nguồn RO: đã kiểm tra và PASS

Capture `build/security/captures/restart_20261014_212536_822611_13232` có đủ 1000 hàng,
mỗi hàng lấy đúng 1000 mẫu đầu sau startup. Tất cả row status là 00000011;
binary khớp log UART. SHA-256 binary:
`e119c7ca99c369b8b483c3f9b6e2ef3296174c1c5c4859e6a66ea45914903422`.

Đã chạy ea_restart non-IID với H_I=0.8532825216615832 và 5 triệu lượt mô phỏng
sanity mặc định, một OpenMP thread. Công cụ trả `Validation Test Passed`, exit 0:

| Giá trị | Bit/mẫu |
|---|---:|
| H_r, dữ liệu theo hàng | 0.9058514720310622 |
| H_c, dữ liệu theo cột | 0.8409642564964291 |
| H_I, sequential | 0.8532825216615832 |
| min(H_r,H_c,H_I) | 0.8409642564964291 |

Log `build/security/nist_results/restart.log`, JSON chính thức `restart_nist.json`,
và kết quả tổng hợp `assessment.json`. Đây là restart qua RO enable trên điều kiện
đo hiện tại, không phải power-cycle hoặc kiểm chứng toàn dải nhiệt độ/điện áp.
Giữ ASSESSED=0 cho đến khi hoàn tất giới hạn vật lý/môi trường/conditioning.

ea_restart nguyên bản gọi /dev/urandom, khiến executable MinGW dừng trước sanity.
Build script tạo bản sao trong build/security/nist/windows_source, giữ nguồn upstream
nguyên vẹn và chuyển riêng seed của PRNG mô phỏng sang Windows BCryptGenRandom.
Không thay estimators, cutoff, số lượt mô phỏng hoặc dữ liệu bo. Đã rerun đầy đủ
11 self-test sau thay đổi backend và tất cả PASS, kết quả sequential không đổi.

Chi tiết từng estimator và kết quả tổng hợp:

- `build/security/nist_results/non_iid_1.log`
- `build/security/nist_results/non_iid_2.log`
- `build/security/nist_results/assessment.json`
- `build/security/nist/build_info.json`: provenance và hash executables.

## Firmware đã build, chưa nạp bo

Ứng dụng final1 đã đồng bộ nguồn và build/link thành công với BSP hiện tại. Platform
final trỏ tới `build/security/zc702_trng/final.xsa`, đã kiểm tra có TRNG ở 0x40050000.
ELF `D:/VitisFinal/final1/Debug/final1.elf` chứa menu R và framing TRNGRESTART_V1.
Bản ELF offline riêng cũng có tại `build/security/firmware/final1_security_v2.elf`.
Hash/kích thước/cấu hình trong `build/security/firmware/restart_build_results.json`.
Các cờ CUSTOM/PRESENT/ASSESSED là 0/1/0. Không chạy synthesis/implementation,
không thay bitstream hay tự nạp chương trình lên bo trong lượt này.

MSYS2 đã cập nhật đầy đủ và cài dependencies. Lỗi PATH ở post-install ban đầu của
ca-certificates/dash đã sửa bằng reinstall trong MSYS2 MINGW64 login shell;
các bước reinstall hoàn tất thành công, không tắt kiểm tra chữ ký package.

## Bước người dùng thực hiện tiếp

Nạp `D:/VitisFinal/final1/Debug/final1.elf` mới với bitstream TRNG đang dùng,
chạy ứng dụng và xác nhận thấy menu R. Đóng PuTTY trước khi thu COM3:

```powershell
python scripts/capture_trng_serial.py --port COM3 --baud 115200 --start --restart --timeout 600 --output uart_restart.txt --samples-output restart_samples.bin
```

Đây là 1000 restart nguồn RO qua enable, không phải 1000 power-cycle bo. Gửi hai file
kết quả; sau đó mới chạy ea_restart và đối chiếu H của hàng/cột. Không tự bật ASSESSED
chỉ vì capture hoặc đánh giá sequential PASS.
