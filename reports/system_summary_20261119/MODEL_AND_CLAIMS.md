# Mô hình toán và phạm vi minh chứng

## Mô hình bám triển khai V3

- T_audio=N/fs; vớiN=1.248.533,fs=48.000Hz:26,011104giây audio trong file.
- R_eff=N/(T_worker_us/10^6):thông lượng mẫu gốc trong vòng worker,không phải tốc độ wire/RF.
- Delta_i=T_rekey,i−T_baseline,i:chênh lệch theo cặp,không tách nhân quả khỏi nhiễu SD/lập lịch.
- e_slot=observed_slot−target_slot; tiêu chí runner0..1slot; không gọi mọi sự kiện trùng slot tuyệt đối.
- E=sum(PCM_board[n] != PCM_model[n]); E=0 kiểm tính đúng của codec/FIR/crypto pipeline,không đo chất lượng audio so input.
- n_block=ceil((N+64)/4096); frame_count=128*n_block; last_seq=frame_count−1.
- RAM_pool=2*8*4096*4=262.144byte=256KiB; chưa gồm BD/metadata/static/stack/heap.
- B_usable>=R_stream*T_stall+B_margin là ngân sách thiết kế,cần đo đúng điểm dữ liệu và worst-case service delay.
- k_hop,e=HKDF-SHA256(SS,salt=PQFHSS/v3/session,info=TRANSEC-role||direction8||session64||epoch32)[0:16].
- Role đầy đủ: PQFHSS/v3/TRANSEC; k_enc dùng role riêng PQFHSS/v3/COMSEC.
- PRF_input128=0x80||zero24||epoch32||slot32||zero32; hop_index=LSB6(AES128(k_hop,e,PRF_input)).
- FTW(f)=floor(f*2^28/f_DDS),f_DDS danh định200MHz; step=floor((FTW(stop)−FTW(start))/63).
- FTW_channel=FTW(start)+hop_index*step; lượng tử hóa và CDC phải kiểm bằng capture tương ứng.
- CCM nonce=session64||sequence32; sequence không reset theo rekey và phải dừng trước wrap.
- Các biểu thức này mô tả triển khai; chưa tự chứng minh toàn bộ giao thức an toàn hoặc PFS.

## Mapping đóng góp–minh chứng

| Phát biểu | Bằng chứng | Phạm vi được nói |
|---|---|---|
| Quản lý khóa phối hợp DMA | 30 cặp và file lớn,93 rekey | Functional trên một ZC702 |
| Đổi khóa giữ đúng dữ liệu |76 WAV/88.682.487 phép so,E=0 | Bao gồm dữ liệu lặp và2 file lịch sử |
| Xử lý EOF/tail đúng |8 ca EOF board/so PCM | Các biên đã chọn,chưa mọi độ dài file |
| Dừng khi lỗi |1 MAC +5 driver chèn +1 DMA halt | Một số fault model;driver chèn khác lỗi media tự phát |
| Chi phí FPGA |LUT/FF/BRAM/DSP/timing baseline | Toàn thiết kế có debug,chưa đối chứng tăng tốc PS-only |
| Hopping tích hợp quanh rekey |Checker/ELF và observer timing/DRC đạt | Chờ XSA/bundle và capture board |

## Hồ sơ lịch sử,không phải phép đo mới của chiến dịch này

- Hopping16/10:mode1/4/7,mỗi mode1024hop/64kênh,PRF/CDC/FTW/DDS PASS dưới khóa diagnostic công khai.
- Chu kỳ nguồn V2:200001/2001/261clock; không dùng các số này thay cho V3.
- Dữ liệu đó không xác nhận hopping V3/SG quanh rekey hoặc DAC/LO/RF.
- TRNG14/10:hai capture1.000.000mẫu; non-IID estimate0,8532825 và0,8796606bit/mẫu.
- Restart RO-enable1000x1000mẫu:Hr0,9058515,Hc0,8409643,HI0,8532825;min0,8409643bit/mẫu.
- Đây là thống kê trên dataset/điều kiện đã đo; không phải power-cycle1000lần hoặc chứng nhận toàn nhiệt độ/điện áp/conditioning.
- Giữ ASSESSED=0; không suy thống kê random/entropy thành chứng nhận an ninh hoặc FIPS.

## Giới hạn của số đếm và so sánh

- 82receipt mới gồm74success,7negative chủ động,1mountfail;2WAV ngày18/11 chỉ bổ sung kiểm mẫu.
- 76file khác tên không đồng nghĩa76đầu vào độc lập; audio chính được lặp qua nhiều phiên.
- Số phép so mẫu88.682.487 là khối lượng kiểm tra,không phải số mẫu độc lập để suy entropy/BER/FER.
- 63raw replays của ma trận trước và76WAV là hai tập khác mục đích; không cộng thành một tổng thử nghiệm.
- API D:/PVHop/pvhop.xpr xác nhận WNS−0,337313ns,TNS−1,803357ns,WHS+0,048598ns; bit tạo xong chưa đồng nghĩa timing đạt.
- Nguyên nhân trực tiếp nằm ở XSDB/readback ILA tại200MHz;divider debug100MHz đã cho WNS+0,048ns/WHS+0,012ns.
- Không giảm clock xử lý/lấy mẫu hoặc thêm multicycle/false-path;divider debug100MHz được kiểm thực trong netlist và STA.

## Nguồn hiện có

- docs/features/rekey-v3.md và rekey_v3_session.c:mô hình wire/KDF/slot.
- reports/integration_measurement_20261119_resume/:ma trận chính và waveform kiểm mẫu.
- reports/priority_validation_20261119/:file lớn/EOF/fault/tài nguyên.
- docs/results/HOPPING_BOARD_PASS_20261016.md và docs/TRNG_NIST_RESULTS.md:hồ sơ lịch sử.
- reports/timing_diagnosis_20261119/path_summary.txt:định vị endpoint và timing từ API Vivado.
