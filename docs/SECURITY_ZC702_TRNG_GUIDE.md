# TRNG PL trên ZC702: chuẩn bị và xác nhận tiếp theo

Giữ FCLK0=20 MHz, FCLK1=200 MHz. Theo xác nhận của người dùng, cấu hình hiện tại
đã nạp được trên hai bo: giữ nguyên DAC/PLL IP, external ports và XDC. Khác biệt
giữa hai lần chạy nằm ở firmware: ZC702 không gắn analog dùng
`SECURITY_CUSTOM_ANALOG_BOARD=0`; bo có DAC3171/PLL dùng giá trị 1.
Mặc định hiện là 0, bỏ qua toàn bộ khởi tạo analog SPI. Lệnh DAC 0x46FC vẫn comment-out,
không gọi ATT_Init, `board_config.h` và `api.h` vẫn ở thư mục gốc.

## XSA hiện tại đã kiểm tra

`design_1_wrapper.xsa` không lỗi ZIP, có bitstream đúng xc7z020clg484-1, đúng clock
20/200 MHz và map AXI của firmware. Bitstream bên trong khớp từng byte với
`project_3.runs/impl_1/design_1_wrapper.bit`, nên đối chiếu được các báo cáo route:
WNS +0.136 ns, WHS +0.021 ns, không endpoint setup/hold vi phạm; DRC 0 Error,
79 Warning, 22 Advisory. Còn 1 input và 17 output thiếu delay constraint:
kết quả trên chỉ chứng minh các đường đã được ràng buộc. XSA này **chưa có TRNG**.
Kết quả đầy đủ và SHA-256 ở `SECURITY_XSA_AUDIT.json`.

## Nguồn và phần thích nghi

