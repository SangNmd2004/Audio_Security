# Non-IID NIST và thu restart cho TRNG PL

Cập nhật tiếp theo: [TRNG_AUDIT_AND_LOOPBACK_GUIDE.md](TRNG_AUDIT_AND_LOOPBACK_GUIDE.md)
ghi kết quả kiểm tra implementation/conditioning, bản sửa fault DATA và ELF riêng
cho loopback ở điều kiện nominal. Phần đo môi trường được bỏ qua theo yêu cầu người dùng.

Hai capture hiện có đủ 1.000.000 mẫu/file, mỗi mẫu một byte 0/1. Kiểm tra capture
và thống kê mô tả đã PASS. Đã build và chạy NIST trên cả hai capture: xem
[TRNG_NIST_RESULTS.md](TRNG_NIST_RESULTS.md). Kết quả nhỏ nhất là 0.8532825 bit/mẫu;
phép thử restart và đánh giá vật lý/môi trường vẫn chưa hoàn tất.
Giữ `SECURITY_PL_TRNG_ASSESSED=0`. Không gộp hai capture thành dữ liệu restart.

## Công cụ NIST trên máy hiện tại

Máy có MSYS2 MINGW64 GCC tại C:/msys64, chưa có WSL và thiếu CMake/jsoncpp.
Đã tải nguyên bản nguồn chính thức vào `third_party/nist_entropy/` (NIST 1.1.8)
và thư viện MIT `third_party/libdivsufsort/`; URL/hash archive ở UPSTREAM.json.
NIST giữ nguyên license trong README; không sửa thuật toán upstream. Build đã thành công
và 11 vector self-test đều PASS; các lệnh dưới đây là quy trình tái lập.
Trên Windows, build script tạo bản sao trong `build/security/nist/windows_source`
và thay riêng backend seed cho phép mô phỏng sanity test bằng BCryptGenRandom.
Nguồn upstream giữ nguyên; estimator, cutoff và dữ liệu nguồn không thay đổi.
Điều này cần thiết vì ea_restart upstream gọi /dev/urandom và dừng trên MinGW.

Người dùng mở **MSYS2 MINGW64** và cài các công cụ/thư viện:

```sh
pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-make mingw-w64-x86_64-jsoncpp mingw-w64-x86_64-bzip2 mingw-w64-x86_64-openssl mingw-w64-x86_64-gmp mingw-w64-x86_64-mpfr
```

Đây là bước dựng công cụ host để đánh giá dữ liệu, không liên quan BSP/Vitis/Vivado.
Nếu pacman báo cần cập nhật hệ thống, theo quy trình cập nhật chính thức MSYS2;
không dùng partial database update `pacman -Sy` đơn lẻ.

Nếu tải lỗi 403 từ mirror.msys2.org hoặc file .sig quá lớn từ USTC:
đã ưu tiên server chính repo.msys2.org trong cả hai mirrorlist của máy này,
vô hiệu hai mirror lỗi và lưu bản `.before_nist_mirror_fix.bak` cạnh file gốc.
Server chính đã kiểm tra HTTP 200 cho database mingw64/msys. Người dùng chạy
`pacman -Syyu` để refresh database và cập nhật đầy đủ, mở lại terminal và chạy
`pacman -Syu` nếu được yêu cầu, rồi chạy lại lệnh cài dependencies phía trên.
Giữ kiểm tra chữ ký; không đổi SigLevel để vượt qua lỗi tải .sig.
Build script hỗ trợ policy compatibility của CMake 4 với nguồn libdivsufsort cũ,
không sửa thuật toán hay mã nguồn thư viện upstream.

Tại PowerShell thư mục dự án, người dùng chạy:

```powershell
python scripts/build_nist_tools.py
python scripts/run_nist_assessment.py
```

