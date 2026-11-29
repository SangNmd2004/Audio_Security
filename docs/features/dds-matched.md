# Đối chứng DDS cùng độ rộng P10/W10

Phạm vi: tái dựng paper giữ nguyên, so với biến thể DDS Compiler10-bit phase/10-bit output.
Đây là biến thể chuẩn hóa,không phải cấu hình production P28/W12 hiện đang dùng.
SEL=0,cùng clock200MHz và cùng TW10;Noise_Shaping=None,Amplitude=Full_Range,Memory_Type=Auto,Latency=Auto.
Paper unsigned offset-binary,DDS signed;đánh giá theo gain/DC chuẩn hóa,không ép hai bảng ROM bit-exact.
Memory mapping,rounding,biên độ cực đại và pipeline có thể khác;phải công bố khi diễn giải kiến trúc.

## File sở hữu

- `research/dds_matched/test_equal.py`:kiểm closed-form phase,chuẩn bị TB và phân tích real-IP simulation.
- `research/dds_matched/matched_harness.v`:fixture thuần số,ba tone53/73/151 rồi quét1024TW.
- `research/paper_bpsk/beritelli_bpsk.v`:baseline giữ nguyên;ROM tạo từ hợp đồng đã kiểm.
- Hồ sơ simulation:`reports/dds_matched_20261126/`;board:`reports/dds_matched_board_20261126/`.

## Hợp đồng capture

Cycle32;mode=cycle[19:17],mỗi mode131072clock.Mode0/1/2 giữTW53/73/151;mode3..7 quétTW=cycle[15:6].
Mỗi segment có tổng increment chia hết1024,nên phase được kiểm closed-form mà không suy phase từ output.
Probe0:paper[9:0],SEL0[10],TW[20:11],cycle[52:21],valid[53],reserved[63:54]=0.
Probe1:DDS bus mẫu[15:0],phase10[25:16],zero[43:26],data_valid[44],phase_valid[45],zero[63:46].
Probe2:tick khi valid và cycle mod32=15.ILA phải Native,độ rộng thực64/64/1,không suy chỉ từ CONFIG.
FFT coherent16384mẫu mỗi tone ở mô phỏng;biên độ ký số và phase lag được đo/tách riêng.
RMS tolerance khóa trước=.006,gain507..513,absDC<2;DDS phase phải đúng toàn bộ theo một lag duy nhất.

Không sửa hệ thống production,không nạp kit hoặc chạy synth/impl tự động;user tự build sau khi simulation và project đạt gate.

## Kết quả và project chuẩn bị
Model kiểm đủ1048576clock trong một chu kỳ fixture và wrap32bit:PASS.
Real-IP simulation PASS599934mẫu,phủ1024TW;paper0sai,DDS phase0sai,lag1tag,configLatency3.
DDS gain510.033,DC0.00211,RMS chuẩn hóa0.00225903 nhỏ hơn tolerance0.006 đã khóa trước.
TạiTW53/73/151:paperSFDR76.6419dBc,IPchuẩn hóa75.5330dBc,cùng FFT16384mẫu mô phỏng;boardFFT4096mẫu đã xác nhận bên dưới.
Độ rộng bằng nhau nhưng representation/rounding/biên độ và memory mapping vẫn khác;chưa kết luận chỉ do kiến trúc.
`prepare_sim.tcl` tạo project/IP/mô phỏng;`prepare_board.tcl` tạo BD và kiểm cùng config/pin64/64/1;không launch synth/impl.
`build_manually.tcl` để user tự build project `D:/FHMatch_20261126/fhmatch.xpr`,jobs1/maxThreads1.
BD cuối làmatched_eq,topmatched_eq_wrapper,config sau validate khớp simulation và pin thực64/64/1;user đã hoàn tất synth/impl/bitstream trước campaign.
Script dùng eq_dds_config riêng vì automation có thể ghi đè biến config chung;guard kiểm actual config trước khi đánh dấu READY.

## Thu thập sau user build
`export_board.tcl` đã xuất cùng-run bit/LTX/XSA,resource và existing runstats,không launchbuild hoặc tính lại STA.
Scope paper11LUT/10FF/1RAMB18;matchedDDS11LUT/43FF/1RAMB18;DSP0.Các scope không bao harness/ILA.
Existing metadata WNS+0.230007ns,WHS+0.019581ns,TNS/THS/TPWS0;không suy Fmax hoặc full timing coverage mới.
`matched_capture_checker.py`,`test_capture.py` kiểm4mode và8loại lỗi,tất cảPASS trước khi nạp.
`capture_board.tcl`,`run_board.py` chuẩn bị8cửa sổ,total32768cặp;phase lag1khóa trước.
Golden IP1024phase được trích từreal-IPsimulation và kiểm nhất quán;hardware sẽ so bit-exact với golden này,không với ROM tác giả.
Sau xác nhận SD vềkit,đã nạp/capture/phục hồi:BOARD_MATCHED_DDS_DIGITAL_PASS,8cửa sổ/32768cặp;paper0bit sai/IPvendor0bit sai/phase0sai.
Ba tone53/73/151 đều SFDRpaper76.6419/IP75.5330dBc,FFT4096;RMSfixedphase0.00224579–0.00226756.
`comparison_resources.csv`,`comparison_tones.csv`,`raw_replay.json` đã chốt số liệu cho biểu đồ;chưa vẽ charts mới.
Baseline cuối AR0121 PASS/quiesced,MAC0,CRC8c2eec53,COM3 mở lại/nhả;SD ởkit.WAV AR0121 chưa soPC,không gộp16WAV cũ.
