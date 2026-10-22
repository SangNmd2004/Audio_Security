# Prompt tiếp quản SG WAV / stress / SD streaming

Copy khối sau cho AI có quyền workspace và board.

```text
Bạn tiếp quản D:/XilinxProjects/project_3 trên PowerShell.
Dùng skill fhss_workflow; đọc AGENTS.md, .agents/rules/token_optimization.md,
docs/features/streaming-rekey.md và docs/results/SG_SOAK_20261020.md.
Chỉ đọc feature đang làm và <=5 source/task; mỗi task sửa<=5 file, test trước logic.
Không đọc mlkem_src/,BD/XCI,.runs/.gen,log/rpt Vivado thô,dump ILA hoặc quét cả repo.
Các đường dẫn build/archive cụ thể bên dưới được dùng để kiểm receipt/hash và checkpoint.
Không tự chạy synthesis/implementation,không sửa clock/pin hoặc tự đoán phần cứng.

MỐC BẤT BIẾN
- Parent checkpoint:archive/validated_runs/streaming_sg_board_pass_20261020.zip.
  SHA256:4bae03509c6c058f1a0ba23535cd4fada8fd3586be3ec606b26d7cfb1ec8acd7.
- Bộ nạp:build/security/streaming_sg_deploy_v2/manifest.json; giữ nguyên bit/XSA/BSP/ELF.
- Bit SHA256:ac82777b79deb3852ef90ebe724f2e45f770c6f1f06703fc54c860e006e7259a.
- HasSg1,HasStsCntrlStrm0,BTT26,DMA40000000,IRQ61/62,clock20/200MHz.
- COM3/1152008N1,JTAG localhost3121; board trần,không khởi tạo DAC/PLL.
- Mỗi run nạp lại PL+ELF và tạo KEM/session mới; không tái dùng key/nonce.
  k_hop/k_enc độc lập,tách miền PRF/CTR,epoch>=32bit,rekey theo slot,RX gating bắt buộc.

ĐÃ XÁC NHẬN TRONG PHIÊN TRƯỚC
1. WAV PC PASS:AR0003.WAV baseline và AR0004.WAV async lấy từ SD E:.
   1,248,533 mẫu/48kHz,0 mẫu sai so audio_reference.py,baseline=rekey,CRC8c2eec53.
   UART SG đối chiếu:305 BD/kênh,39040 frame,MAC0,rekey0/3,epoch1/4.
   Receipt:docs/results/SG_WAV_PC_20261020.json.
   Bản WAV:build/security/sg_wav_pc_20261020/.
2. Input ngắn16321 mẫu/5 BD:baseline PASS,640 frame,DMA46568us,CRCf532bf8d.
   AR0005.WAV đã sao lưu/so từng mẫu PC,sai khác0.
   Async EOF sớm bị từ chối đúng dự kiến;SD không có WAV/TMP mới từ ca lỗi.
   JTAG sau lỗi đọc hai DMASR00010009(halted),crypto không valid.
3. Input262144 mẫu/65 BD:7 phiên PASS(4 baseline,3 async),9 rekey in-flight,MAC0.
   DMA604093..604133us;WAV AR0006..AR0012 vẫn trên SD,chưa so từng mẫu PC.
4. Host:fast runner6/6,8 nhóm SG liên quan,48 ca tests/test_sg_soak.py đều PASS.
   RTL security PASS,gồm MAC gating/counter exhaustion/stalls;không phải board fault injection.

LỖI CẦN ƯU TIÊN
- Phiên thứ8,input262144,sg_async timeout90s chờ SESSION_READY sau lệnh6,trước DMA.
- Evidence:build/security/rekey_v3_board_runs/20261020_110243_2e1c72a5_sg_async/.
- Sau đó XSCT kết nối hw_server được nhưng jtag targets/targets rỗng qua hai lần kiểm.
- COM3 và FTDI Converter A/B vẫn hiện;user xác nhận board còn nguồn,cáp vẫn cắm.
- Chưa lấy được PC CPU,chưa có RCA;không quy ngay cho TRNG/KEM/SG.
- Không gọi soak PASS toàn bộ:8 run mới PASS,1 EOF rejection đúng,1 timeout bất thường.
- Không còn runner board nào đang chạy ở thời điểm checkpoint.

TRẠNG THÁI SD / FIXTURE
- SD đang ở ZC702,input.wav hiện262144 mẫu.
- Gốc được giữ ở SGORIG.WAV trên SD và build/security/sg_soak_20261020/original_input.wav.
- Trên PC đã có input_16321.wav,input_262144.wav,input_2097024.wav(512 BD).
- Fixture2097024 chưa test board;file medium chưa lấy về PC.
- Chỉ chuyển thẻ sau firmware đóng/unmount;không cho PC và board cùng truy cập SD.

THỰC HIỆN TIẾP
A. Kiểm kết nối:USB/JTAG/hw_server/UART;giữ evidence cũ,không in khóa/nonce/plaintext dump.
   Phân biệt mất target với firmware treo;hỏi user khi cần thao tác vật lý hoặc thiếu dữ kiện.
   Khôi phục kết nối rồi fresh load,baseline trước async;mọi lỗi lưu receipt riêng.
B. Lặp thêm input262144,rồi2097024 và input gốc;kiểm wrap,IRQ,count,sequence,epoch,in-flight.
   Chỉ gọi PASS khi runner và model CRC đều PASS;ghi cả lỗi/timeout,không bỏ qua để báo PASS.
   Lệnh chạy từ repo:
   python scripts/run_rekey_v3_board.py --bundle build/security/streaming_sg_deploy_v2/manifest.json --mode sg_baseline --input build/security/sg_soak_20261020/input_262144.wav
   python scripts/run_rekey_v3_board.py --bundle build/security/streaming_sg_deploy_v2/manifest.json --mode sg_async --input build/security/sg_soak_20261020/input_262144.wav
   --input chỉ chọn WAV mô hình trên PC;board vẫn đọc 0:/input.wav,phải đổi file trên SD tương ứng.
C. Lấy AR0006..AR0012 và WAV mới về PC,so từng mẫu model và baseline/rekey;
   scripts/verify_sd_loopback.py hỗ trợ --input --output --baseline --report.
   --log của script này chỉ hiểu SDLOOP_V1,không ASYNCRAM/SG:không ép log SG vào đó.
   Dùng run_rekey_v3_board.parse_uart(mode sg_*) để ràng buộc file/count/CRC/MAC/DMA/rekey.
   Không publish WAV khi auth_errors>0,DMA chưa quiesce sạch,thiếu BD/byte/epoch hoặc SD lỗi.
D. User đã chọn SD multi-buffer48kHz theo thời gian thực.
   Đọc docs/features/sd-multibuffer.md,docs/tasks/TASK-015-sd-multibuffer.md.
   Chưa triển khai streaming,chưa đo latency xilffs,chưa chọn RTOS worker hay SD nonblocking.
   Đo XTime quanh read/write/sync trên board trước sizing pool;không lấy I/O PC thay số xilffs.
   Bit replay hiện~440kword/s,chưa có bằng chứng pacing48kHz/TREADY xuyên codec/FIR.
   Không tự chọn IP/pin/clock/backend khi thiếu dữ kiện;chốt nhánh thiết kế với user trước logic.

KIỂM TRA VÀ LƯU
- python scripts/run_tests.py(output<=30 dòng);python scripts/check_loc.py.
- python tests/test_sg_soak.py;chạy lại test chuyên biệt khi có thay đổi liên quan.
- Hiện LOC0FAIL,6WARN cũ;doc mới<=120 dòng,STATUS có hard limit80 dòng theo checker.
- Mỗi task<=5 file;feature/status cập nhật cùng giao diện/lỗi mới;không ghi đè checkpoint PASS cũ.
- Checkpoint mới có tên streaming_sg_handoff_20261020_<time> trong archive/validated_runs/;
  lấy ZIP/SHA từ docs/results/SG_HANDOFF_CHECKPOINT_20261020.json và kiểm hash trước dùng.
- Báo cáo ngắn,gồm PASS/FAIL,số liệu,phạm vi bằng chứng và việc còn mở.
```
