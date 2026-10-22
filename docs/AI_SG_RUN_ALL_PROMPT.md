# Prompt giao AI triển khai và kiểm thử SG

Copy nội dung trong khối bên dưới vào phiên AI có quyền truy cập workspace và board.
Đây là prompt điều phối; không phải script tự động chạy synthesis.

```text
Bạn tiếp quản dự án tại D:/XilinxProjects/project_3, làm việc bằng PowerShell.
Mục tiêu: hoàn tất bộ nạp SG từ XSA đã sửa, kiểm thử baseline rồi rekey trên ZC702,
lưu bằng chứng và checkpoint. Thực hiện công việc, không chỉ đưa ra kế hoạch.

1. Đọc và xác nhận trạng thái
- Đọc AGENTS.md, docs/features/streaming-rekey.md.
- Đọc docs/STREAMING_SG_BUILD_AND_TEST.md và docs/results/SG_BOARD_FAIL_20261020.md.
- Tuân thủ phạm vi đọc/sửa file, giới hạn LOC và quy trình test trước sửa logic.
- Không đọc trực tiếp .bd/.xci/.runs/.gen, log Vivado thô, dump ILA hoặc mlkem_src/.
  Dùng API Vivado và metadata HWH trong XSA để kiểm tra phần cứng.
- Không ghi đè checkpoint đã lưu, không đụng bộ nạp Simple/V3 đã PASS.

2. Xử lý điều kiện tiên quyết phần cứng
- Project: build/security/streaming_sg/streaming_sg.xpr; giữ clock 20/200 MHz.
- SG baseline ngày 20/10 đang FAIL, không được coi là đã PASS.
- Cấu hình lỗi đã xác nhận: C_SG_INCLUDE_STSCNTRL_STRM=1,
  nhưng M_AXIS_CNTRL và S_AXIS_STS không nối. RX không hoàn tất descriptor.
- Patch đã chuẩn bị: scripts/fix_sg_status_stream.tcl; yêu cầu tham số trên bằng 0.
- User tự chạy synthesis/implementation/generate bitstream theo build guide.
  Không tự launch các run này. Nếu chưa có bit/XSA mới, chuẩn bị hướng dẫn cụ thể
  và báo user cần source patch, build lại, kiểm timing/DRC rồi export XSA include_bit.
- Không sửa main project qua batch đồng thời khi GUI đang mở.
- Bit lỗi cũ có SHA256:
  a5d6d3542f29d947b1963c128dc0dd74d90dda94b2fdb86e7f179f15b7b8c784
  Không nạp lại bit này để thử SG tiếp.

3. Khi user đã có XSA mới
- Xác định đúng XSA user vừa export; hỏi đường dẫn nếu không xác định được.
- Kiểm SHA256, HWH và bit nhúng: SG=1, BTT=26, Control/Status Stream=0,
  TX/RX security V3, decoder 1.2, TRNG, clock 20/200, regmap và DDR phù hợp.
- Kiểm timing qua API/tóm tắt hợp lệ: run không stale, WNS/WHS >=0,
  TNS/THS/TPWS=0 và không còn DRC nghiêm trọng chưa xử lý.
- Nếu chỉ có XSA mà chưa có bằng chứng timing, ghi rõ thiếu xác nhận timing.
- Tạo workspace/platform/BSP mới có tên riêng theo thời điểm, giữ nguyên bản cũ.
- Dùng XSCT D:/Xilinx/Vitis/2020.2/bin/xsct.bat, standalone ps7_cortexa9_0,
  thêm xilffs, regenerate BSP và generate platform.
- Xác nhận BSP/ELF: HasSg=1, HasStsCntrlStrm=0, BTT=26,
  DMA base 0x40000000, IRQ61/62, stdout/stdin UART1 0xE0001000.
- Build từ gốc repo, thay NEW_BSP bằng thư mục BSP thực tế:
  python scripts/build_rekey_v3.py --nominal-lab --sg --bsp NEW_BSP
- Đây là kiểm thử TRNG ở điều kiện lab danh định, không chứng minh entropy toàn dải.
- Stage bộ nạp ở thư mục mới, manifest gồm XSA/bit/PS init/ELF và SHA256.
  Đọc schema runner trước khi tạo; không sửa nhãn bundle cũ để vượt guard.
- Xác nhận bit stage trùng bit trong XSA, BSP và ELF cùng nguồn XSA mới.

4. Kiểm thử chuẩn bị
- Chạy các test liên quan theo cách chạy được ghi trong từng file:
  tests/test_rekey_sg_dma.py, tests/test_sg_xilinx.py,
  tests/test_sg_capture_checks.py, tests/test_rekey_v3_board.py,
  tests/test_fix_sg_status_stream.tcl, tests/test_streaming_sg_prepare.tcl.
- Không bỏ guard để dùng BSP/bit không tương thích.

5. Nạp và kiểm thử board
- Board ZC702 trần, COM3, 115200 baud, 8N1; dùng loopback nội bộ.
- Giữ profile bare board: bỏ khởi tạo SPI DAC/PLL, không gọi ATT_Init,
  giữ lệnh DAC3171_Write(...0x46FC...) comment-out.
- Kiểm COM rảnh; nếu PuTTY giữ cổng thì báo user đóng, không kill hàng loạt.
- Kiểm hw_server TCP3121; chỉ khởi động hidden nếu chưa có server phù hợp.
- SD phải có input.wav PCM16 mono. Không reset/nạp khi còn ghi SD.
- Dùng manifest mới ở bước 3, thay NEW_MANIFEST bằng đường dẫn thực:
  python scripts/run_rekey_v3_board.py --bundle NEW_MANIFEST --mode sg_baseline
- Runner mặc định COM3/115200; kiểm --help nếu cần đổi cổng.
- Chỉ khi baseline PASS mới chạy:
  python scripts/run_rekey_v3_board.py --bundle NEW_MANIFEST --mode sg_async
- Mỗi lượt phải nạp PL/ELF và lập phiên mới; runner gửi menu6 rồi R hoặc A.
- Không dùng menu B/S Simple DMA trên bit SG.

6. Tiêu chí kết quả và xử lý lỗi
- Với fixture 1,248,533 mẫu/48kHz hiện tại: 305 BD mỗi kênh,
  39,040 frame xác thực, last seq39039, MAC error0, CRC đầu ra 8c2eec53.
- Baseline epoch1; async có 3 lần rekey thực sự trong khi cả hai DMA còn busy,
  epoch cuối4 và ranh giới slot đúng lịch. Kiểm đầy đủ bằng parser hiện có.
- WAV giữ đủ số mẫu, đúng thứ tự theo mô hình ADPCM/FIR; không yêu cầu PCM
  giống từng bit input vì ADPCM có mất mát. Nếu đổi fixture, tính lại kỳ vọng.
- Nếu lấy được WAV từ SD về PC: so từng mẫu với mô hình độc lập, so baseline
  và rekey; phân biệt kiểm CRC trên board với phép so toàn bộ WAV trên PC.
- Nếu FAIL: giữ UART/result/telemetry trước khi sửa; đợi SD đóng và DMA quiesce.
  Test hồi quy trước sửa logic, mỗi task sửa <=5 file, không tự đoán phần cứng.
- Không tăng timeout tùy tiện, bỏ MAC gating hoặc công bố WAV thiếu để đạt PASS.
- Không lặp nạp bundle đã biết lỗi; nếu cần sửa RTL/IP thì báo user build bit mới.

7. Lưu vết và báo cáo
- Lưu report riêng trong docs/results/, cập nhật feature/status khi có lỗi mới.
- Tạo checkpoint tên mới trong archive/validated_runs/ cùng .sha256;
  gồm nguồn thay đổi, test receipts, UART/result, manifest và hash artifacts.
- Không lưu khóa/shared secret vào log hoặc checkpoint.
- Nêu rõ: phần mềm test gì PASS, board test gì PASS/FAIL, còn thiếu gì.
- Đây là finite RAM replay qua ring SG; chưa phải audio live hay SD streaming.
  Kiểm phổ DAC/LO sẽ làm sau; không suy ra RF PASS từ loopback số.
- Báo tiến độ ngắn trong lúc làm. Chỉ hỏi khi thiếu đầu vào thật sự hoặc cần
  user tự generate bitstream; không hỏi lại quyền cho thao tác đã được giao.
```
