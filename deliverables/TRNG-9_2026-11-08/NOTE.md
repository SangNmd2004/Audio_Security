# TRNG-9 — Hồ sơ tiến độ ngày 08/11/2026

**CHƯA ĐỦ ĐIỀU KIỆN DONE.** Chỉ có kiểm thử offline; không có board/cấp phép nạp trong phiên này.
Chủ task: Nguyễn Minh Sang. Source/tests/hồ sơ do Codex chuẩn bị để chủ task rà soát.
Không sửa Jira, artifact W1, RTL production hoặc project Vivado đang dùng.
Nguồn yêu cầu: `jira_snapshot.json`, đọc trực tiếp từ TRNG-9 ngày 08/11/2026.

## 1. File trong gói

| File | Vai trò |
|---|---|
| trng9_capture.sv | Lõi TRN2 ứng viên, RO/XOR/sampling/health/FIFO/AXI4-Lite + AXIS |
| test_trng9.sv | Test XOR, cấu hình, handshake/stall, packing/tail và fault |
| trng9_pingpong.c | Controller ownership hai buffer và adapter Xilinx SG tùy chọn, chưa thử board |
| run_checks.py | Compile/chạy C mock và XSIM; không mở COM hoặc nạp board |
| logs/host_tests.txt | Kết quả native C, 10 ca |
| logs/rtl_tests.txt | Kết quả behavioral simulation |
| logs/arm_api_compile.txt | Compile ARM adapter SG thành object; dùng BSP cũ để kiểm tra API |
| offline_results.json | Phạm vi PASS offline và hash source |
| MANIFEST.json | Hash file và cờ `task_done_eligible=false` |

ZIP có thêm neoTRNG.vhd, LICENSE BSD-3-Clause và UPSTREAM.json để tái lập.
Không kèm XSA/bit/BSP/ELF cũ như thể đã chứa lõi mới.

## 2. Cấu hình đã xác nhận và phạm vi

Theo lựa chọn của chủ task: số RO được chọn lúc build, mặc định 8, không đổi lúc chạy.
RO_COUNT hỗ trợ 1..8; các cell có NUM_INV=5+2*i và đầu ra XOR.
SAMPLE_DIV là tham số build, mặc định 2000; tốc độ mẫu bằng clock AXI thực tế / SAMPLE_DIV.
TARGET_WORDS mặc định 31250, tương ứng 1.000.000 bit; FRAME_WORDS=1024.
Tất cả word đầy 32 bit, TKEEP=0xf. Có 30 frame đủ 1024 word và frame cuối 530 word.
Chưa hỗ trợ target có số bit không chia hết cho 32; không tính padding thành bit nguồn.
Bit đầu được đóng vào bit31 của word; byte order khi xuất file phải chốt với người làm transport.
Lõi mới độc lập, chưa nối vào DMA/BD, chưa synthesis/route hoặc đánh giá nguồn vật lý.

## 3. Giao diện ứng viên để rà soát trước tích hợp

AXI4-Lite 32 bit, address 6 bit. ID mới TRN2 tránh nhầm với TRN1 production.

| Offset | Nội dung |
|---|---|
| 0x00 | ID=0x54524e32 |
| 0x04 | CONTROL: ghi 3 start/restart khi idle, FIFO empty, không fault; ghi 0 stop lấy mẫu |
| 0x08 | STATUS: bit0 startup, bit1 FIFO available, bit2 fault, bit3 SIM, bit4 run, bit5 done; [21:16] FIFO count |
| 0x10 | samples, gồm cả 1024 mẫu startup |
| 0x14 | Sticky fault: RCT=1, APT=2, FIFO overflow=4 |
| 0x18 / 0x1c | SAMPLE_DIV / RO_COUNT |
| 0x20 / 0x24 | produced / accepted, số word sau startup và word AXIS đã handshake |
| 0x28 / 0x2c | TARGET_WORDS / FRAME_WORDS |

Không có MMIO DATA pop ở 0x0c. Không được dùng driver TRN1 để đọc lõi này.
AXIS giữ DATA/KEEP/LAST/VALID khi stall, kể cả khi fault xuất hiện; không rút lại beat đã valid.
Khi fault, ngừng nhận mẫu mới; các word đã xếp hàng có thể vẫn đi ra AXIS.
Phía nhận phải loại toàn bộ phiên khi fault/timeout, không công bố một phần file.
Stop không flush FIFO giữa một beat đang stall. Fault cần reset an toàn để phục hồi, không restart lặp che lỗi.
RCT/APT dùng ngưỡng ứng viên từ RTL cũ: 41 và window1024/cutoff793; chưa đánh giá lại tính phù hợp vật lý.

