# Đánh giá tích hợp ZC702 — 19/11/2026

## Kết luận và phạm vi

Board thật đã hoàn tất 15 cặp baseline/rekey; lượt 31 dừng do FatFS mount code 3 trước xử lý dữ liệu.
Không đạt đủ 30 cặp dự kiến. Không bỏ lượt thất bại hoặc tự coi chiến dịch hoàn tất.
32 WAV được sao lưu và so từng mẫu trên PC: 30 lượt mới và AR0026/27 từ 18/11, tất cả 0 sai khác.
Đây là loopback số xử lý file, chưa chứng minh audio live 48 kHz hoặc liên kết RF/OTA.

## Vì sao tích hợp và bài toán

Tích hợp để kiểm chứng quản lý khóa trên PS phối hợp với DMA/crypto PL trong cùng luồng dữ liệu.
Bài toán: chuyển khóa theo slot khi DMA hoạt động, bảo toàn dữ liệu và xử lý lỗi có kiểm soát.
Giá trị thực nghiệm nằm ở phối hợp trạng thái, deadline, buffer và xác thực giữa các khối.
Chưa khảo sát tính mới so với công trình khác; không coi việc ghép các thuật toán là thuật toán mới.

## Thiết kế thực nghiệm

- Một board/thẻ/input/bundle; 15 cặp theo thứ tự baseline rồi rekey, chưa ngẫu nhiên hóa.
- Mỗi lượt nạp lại cùng PL/ELF và tạo phiên KEM mới; không đổi RTL/clock/bitstream.
- Input PCM16 mono 1.248.533 mẫu 48 kHz; 305 block và 39.040 frame trong mỗi lượt thành công.
- Chi tiết tiêu chí PASS và điểm đo: PROTOCOL.md. Hash bundle/mã đo được lưu riêng.
- elapsed_us: từ sau sgx_start đến hết vòng worker, loại trừ KEM và hoàn tất/công bố WAV.
- max_gap_us: cực đại khoảng worker quan sát RX reap; không phải audio dropout hoặc độ trễ DMA thuần.
- P95(max_gap_us) là quantile của cực đại từng lượt, không phải quantile mọi block.

## Kết quả thời gian phần cứng

| Chỉ tiêu | Baseline n=15 | 3 rekey n=15 |
|---|---:|---:|
| Vòng worker (µs): median / P95 / min–max | 2839896.0 / 2867542.4 / 2839722–2878272 | 2839818.0 / 2853163.0 / 2839693–2870313 |
| Khoảng RX progress cực đại/lượt (µs): median / P95 / min–max | 12914.0 / 37264.5 / 11297–48195 | 12236.0 / 34566.2 / 11543–39007 |
| KEM setup (µs): median / P95 / min–max | 5527.0 / 5532.0 / 5525–5532 | 5527.0 / 5597.3 / 5525–5598 |

Chênh lệch theo cặp rekey−baseline: median 5.0µs; mean -1702.0µs; min/max -38521/30301µs.
Chênh lệch này gồm nhiễu SD/lập lịch, chưa tách chi phí nhân quả của rekey; giá trị âm không chứng minh nhanh hơn.
Chưa có baseline PS-only nên không định lượng tăng tốc do FPGA.
Thông lượng mẫu gốc median trong vòng worker: baseline 439640.4, rekey 439652.5mẫu/s.
Đây không phải wire throughput, độ trễ đầu-cuối hoặc bằng chứng pacing thời gian thực.

## Độ đúng và thử lỗi