- Nguồn upstream: [neoTRNG](https://github.com/stnolting/neoTRNG), BSD-3-Clause;
  bản nguồn, license và hash được giữ trong `third_party/neoTRNG/`.
- Adapter `rtl/security_trng_raw.vhd` dùng 8 `neoTRNG_cell`, độ dài RO 5,7,...,19.
  Lấy XOR đầu ra đã đồng bộ, **trước** von Neumann/CRC của upstream; không dùng
  byte đã whitening để đánh giá entropy. Upstream không tự bảo đảm mật mã hay health test.
- `rtl/security_trng_axi.v`: clock 20 MHz, lấy 1 bit/2000 clock = 10,000 mẫu/s;
  startup bỏ 1024 mẫu; RCT cutoff 41; APT window 1024/cutoff 793. Các cutoff giả định
  H >= 0.5 bit/mẫu và alpha=2^-20; giả định H phải được xác minh bằng đo thực tế.
  Health test chạy trước đóng gói/FIFO. Fault khóa DATA; reset/restart/stop xóa trạng thái.
  FIFO 32 word, tràn báo fault, không âm thầm mất mẫu.
- `mlkem_src/pl_trng.c`: timeout, kiểm tra ID/sampling divider/simulation/fault;
  khi đã đánh giá, SHA-256 mỗi nhóm riêng 8192 mẫu thô tạo 32 byte. Hai nhóm độc lập
  cấp 48 byte entropy+nonce cho HMAC-DRBG; lỗi xóa seed. Hash không tạo thêm entropy.
- Đây là triển khai thử nghiệm, chưa chứng nhận SP 800-90B/FIPS. Mỗi bản route khác
  có thể đổi đặc tính RO; cần đánh giá lại. Constraints chỉ khoanh vùng RO/sampler;
  không hạ mức kiểm tra DRC/CDC toàn thiết kế.

## Các bước người dùng thực hiện

1. Tại thư mục dự án, chạy bước chuẩn bị (không synthesis/implementation):

   ```powershell
   & D:/Xilinx/Vivado/2020.2/bin/vivado.bat -mode batch -source scripts/prepare_zc702_trng.tcl
   ```

   Script tạo project riêng `build/security/zc702_trng/zc702_trng.xpr`, thêm TRNG
   tại 0x40050000, nối clock/reset miền 20 MHz và giữ DAC/PLL. Script chưa được
   chạy trên Vivado; cần gửi log nếu Validate BD/module reference không thành công.
   Có thể chạy lại script sau lỗi: script mở project đã tạo, bỏ qua kết nối cùng net
   và dùng lại cổng AXI của TRNG thay vì thêm cổng trùng. Không xóa project để chạy lại.

2. Mở project mới, kiểm tra BD/address map rồi tự chạy synthesis, implementation,
   Generate Bitstream. Gửi timing summary, DRC, CDC và log. Kiểm tra RO còn đủ
   8 cell, 96 phần tử vòng và 16 FF sampler; constraints `security_trng_constraints.tcl` phải
   bắt đúng tên sau synthesis. Chỉ cho phép loop trong nguồn RO; không miễn trừ
   loop/CDC ngoài nguồn. Placement/route của nguồn cần kiểm tra thực tế trước đánh giá.

3. Export Hardware có Include Bitstream tới `build/security/zc702_trng.xsa`.
   Cập nhật Vitis platform bằng **XSA mới này** qua IDE; script update platform cũ
   trỏ `security_v2.xsa`, không dùng nhầm. Import/sync `mlkem_src/pl_trng.c`,
   `pl_trng.h` và bản `randombytes.c` mới vào application. Bảo đảm include path
   có thư mục gốc dự án để tìm `security_board_profile.h`.

4. Trong `security_board_profile.h`, đặt `SECURITY_PL_TRNG_PRESENT=1` **chỉ với XSA
   mới có TRNG**, giữ `SECURITY_PL_TRNG_ASSESSED=0`, `SECURITY_CUSTOM_ANALOG_BOARD=0`
   trên ZC702 không gắn analog. Tự build lại Vitis rồi nạp bitstream/ELF cùng phiên bản.
   Chưa bật cờ ASSESSED chỉ vì build hoặc health test PASS.

5. UART: reboot, chọn menu 9, lưu nguyên log. Thu 1,000,000 mẫu mất khoảng 100 giây
   cộng thời gian UART. Không có trusted session khi raw diagnostics chạy;
   không gửi hoặc ghi seed/key vận hành. Kết thúc phải có `TRNGRAW_V1 END PASS`.
   Chuyển log sang định dạng mỗi byte chứa một bit 0/1:

   ```powershell
   python scripts/decode_trng_capture.py uart.txt raw_samples.bin
   ```

   Gửi log và raw_samples.bin để kiểm tra dữ liệu, min-entropy và health failures.
   PASS ở đây chỉ là thu đủ mẫu, không phải chứng minh entropy. Cần nhiều lần khởi động,
   restart tests và điều kiện nhiệt độ/nguồn liên quan theo
   [SP 800-90B](https://csrc.nist.gov/pubs/sp/800/90/b/final), dùng bộ công cụ chính thức
   [NIST EntropyAssessment](https://github.com/usnistgov/SP800-90B_EntropyAssessment).
   Một file 1 triệu mẫu chỉ là bước đầu. Chỉ sau đánh giá mới cân nhắc bật ASSESSED và menu 6.

ZC702 nguyên bản kiểm thử được TRNG, ML-KEM/CCM và DMA loopback nội bộ khi đủ điều kiện
entropy. Đo tín hiệu DAC/IF/RF cần gắn phần cứng analog tương ứng.

## Kiểm thử đã thực hiện

`python tests/test_trng_capture.py`: PASS kiểm tra parser, chống nhận log thiếu/sai,
simulation/fault và tính độc lập cutoff RCT/APT. `python tests/run_trng_logic.py`:
PASS trên xsim 2020.2 cho AXI AW/W tách rời, read stall, WSTRB, startup, bit packing,
RCT, APT, overflow và fault gating. Stimulus mô phỏng là xác định, không dùng làm entropy.
Chưa chạy synthesis/implementation/build application cho các thay đổi TRNG/profile này.

## Sửa lỗi Designutils 20-1307

Vivado 2020.2 không cho dùng `if` trong XDC. Constraints TRNG đã chuyển sang
`rtl/security_trng_constraints.tcl`, đăng ký kiểu Tcl trong constraint set.
Với project đã tạo, chạy trong Tcl Console:

```tcl
source D:/XilinxProjects/project_3/scripts/register_trng_constraints.tcl
```

Sau đó người dùng reset/rerun synthesis và implementation tuần tự, jobs=1.
Không chỉ bỏ warning: cần xác nhận log implementation có `TRNG_CONSTRAINTS`
với 16 samplers và 8 first_stage, DRC/CDC không còn lỗi liên quan nguồn RO.

## Thu trực tiếp COM3, không phụ thuộc scrollback PuTTY

BSP đã chuyển stdin/stdout sang UART PS vật lý. Đóng PuTTY và các serial terminal
đang dùng COM3, để firmware chạy và chờ menu; từ PowerShell tại thư mục dự án:

```powershell
python scripts/capture_trng_serial.py --port COM3 --baud 115200 --start
```

Script gửi phím 9, lưu nguyên byte nhận được vào `uart_com3.txt`, chờ BEGIN/END,
kiểm tra đủ 31.250 word và tạo `raw_samples.bin` (1.000.000 byte, mỗi byte một bit).
Không in toàn bộ mẫu ra màn hình; file không bị giới hạn bởi scrollback.
Baud rate phải khớp cấu hình firmware. Mặc định timeout 240 giây. Không ghi đè
file đã có dữ liệu; lần sau dùng tên khác qua `--output` và `--samples-output`.
Nếu lỗi hoặc Ctrl+C, log một phần được giữ lại để chẩn đoán; không coi là mẫu hoàn chỉnh.