## 4. Kết quả đã chạy trên PC

- C native GCC: compile với -Wall -Wextra -Werror -pedantic, PASS 10 ca trong logs/host_tests.txt.
- Nhánh TRNG9_ZYNQ_SG compile ARM thành object thành công; chưa link ELF hoặc kiểm thử DMA/cache trên board.
- Ca thành công: mock 31250 word, 31 lần hoàn thành buffer, đổi ownership hai buffer.
- Ca lỗi: timeout, DMA error, short length, health fault, submit/start error, counters sai, chưa done và sink error.
- Mô phỏng: RO_COUNT=1/4/8, SAMPLE_DIV=2/4/1; kiểm XOR zero/one-hot/parity, AW/W riêng, stall AXIL/AXIS, packing/TKEEP/TLAST và tail frame.
- Cấu hình 8 RO truyền 1.000.000 bit **synthetic** qua AXIS scoreboard; đây không phải file raw vật lý ≥1 Mbit.
- Kiểm tra RCT, APT, overflow và từ chối restart khi active/fault; không ghi đè FIFO khi full.
- Không có phép đo RO/jitter, DMA vật lý, nguồn lỗi trên board hoặc kết luận entropy.

## 5. Đối chiếu yêu cầu Jira

| Yêu cầu | Trạng thái đúng phạm vi |
|---|---|
| Chọn RO/XOR/divider | Có source ứng viên và test; chưa có bitstream/cấu hình board |
| Handshake/stall/packing/tail | PASS behavioral simulation |
| Giao diện/định dạng đã chốt với transport | Chưa chốt đầy đủ; mục 3 là ứng viên |
| DMA ping-pong/cache | Controller mock PASS; có adapter SG/cache polling compile ARM, chưa tích hợp/thử thực tế |
| Pattern DMA trên board và counters | Chưa chạy |
| Nhiều vòng DMA ổn định trên board | Chưa chạy; không lấy 31 completion mock làm bằng chứng |
| Capture vật lý ≥1.000.000 bit + fault/loss/hash | Chưa có |
| XSA/bit/BSP/ELF khớp lõi mới | Chưa tạo; gói cũ TRN1 không thay thế được |
| Source/log/note và lệnh tái lập | Đã chuẩn bị trong gói này |

## 6. Các bước bắt buộc trước nghiệm thu board

1. Rà giao diện mới với transport; xác minh clock/reset/RO constraints trên hierarchy ro_cells/source_cell.
2. Trong bản clone, nối AXIS sang DMA S2MM và control AXI-Lite; chốt địa chỉ, loại DMA, IRQ và frame size từ cấu hình thực tế.
3. Rà/tích hợp adapter SG trong C theo XSA/BSP mới: chỉ dùng khi HasSg=1, HasStsCntrlStrm=0; không hỗ trợ simple DMA trong adapter này.
4. submit phải arm tối đa hai receive trước start; poll chỉ trả ownership sau completion và invalidate RX cache.
5. sink ghi file tạm; chỉ công bố khi valid=1, produced=accepted=DMA/file words và không lỗi. Khi lỗi phải dừng/reset an toàn, giữ log.
6. Synthesis/route, kiểm constraints/timing và xuất XSA/bit; tạo BSP/ELF khớp, test pattern DMA trước nguồn RO.
7. Khi có board được phép nạp, capture nguồn vật lý ≥1 Mbit; lưu cấu hình, counters, fault/overrun/loss, thời gian, raw/hash và ảnh thật.

Adapter nhận verified_base và dma_device_id từ caller, không tự chọn địa chỉ/IRQ.
Adapter polling, hai BD, buffer cache-aligned; giữ toàn bộ output tạm trong RAM và chỉ dump word khi valid=1.
Poll budget là số lần thử, chưa hiệu chỉnh theo thời gian board. Text dump chưa phải frame CRC16 của TRNG-11.

## 7. Chạy lại và upload

Từ thư mục gốc workspace: `python deliverables/TRNG-9_2026-11-08/run_checks.py`.
Cần Vivado 2020.2 tại D:/Xilinx và GCC tại C:/msys64/mingw64/bin; ZIP có dependency vendor.
Có thể chụp source và terminal PASS offline; ghi đúng nhãn synthetic/mock.
Upload TRNG-9_submission.zip để báo **tiến độ**; giữ In Progress đến khi đủ hàng nghiệm thu vật lý.
Comment đề xuất: “Đã chuẩn bị source RO/AXIS và controller ping-pong tham chiếu, test offline PASS.
Adapter SG mới compile-check; chưa tích hợp/routed build hoặc capture vật lý; chưa đủ Done. Kèm note, test/log và hash.”
