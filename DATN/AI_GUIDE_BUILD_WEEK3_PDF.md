# Guide bàn giao AI: biên dịch slide Week 3 thành PDF

Ngày bàn giao: 22/10/2026. Workspace: `D:\XilinxProjects\project_3`, PowerShell.
Mục tiêu: tạo `DATN/Slide_HUST_Week3.pdf` từ nguồn hiện có, kiểm font/bố cục rồi bàn giao.
Chỉ thực hiện công việc slide; không sửa RTL/C, build FPGA, nạp board hoặc xử lý các GAP hệ thống.

## 1. Quy tắc và phạm vi

- Đọc `AGENTS.md`, `.agents/rules/token_optimization.md`; không quét toàn repo.
- Không đọc mlkem_src, BD/XCI, runs/gen, raw Vivado logs hoặc archive.
- Một đơn vị công việc sửa tối đa 5 file; tài liệu tối đa 120 dòng.
- Mặc định giữ nguyên nội dung kỹ thuật; chỉ sửa lỗi biên dịch/bố cục khi cần và báo rõ.
- Không dùng PDF placeholder hoặc chuyển thành ảnh để thay cho việc biên dịch LaTeX.
- Không cần chạy test firmware/RTL cho tác vụ chỉ tạo PDF.

## 2. Đúng bộ nguồn cần biên dịch

| File trong DATN | Vai trò |
|---|---|
| Slide_HUST_Week3.tex | Main; chỉ thị XeLaTeX, Beamer 16:9 |
| week3_hardware_progress.tex | Nội dung tiến độ phần cứng |
| week3_streaming_rekey.tex | Nội dung streaming/rekey |
| week3_benchmark_plan.tex | Benchmark và kế hoạch |
| beamerthemeHUST.sty | Theme HUST, phụ thuộc ảnh trong DATN/images |

Không chọn Week2 hoặc chỉ biên dịch riêng các file con. Main dùng Arial/Consolas nếu có,
có fallback TeX Gyre Heros/Latin Modern Mono; không đổi sang pdfLaTeX khi chưa cần.

## 3. Trạng thái bàn giao: phải kiểm lại trước khi chạy

- Chưa thấy XeLaTeX/latexmk/Tectonic trong PATH; WSL chưa cài.
- PyMuPDF (`import fitz`) đã có, dùng để kiểm PDF và render trang preview.
- Chưa có PDF đầu ra tại thời điểm kiểm tra.
- Đang có downloader và job chờ compiler từ lượt trước; có thể tiếp tục sau khi chat bị ngắt.
- Scratch: `C:\Users\Admin\AppData\Local\Temp\codex-tectonic-rz67h0m8`.
- ZIP dở có 19,136,512/21,060,223 byte lúc kiểm; chưa có tectonic.exe/compile.log.
- PID quan sát: Python 392 và 17888; PID có thể hết hạn/tái sử dụng, không dùng làm lệnh kill mặc định.
- Job chờ sẽ biên dịch vào `scratch/out`, stdout/stderr vào `scratch/compile.log`.
- `scratch/source-hashes.json` giữ SHA256 của 5 file nguồn trên trước khi biên dịch.

```powershell
Set-Location D:\XilinxProjects\project_3
$old = 'C:\Users\Admin\AppData\Local\Temp\codex-tectonic-rz67h0m8'
Get-Item "$old\tectonic.exe","$old\compile.log","$old\out\Slide_HUST_Week3.pdf" -ErrorAction SilentlyContinue
Get-CimInstance Win32_Process -Filter "Name='tectonic.exe' OR Name='python.exe'" |
  Select-Object ProcessId,CreationDate,CommandLine
```

Nếu job cũ còn chạy, theo dõi trước; không tải đè ZIP hoặc chạy hai compiler cùng output.
Nếu cần dừng, xác minh đúng tiến trình/job của tác vụ này; không kill mọi python.exe.
Nếu scratch mất hoặc tải lỗi, dùng thư mục mới theo bước 4. Không xóa thư mục TEMP chung.

## 4. Chuẩn bị công cụ khi cần

Ưu tiên XeLaTeX đã cài sẵn. Nếu không có, dùng Tectonic portable; không cần cài TeX toàn hệ thống.
Release Windows MSVC đã tra từ GitHub chính thức: **0.17.0**, ZIP **21,060,223 byte**.
SHA256 ZIP: `f61ce51f0b0ade1015b7de7ef368541c5424e9756ecbd0d7af97d6d48030845f`.

