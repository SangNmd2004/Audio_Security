# Tích hợp ZC702: kết quả đo và giới hạn — 19/11/2026

## Kết luận

Đã hoàn tất 30 cặp baseline/rekey trên board thật, chia hai đợt 15 cặp trước/sau tháo cắm thẻ.
Có 1 lượt thất bại khi mount thẻ giữa hai đợt; giữ riêng lỗi, không xóa khỏi hồ sơ.
Đã chạy thêm 1 baseline cuối để phục hồi trạng thái vận hành; không tính vào đối chứng 30 cặp.
Kết quả này chứng minh trong phạm vi loopback số theo file; không xác nhận live audio/RF/OTA.

## Vì sao cần tích hợp và bài toán hướng đến

Các khối đúng riêng lẻ chưa chứng minh sự phối hợp khóa, slot/epoch, DMA, buffer và công bố đầu ra.
Bài toán thực nghiệm: PS chuẩn bị khóa; PL chuyển khóa theo slot trong khi DMA đang hoạt động, giữ đúng dữ liệu và dừng có kiểm soát khi lỗi.
Đóng góp có thể bảo vệ là kiến trúc phối hợp và quy trình kiểm chứng trên SoC FPGA.
Chưa đối chiếu tài liệu nghiên cứu để xác lập tính mới; không gọi tổ hợp thuật toán sẵn có là thuật toán mới.

## Thiết kế phép đo

- Board ZC702; cùng bitstream/BSP/ELF hardened SG; nạp lại và tạo phiên KEM mới mỗi lượt.
- Clock danh định 20/200 MHz theo bundle; không đổi RTL hoặc build bit mới trong chiến dịch.
- PCM16 mono 48 kHz, 1.248.533 mẫu; 305 block, 39.040 frame/lượt thành công.
- 30 cặp theo thứ tự baseline rồi rekey; chưa ngẫu nhiên hóa, chỉ một board/thẻ/input.
- Hai cohort A/B được ghi rõ trong all_runs.csv; checkpoint A giữ nguyên bất biến.
- elapsed_us đo vòng worker sau sgx_start, không gồm KEM và hoàn tất/công bố file.
- max_gap_us là cực đại khoảng worker quan sát RX reap; không phải dropout audio.
- P95 của max_gap_us là quantile qua cực đại từng lượt, không phải toàn bộ block.

## Thời gian đo trên phần cứng

| Chỉ tiêu | Baseline n=30 | 3 rekey n=30 |
|---|---:|---:|
| Worker µs: median / P95 / min–max | 2839935.5 / 2876553.7 / 2839722–2878272 | 2839889.5 / 2872878.8 / 2839693–3441428 |
| RX progress interval cực đại/lượt µs: median / P95 / min–max | 17233.5 / 45309.9 / 11297–48195 | 13578.0 / 42805.0 / 11481–138085 |
| Keygen µs: median / P95 / min–max | 1635.5 / 1637.0 / 1634–1639 | 1636.0 / 1659.5 / 1634–1660 |
| Encaps µs: median / P95 / min–max | 1827.0 / 1828.0 / 1825–1829 | 1827.0 / 1849.5 / 1826–1850 |
| Decaps µs: median / P95 / min–max | 2064.5 / 2066.6 / 2063–2067 | 2065.0 / 2088.0 / 2063–2088 |
| KEM setup µs: median / P95 / min–max | 5527.0 / 5532.0 / 5525–5532 | 5527.5 / 5596.6 / 5525–5598 |
| KDF khởi tạo µs: median / P95 / min–max | 201.0 / 201.0 / 200–201 | 201.0 / 201.0 / 200–201 |

| Cohort | Chế độ | Worker median / P95 / max (giây) |
|---|---|---:|
| A_before_mount_failure | baseline | 2.839896 / 2.867542 / 2.878272 |
| A_before_mount_failure | rekey | 2.839818 / 2.853163 / 2.870313 |
| B_after_card_reinsertion | baseline | 2.839960 / 2.875755 / 2.877991 |
| B_after_card_reinsertion | rekey | 2.839923 / 3.044913 / 3.441428 |

Một lượt rekey có worker 3,441428 giây và RX progress interval cực đại 138,085 ms; giữ nguyên điểm này.
Không quy nguyên nhân cho SD hay mất mẫu realtime khi chưa có timestamp/đối chứng tương ứng.

Chênh lệch rekey−baseline theo cặp: median -5.5 µs; mean 17057.2 µs; min/max -38521/568889 µs.
Đây là chênh lệch quan sát có nhiễu SD/lập lịch; chưa tách riêng chi phí nhân quả của rekey.
Không có baseline PS-only nên chưa định lượng mức tăng tốc do FPGA.

## Độ đúng, đồng bộ và đường lỗi

