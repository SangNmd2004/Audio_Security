# Bốn mục kiểm chứng ưu tiên — ZC702, 19/11/2026

## Trạng thái

| Mục | Kết quả hiện có | Giới hạn |
|---|---|---|
| File lớn/EOF | Board và so từng mẫu PASS | Một kit/thẻ; diagnostic chỉ chọn đường dẫn input |
| Hopping V3/SG quanh rekey | OBSERVER_BUILD_RUNNING | Chỉ chốt sau capture bit/LTX tương ứng |
| Tài nguyên/timing | Đã trích bằng API implementation SG baseline | Các path RO-TRNG và I/O chưa constraint được giữ rõ |
| Lỗi và phục hồi | 5 lỗi driver chèn + dừng RX DMA thật + baseline phục hồi PASS | Lỗi driver chèn không phải media/DMA tự hỏng |

## File lớn và EOF

- File lớn 2.497.066 mẫu, vượt mốc RAM replay 2.097.152 mẫu; baseline và 3 rekey PASS.
- Hai WAV lớn khớp từng mẫu với mô hình ADPCM/FIR độc lập và khớp nhau.
- EOF đã chạy: 4031,4032,4033,4068,4095,4096,4097,8192 mẫu.
- Trường hợp 4031/4032 dùng1 block;4033 dùng2 block, kiểm đúng ranh giới tail64.
- Nguồn firmware streaming/crypto giữ nguyên; ELF EOF chỉ thêm linker wrapper chọn đường dẫn f_open.
- Adapter được host-test trước; có thêm ca lớn qua adapter để kiểm cả đường chọn file trên board.
- Tổng 13 WAV đã so: 10,024,908 mẫu,0 sai khác.
- Log giữ N=8 pool TX/RX,128KiB mỗi chiều và địa chỉ DDR cố định cho file nhỏ/lớn.
- Đây là bằng chứng cấu hình/mã nguồn về pool hữu hạn; chưa phải đo peak toàn DDR/stack/heap.

## Tài nguyên phần cứng của baseline SG

| Tài nguyên | Dùng | Có | Tỷ lệ |
|---|---:|---:|---:|
| Slice LUTs | 18698 | 53200 | 35.15% |
| Slice Registers | 23971 | 106400 | 22.53% |
| Block RAM Tile | 9.5 | 140 | 6.79% |
| DSPs | 31 | 220 | 14.09% |
| Bonded IOB | 48 | 200 | 24.00% |
| BUFGCTRL | 3 | 32 | 9.38% |

- Part xc7z020clg484-1; clock danh định20/200MHz.
- WNS +0.133571ns; WHS +0.017349ns; TNS/THS/TPWS=0.
- Run write_bitstream Complete,NEEDS_REFRESH=0; số đo lấy qua API,không thay bit baseline.
- check_timing:no_clock96,unconstrained_internal_endpoints192,no_input_delay1,no_output_delay17.
- Mọi path no_clock/internal-unconstrained được liệt kê đều thuộc RO-TRNG,đã lưu ví dụ hierarchy.
- Không thêm false-path để che cảnh báo; không suy slack dương thành STA đầy đủ của toàn hệ thống.
- Bảng này là toàn thiết kế baseline gồm debug; không quy tất cả tài nguyên cho riêng mật mã.

## Đường lỗi và phục hồi

- Đối chứng ELF wrapper no-op PASS,đầu ra khớp model.
- Lỗi trả về được chèn có kiểm soát tại f_read80,f_write3,f_sync1,f_close2,DMA reap10.
- Mỗi wrapper được host-test one-shot/pass-through trước khi ARM link và chạy board.
- Đọc/ghi/sync/DMA driver:quiesced1,files_closed1,không COMPLETE.
- Ca close trả lỗi sau real close:files_closed0 được báo trung thực,không công bố WAV.
- RX DMA thật:DMASR00010008 trước,dừng RS rồi DMASR00011009,halt đã xác nhận.
- Firmware timeout,abort,quiesced1,files_closed1,không COMPLETE;không rút thẻ khi đang ghi.
- Baseline gốc sau chuỗi lỗi PASS;WAV phục hồi đã so từng mẫu0 sai khác.
- So thư mục trên PC:chỉ11 WAV mới từ các lượt thành công dự kiến,không có WAV/TMP mới bất thường.
- TMP lịch sử có sẵn không bị xóa hoặc quy cho thử nghiệm mới.

## Sự cố SD trên PC

- Copy AR0101 từng bị OSError22;sau đó E:root báo WinError87.
- Bản sao dở0 byte và receipt lỗi được giữ;người dùng tháo/cắm lại đầu đọc.
- Sau đó AR0101 đọc/so model PASS;nguyên nhân thẻ/đầu đọc/USB chưa xác định.
- Không format hoặc sửa filesystem;input.wav gốc được khôi phục và kiểm SHA256.
- Chín fixture PV*.WAV được tạo riêng phục vụ tái lập,không ghi đè WAV đo trước.

## Hopping cần quan sát

- Clone observer đã validate,giữ toàn bộ endpoint data path cũ,clock20/200 và SG Control/Status0.
- Build jobs=1 được người dùng cho phép riêng;baseline không bị ghi đè.
- Firmware fixture dùng master công khai a0..bf,session mới từ RNG board,KEM_CALLS=0.
- Checker V3 derive khóa theo epoch và PRF input độc lập;host test1 đúng/6 sai là synthetic only.
- Chỉ physical capture1024 event source/destination cùng UART3 rekey mới được gọi hopping PASS.
- Sau khi đo phải nạp lại bundle hardened baseline và xác minh COM3 đã nhả.

## Bằng chứng

- large_runs.json/eof_runs.json/control_recovery_runs.json:receipt từng lượt thành công.
- *_pc.json và wav_captures/:file đầu ra và kiểm mẫu.
- fault_runs.json,fault_run_1..5/,dma_halt/:raw evidence các lỗi.
- baseline_resources.csv/.json,coverage_classification.txt:hardware/timing/constraint.
- observed_project_ready.txt,HOP_BUILD_HANDOFF.md:project mới và quy trình build/capture.
- SD_ACTIVE.json:input gốc đã phục hồi;thẻ hiện ởPC sau lấy dữ liệu.
- Các checkpoint đo30 cặp trước được giữ nguyên.