```powershell
$stage = Join-Path $env:TEMP ('week3-pdf-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stage | Out-Null
$zip = Join-Path $stage 'tectonic.zip'
$url = 'https://github.com/tectonic-typesetting/tectonic/releases/download/tectonic%400.17.0/tectonic-0.17.0-x86_64-pc-windows-msvc.zip'
curl.exe -L --fail --retry 2 --connect-timeout 15 --max-time 600 -o $zip $url
if ($LASTEXITCODE -ne 0) { throw 'Download failed; do not extract partial ZIP' }
$want = 'f61ce51f0b0ade1015b7de7ef368541c5424e9756ecbd0d7af97d6d48030845f'
if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant() -ne $want) { throw 'ZIP hash mismatch' }
Expand-Archive -LiteralPath $zip -DestinationPath $stage
$tex = Join-Path $stage 'tectonic.exe'
& $tex --version
```

Mạng tải binary chậm trong lượt trước. Tectonic còn cần tải package ở lần chạy đầu;
theo dõi log có giới hạn, gửi cập nhật mỗi khoảng 60 giây; không coi việc đang tải là compile PASS.

## 5. Biên dịch và xử lý lỗi

Chạy từ DATN để theme/ảnh và các input tương đối được tìm đúng. Dùng output staging riêng.

```powershell
$out = Join-Path $stage 'out'
New-Item -ItemType Directory -Path $out -Force | Out-Null
Push-Location D:\XilinxProjects\project_3\DATN
& $tex --keep-logs --outdir $out Slide_HUST_Week3.tex *> (Join-Path $stage 'compile.log')
$compileExit = $LASTEXITCODE
Pop-Location
Get-Content (Join-Path $stage 'compile.log') -Tail 25
if ($compileExit -ne 0) { throw 'Compile failed; inspect the first real TeX error' }
```

Nếu dùng job cũ: đặt `$stage=$old`, `$out=Join-Path $old 'out'` và kiểm kết quả trước khi chạy lại.
Nếu có XeLaTeX: chạy `xelatex -interaction=nonstopmode -halt-on-error Slide_HUST_Week3.tex`
từ DATN hai lượt để cập nhật mục lục/tham chiếu; kiểm exit code từng lượt.
Thiếu theme/ảnh: kiểm working directory và file đúng tên. Thiếu package: kiểm mạng/bundle cache.
Font/glyph lỗi: kiểm Arial/Consolas/fallback. Overfull hbox/vbox: xác định slide và xem preview trước khi sửa.
Không chỉ ẩn cảnh báo bằng hbadness/vbadness hoặc tự thay nội dung để ép compile thành công.

## 6. Kiểm PDF, xuất bản và báo cáo

- Dùng `fitz.open(path)` kiểm PDF mở được, không rỗng, số trang hợp lý; page size phải là 16:9.
- Đọc text từng trang để phát hiện trang trống ngoài ý muốn, dấu tiếng Việt và ký tự thay thế lỗi.
- Render preview bằng `page.get_pixmap(matrix=fitz.Matrix(1.5,1.5)).save(...)` vào scratch.
- Xem title/TOC, trang có bảng/sơ đồ, trang được log báo overfull và trang cuối; không chỉ kiểm exit code.
- So SHA256 5 file nguồn với source-hashes.json; nếu sửa, ghi file/lý do và giữ diff nhỏ.
- Chỉ sau khi đạt: `Copy-Item -LiteralPath "$out\Slide_HUST_Week3.pdf" -Destination DATN/Slide_HUST_Week3.pdf`.
- Dùng absolute destination nếu PowerShell không còn ở root workspace; kiểm lại file đích mở được.
- Không xóa log hay PDF cũ của người dùng; giữ log build trong scratch để đối chiếu.
- Bàn giao link PDF, số trang, engine/version và cảnh báo còn tồn tại; không tuyên bố PASS khi chưa có PDF.

Prompt giao AI: “Đọc DATN/AI_GUIDE_BUILD_WEEK3_PDF.md, kiểm job cũ trước, hoàn thành PDF Week 3
và kiểm hiển thị. Giữ nguyên nội dung; chỉ sửa lỗi TeX/bố cục cần thiết, không thao tác board.”

Nguồn công cụ: [Tectonic](https://tectonic-typesetting.github.io/install.html),
[release chính thức](https://github.com/tectonic-typesetting/tectonic/releases/tag/tectonic%400.17.0).