Build script dùng 1 job; assessment dùng 1 process/1 OpenMP thread, phù hợp hạn chế RAM.
Windows MinGW chưa được kiểm thử trên máy này; NIST chủ yếu kiểm thử GCC/Linux.
Runner bắt buộc so tất cả vector self-test upstream với reference theo ngưỡng
1e-10 của compareresults.pl trước khi chạy dữ liệu bo. Không bỏ qua self-test nếu lỗi.
Nếu lỗi portability/dependency, gửi log để sửa môi trường; không thay estimator
bằng kiểm tra cân bằng bit hay script thống kê tự viết.

Runner gọi `ea_non_iid -i -a -vv <file> 1` riêng cho từng capture. Các file là mẫu
thô trước SHA-256, vì vậy dùng -i, không dùng -c. Kết quả `H` tính theo bit/mẫu,
chưa tính giới hạn từ phân tích vật lý của nguồn (`H_submitter`). Kết quả/log nằm
tại `build/security/nist_results/`. Gửi toàn bộ selftest.json, assessment.json và
non_iid_1.log/non_iid_2.log. Không tự động bật cờ ASSESSED dù H >= 0.5.

## Firmware thu restart nguồn RO

Đã thêm menu **R**, thực hiện 1000 lần:

1. Dừng RO, giữ enable thấp 1ms để xóa enable chain.
2. Khởi động lại nguồn và health state; chờ startup gate bình thường 1024 mẫu.
3. Lấy 32 word = 1024 mẫu liên tiếp đầu tiên có thể sử dụng; ghi trạng thái rồi dừng.

Decoder lấy **1000 mẫu đầu của từng hàng**, bỏ 24 bit cuối của từng hàng. Tạo
ma trận 1000×1000 row-major đúng quy cách đầu vào ea_restart. Việc bỏ padding này
không được thực hiện bằng cách cắt 24.000 bit cuối toàn bộ capture.
Đây là source enable restart; không phải tắt/bật nguồn bo hay reset PL. Cần đánh giá
thêm điều kiện khởi động thực tế, nhiệt độ/điện áp và lý do vật lý của nguồn. File restart
không thay thế các bằng chứng đó và không tạo chứng nhận NIST/FIPS.

Người dùng build lại **Vitis firmware** với main mới. RTL/TRNG/register map không đổi,
không yêu cầu synthesis/implementation mới cho việc thêm menu này. Không thêm bản main
thứ hai vào application; main hiện đã linked từ thư mục gốc. Các cờ giữ nguyên 0/1/0
(CUSTOM_ANALOG/PRESENT/ASSESSED) trên ZC702 nguyên bản.

Sau khi nạp ELF mới và thấy menu R, đóng PuTTY rồi thu:

```powershell
python scripts/capture_trng_serial.py --port COM3 --baud 115200 --start --restart --timeout 600 --output uart_restart.txt --samples-output restart_samples.bin
```

Lần thu dự kiến vài phút. File chỉ hợp lệ khi đủ 1000 hàng, đúng thứ tự, END PASS,
mọi row status không fault/simulation. Mỗi hàng phải là nguồn vừa được restart;
không dùng một capture dài để giả lập 1000 restart.

Gửi uart_restart.txt và restart_samples.bin. Khi có công cụ NIST:

```powershell
python scripts/run_nist_assessment.py --restart restart_samples.bin
```

Runner dùng H nhỏ nhất từ hai capture làm đầu vào `ea_restart -n ... 1 H`.
Sau đó cần đọc cả kết quả row/column và giới hạn vật lý để chọn H cuối cùng,
kiểm tra conditioning/DRBG và health cutoff trước khi cho phép tạo khóa.

Nguồn: [NIST tool](https://github.com/usnistgov/SP800-90B_EntropyAssessment),
[SP800-90B §3.1.1/3.1.4](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-90B.pdf),
[libdivsufsort](https://github.com/y-256/libdivsufsort),
[MSYS2 package management](https://www.msys2.org/docs/package-management/).