- 1,171,200frame trong 30 lượt thành công; MAC error=0.
- 45 sự kiện rekey khi DMA hoạt động; ARM/switch busy_mask=3, sai lệch observed−target bằng 0 hoặc 1 slot.
- Tất cả count/sequence/epoch và CRC board/model đạt; đã replay raw UART/program của 32 lượt.
- Negative control riêng: 29 MAC errors chủ động, quiesced=1, files_closed=1, không COMPLETE.
- Lượt31: mount code 3, phase 1, auth 0, quiesced 1, files_closed 1; không gộp vào timing.
- PC không có AR0058.WAV; TMP lịch sử AR0021/22/25 có sẵn, chưa quy nguyên nhân cho lượt mới.
- 32 WAV, mỗi file 1.248.533 mẫu, tất cả 0 sai khác so mô hình codec/FIR độc lập.
- Baseline/rekey và hai WAV 18/11 cùng hash file, không chỉ cùng CRC.
- ADPCM/FIR có biến đổi tín hiệu: tham chiếu là model xử lý tương ứng, không phải PCM input nguyên bản.

## Mô hình toán gắn với phép đo

- T_audio=N/fs; fixture này dài 26,011104 giây audio.
- R_eff=N/(elapsed_us/10^6): tốc độ xử lý mẫu gốc trong khoảng timer.
- Delta_i=T_rekey,i−T_baseline,i: chênh lệch theo cặp, giữ nguyên dấu.
- e_slot=observed_slot−target_slot: cần nêu tiêu chí chấp nhận 0..1 slot, không gọi là chính xác tuyệt đối.
- E=sum(PCM_board[n] != PCM_model[n]); kết quả E=0 trên 32 WAV đã đọc.
- B_usable>=R_stream*T_stall+B_margin: ngân sách buffer thiết kế, cần đo đúng điểm dữ liệu.

## Trade-off và giới hạn

| Lựa chọn | Lợi ích cần kiểm chứng | Chi phí/giới hạn |
|---|---|---|
| PS–PL | Phối hợp quản lý khóa và xử lý luồng | Giao tiếp, đồng bộ và trạng thái lỗi |
| Rekey bất đồng bộ | Chuyển khóa khi DMA hoạt động | Staging, deadline và epoch |
| SG/multi-buffer | Xử lý file theo block | Cache, ownership, descriptor và SD stall |
| MAC/gating | Ngăn công bố đầu ra khi xác thực lỗi | Tag, buffer và thời gian xác thực |
| TRNG PL | Nguồn mẫu vật lý tại thiết bị | Đánh giá môi trường/conditioning còn mở |
Không suy từ kết quả này thành PFS, nguồn entropy đã chứng nhận, khả năng RF hoặc hai thiết bị độc lập.

## Khả năng sẵn sàng và việc còn thiếu

Đã đủ dữ liệu cho độ đúng của loopback/rekey và một phép thử lỗi MAC; độ ổn định mount thẻ còn là giới hạn thực tế.
1. Điều tra mount code 3, giữ nguyên mọi thất bại; đo tiếp phải ghi cohort sau can thiệp riêng.
2. File lớn/EOF fixtures cần chuẩn bị trên thẻ sau backup rồi đo board và so từng mẫu.
3. Hopping V3/SG quanh rekey cần bit/LTX quan sát tương ứng; audio PASS không xác nhận hopping.
4. LUT/FF/BRAM/DSP và timing phải gắn đúng build; timing manifest là hồ sơ đã lưu, chưa chạy STA mới.
5. Chưa có đối chứng PS-only, đo công suất, pacing live hoặc phép đo RF.

## Bằng chứng và trạng thái

- runs.csv / summary.json / analysis.json: từng lượt và thống kê15 cặp.
- independent_replay.json: kiểm lại 30 lượt thành công, 1 negative control và 1 mount failure.
- pc_wav_comparison.json / card_wavs/:32 WAV và kết quả kiểm mẫu.
- sd_inspection.json / sd_root_backup_manifest.json: kiểm tra và backup file gốc của thẻ; 69 file đọc được, 1 mục tên bất thường không đọc được.
- Windows từ chối chạy CHKDSK chỉ đọc; chưa có chẩn đoán filesystem hoặc nguyên nhân mount.
- measurements.png / measurements.pdf: biểu đồ xuất độc lập.
- Baseline sau lỗi chưa được phục hồi; trạng thái lỗi đã quiesced/files_closed, thẻ chuyển sang PC.
- COM3 đã kiểm mở/đọc/đóng độc quyền thành công; receipt port_release.json.