- 2,342,400 frame trong 60 lượt chính thành công; lỗi MAC thông thường = 0.
- 90 sự kiện rekey; sai lệch observed−target 0..1 slot, ARM/switch busy_mask=3.
- Tiêu chí slot của runner là target hoặc target+1; không tuyên bố mọi sự kiện trùng slot tuyệt đối.
- Negative control: 29 MAC errors chủ động; firmware quiesced=1, files_closed=1, không công bố COMPLETE.
- Mount failure: phase1, code3, auth0; DMA/file dừng sạch, không công bố WAV mới.
- PC sau đợt A không có AR0058.WAV; sau cắm lại, baseline đợt B mới tạo AR0058.WAV.
- Replay 63 raw UART/program, gồm 61 lượt thành công, negative control và mount failure.
- PC: ALL_PCM_PASS, 63 WAV, mỗi file 1.248.533 mẫu; xem pc_wav_comparison.json.
- Các WAV so với cùng mô hình ADPCM/FIR độc lập; khi tất cả khớp thì baseline/rekey cũng khớp nhau.

## Mô hình toán phục vụ minh chứng

- T_audio=N/fs=26,011104 giây cho fixture này.
- R_eff=N/(elapsed_us/10^6): thông lượng mẫu gốc trong khoảng đo worker, không phải tốc độ đường truyền RF.
- Delta_i=T_rekey,i−T_baseline,i: so sánh theo cặp; dữ liệu chia cohort trước/sau can thiệp.
- e_slot=observed−target; báo phân bố/sai lệch cực đại theo đúng tiêu chí 0..1 slot.
- E=sum(PCM_board[n] != PCM_model[n]); mục tiêu E=0, không yêu cầu bằng PCM input trước ADPCM/FIR.
- B_usable>=R_stream*T_stall+B_margin: ngân sách thiết kế buffer; không dùng trung bình thông lượng để bảo đảm không mất mẫu.
- Với đích 48 kHz, 4096 mẫu ứng với 85,333 ms; đây là ngân sách thiết kế, chưa phải pacing đã chứng minh.

## Trade-off và giới hạn

| Lựa chọn | Lợi ích cần chứng minh | Chi phí/giới hạn |
|---|---|---|
| PS–PL | Phối hợp điều khiển và xử lý luồng | Giao tiếp, CDC, trạng thái lỗi |
| Rekey bất đồng bộ | Chuyển khóa khi DMA hoạt động | Staging, deadline, đồng bộ epoch |
| SG/multi-buffer | Xử lý theo block và buffer hữu hạn | Descriptor, cache, ownership, SD stall |
| Xác thực/gating | Ngăn đầu ra không hợp lệ | Tag, buffer và thời gian xác thực |
| TRNG PL | Nguồn mẫu vật lý tại thiết bị | Đánh giá môi trường/conditioning còn mở |

## Minh chứng đóng góp và mức sẵn sàng

| Nội dung | Bằng chứng hiện có | Giới hạn còn lại |
|---|---|---|
| Phối hợp PS/PL đổi khóa | 90 sự kiện in-flight và final epoch/count đúng | Một board và fixture |
| Bảo toàn đường xử lý | CRC/model và so PCM trên PC theo từng cohort | Chưa phải audio live |
| Dừng khi lỗi | MAC negative control và mount failure có receipt | Chưa bao phủ mọi lỗi SD/DMA thực |
| Độ ổn định vận hành | 60 lượt chính thành công, 1 mount failure được giữ lại | Nguyên nhân mount chưa xác định |
| Hopping số | Hồ sơ mode1/4/7 ngày16/10 | Chưa hồi quy V3/SG quanh rekey |
| Tài nguyên/timing | Bundle lưu WNS +0,134ns, WHS +0,017ns của build tương ứng | Chưa xuất LUT/FF/BRAM/DSP mới |
| Entropy/TRNG | Hồ sơ thống kê cũ được giữ riêng | Không đo TRNG mới, không chứng nhận toàn điều kiện |

Không suy kết quả loopback thành RF/OTA, liên kết hai nút, PFS, công suất thấp hoặc entropy được chứng nhận.
File lớn/EOF, hopping tích hợp và đối chứng PS-only vẫn là các phép thử riêng chưa hoàn tất.

## Bằng chứng và trạng thái cuối

- all_runs.csv, analysis_all.json: số liệu từng lượt và thống kê theo cohort/gộp.
- independent_replay_all.json: kiểm tra raw evidence với model được tính lại.
- measurements_all.png/.pdf: biểu đồ có đường phân chia cohort.
- Đợt A: ../integration_measurement_20261119/REPORT.md và checkpoint ZIP riêng.
- Thẻ đã được backup chỉ đọc: 69 file gốc; 1 mục tên bất thường không đọc được.
- Windows từ chối CHKDSK chỉ đọc; không format hoặc sửa filesystem.
- Trạng thái checkpoint đo: COMPLETE_PCM_VERIFIED; thẻ hiện ở PC E:, dữ liệu trên thẻ giữ nguyên.
- Baseline phục hồi: 0:/AR0088.WAV; receipt D:\XilinxProjects\project_3\build\security\rekey_v3_board_runs\hardened_20261119_093009_7a932b93\result.json.
- COM3: đã kiểm nhả cổng bằng mở/đóng độc quyền.
