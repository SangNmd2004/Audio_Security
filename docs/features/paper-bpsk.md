# Đối chứng Beritelli: BPSK/DDS nhảy tần

Nguồn:[bài báo gốc](https://ceur-ws.org/Vol-3118/p06.pdf),ICYRIME2021,kỷ yếu xuất bản2022.
Chưa tìm thấy RTL công khai trong PDF,metadata hai trường và tìm kiếm theo tên bài ngày25/11/2026.
Không kết luận tác giả chưa từng chia sẻ code ở nơi khác;đây là tái dựng theo mô tả.

## File sở hữu
- `research/paper_bpsk/beritelli_bpsk.v`:lõi đối chứng riêng,không sửa luồng vận hành.
- `research/paper_bpsk/reference.py`:tạo ROM1024x10 và hợp đồng giả thiết.
- `research/paper_bpsk/test_reconstruction.py`:mô phỏng/chấm từng mẫu,wrap/hopping/reset/FFT.
- `reports/paper_bpsk_reconstruction_20261125/`:bài gốc,ROM,contract và bằng chứng mới.

## Giữ đúng phần bài báo nêu
Tuning Word10 -> cộng vòng -> thanh ghi pha10 -> cộng0 hoặc512 theoSEL -> ROM1024x10.
SEL0 là pha0;SEL1 là phaπ.Không thêm PRF/LFSR rồi gán là thuật toán của tác giả.
Biên FPGA dừng tại mẫu số trước DAC/low-pass vẽ trongHình4;không mô phỏng analog chưa được mô tả.
Không thêm nén/mã hóa/bộ lọc vào lõi đối chứng thành phần.

## Các giả thiết phải công bố
Hình5 hiển thị dải dương gần0..1000,nên mặc định unsigned offset-binary10-bit.
Q[a]=clip(floor(511.5*(1+sin(2πa/1024))+0.5),0,1023),làm tròn half-up.
Tác giả không công bố bảng ROM;không khẳng định đây là đúng hệ số/rounding gốc.
Reset đồng bộ mức1,chỉ reset thanh ghi pha;ROM có output register,đọc pha trước cạnh clock.
ROM output không reset;sample tại cạnh reset đầu còn phản ánh pha trước reset.
Mỗi clock nhận TW/SEL,không CE/backpressure/serializer hoặc rate generator.
Full-cycle ROM dùng block RAM;không tối ưu quarter-wave hoặc mở rộng pha28 trong bản này.
Tác giả dùngVHDL,bản tái dựng dùngVerilog;pipeline/IO constraints/speed grade/tool version gốc chưa rõ.

## Kiểm tra và so sánh
`python research/paper_bpsk/test_reconstruction.py`
Kiểm đủ1024 địa chỉ ROM,1024 TW,haiSEL,đổiTW không reset,wrap,reset giữa stream và FFT coherent.
Clock200MHz dùng để đối chiếu cùng nền tảng;3ns của bài là mốc STA riêng,không gọi là Fmax đã đo.
So riêng lõi với thành phần tương ứng;không so13LUT của bài với toàn hệ thốngcrypto/DMA/ILA.
Phase width/quantizer/polarity/latency/clock/IO assumptions phải khớp hoặc ghi rõ khác biệt.
Các file `results.json` mới là bằng chứng của bản tái dựng,mô phỏng không thay số đo kit.

## Kết quả dựng lần đầu
Mô phỏng70570 mẫu:0 sai khác;phủ1024 tuning word và1024 địa chỉ ROM.
Vivado2020.2,OOC xc7z020clg484-1:11LUT,10FF,1RAMB18(tương đương0.5BRAM tile),0DSP.
Sau route:slack setup/hold nội bộ tại5ns là+2.536/+0.128ns;tại3ns là+0.536/+0.128ns.
OOC không có IOB/clock tree của board;chưa constrain timing bên ngoài,không kết luận Fmax hay tốt hơn tác giả.
Chưa nạp lõi đối chứng lên kit;chưa có điện năng/BER/RF đo mới.Baseline vận hành không bị thay đổi.
Hồ sơ và lệnh dựng:`reports/paper_bpsk_reconstruction_20261125/REPORT.md`.

## Bộ đo kit riêng
`paper_bpsk_harness.v`,`test_board_harness.py`,`build_board.tcl` nằm trong `research/paper_bpsk/`.
TW=cycle[15:6],SEL=cycle[5];dwell64/sample symbol32 clock là stimulus đo,không phải thuật toán bài báo.
Probe0:sample[9:0],SEL[10],TW[20:11],cycle[52:21],valid[53],reserved[63:54]=0.
Probe1=tick,đúng khi cycle mod32=15 và valid;capture qualify giúp4096 record phủ1024TW×haiSEL.
Pha trước mẫu tại cycle n:w=(n>>6)&1023,r=n&63,p=(32w(w−1)+rw) mod1024.
Resetn được đồng bộ nhả qua2FF;lõi đối chứng không đổi,metadata chốt cùng cạnh đọc ROM.
Harness simulation đã PASS6562 record,đủ2048 cặpTW/SEL và reset giữa luồng.
Build riêng dùng board preset ZC702 đã cài,PSFCLK1=200MHz,ILA;không gán chân DDR bằng suy đoán.
Kết quả mới:`reports/paper_bpsk_board_20261126/`;chưa nạp kit cho đến khi build/timing PASS.
`capture_board.tcl` chụp4096 record qualified,dense,và qualified_repeat;bắt buộc live probe0 đủ64bit.
`capture_checker.py` kiểm metadata/cycle/mẫu số bằng công thức;`test_capture_checker.py` dùng fixture công khai và các lỗi chủ động.
Hai cửa sổ qualified là kiểm lặp cùng stimulus,không tính là hai tập dữ liệu ngẫu nhiên độc lập.
`run_board.py` kiểm hash lõi/bit-XSA/bundle phục hồi,nạp fixture rồi capture/chấm;finally nạp lại baseline và chạy SG baseline phiên mới.
Fixture không dùng SD;phép baseline phục hồi sẽ ghi WAV mới theo runner đã có,không thay input SD.
26/11:user yêu cầu tự build;đã dừng batch ở implementation,synth hoàn tất,mở `D:/FHBpsk_20261126/fhbpsk.xpr` để reset/chạy lại impl_1 jobs1.
Chưa nạp fixture;hệ thống hiện trên kit không bị thay đổi,capture và baseline phục hồi chưa chạy.
Kiểm sau manual build:WNS−0.331ns,TNS−0.651ns,4setup endpoint;hold+0.021ns,pulse+1.250ns,bus skew4/4MET.
Cả4đường âm thuộc ILA XSDB s_daddr_r_reg -> slaveRegDo_mux,không phải lõi BPSK;chưa xuất/nạp fixture.
`rebuild_ila_timing.tcl` để user tự chạy trong GUI:chỉ đổi strategy Performance_ExplorePostRoutePhysOpt và rebuild impl jobs1.
`export_board.tcl` chỉ kiểm/xuất run đã xong;đọc timing số và chặn export nếu chưa đạt,không launch build.

## Đã đo vật lý sau build mới
Theo yêu cầu user:không lặp kiểm timing,dùng `export_user_approved.tcl` xuất bit/LTX/XSA cùng run;timing PASS do user xác nhận.
Bit4d484b08… đã nạp kit;3capture×4096=12288 mẫu đều khớp mô hình,0 sai;live probe0 đủ64bit.
Mỗi qualified phủ2048 cặpTW/SEL,gồm4095 record qualified và1trigger đầu;dense4096 mẫu liên tiếp,không thiếu/lặp cycle.
Controller gốc báo FAIL vì đòi mọi record qualified;giữ nguyên receipt/raw,đối chiếu lại `reanalysis.json` PASS.
Checker chỉ cho phép ngoại lệ record0 khi CSV có đúng1TRIGGER tại record0;vẫn kiểm mẫu/metadata của mọi record,không loại mẫu.
Đã test cả chấp nhận trigger và từ chối thiếu flag/sai mẫu/sai metadata/mất cycle.
Baseline vận hành phục hồi PASS AR0112.WAV,MAC0,CRC8c2eec53;board quiesced,COM3 đã mở lại/nhả,SD giữ trong kit.
Chưa so WAV mới trên PC;chưa có số đo RF/điện năng hoặc so hai lõi với cùng stimulus;chi tiết tại hồ sơ board `REPORT.md`.

## So sánh DDS cùng stimulus đang chuẩn bị
`paired_harness.v`,`test_paired.py`,`prepare_paired_sim.tcl`,`prepare_paired_board.tcl`,`fix_paired_probes.tcl`,`build_paired_manually.tcl` nằm trong `research/paper_bpsk/`.
Lấy103tham số DDS qua API project PVHop;tái tạo IP thật và kiểm lại cấu hình,không dùng DDS stub.
DDS sản phẩm:pha28bit,mẫu hữu ích12bit trên bus16bit;clock mẫu200MHz,GUI DDS_Clock_Rate100 là tham số cấu hình được giữ nguyên.
So thành phần DDS vớiSEL0,TW28=TW10<<18;BPSK serializer/RRC/CIC/multiplier ngoài phép so này.
Fixture có cửa sổ TW73 cố định đểFFT và cửa sổ quét1024TW;metadata cycle cho phép căn pha và pipeline.
Mô phỏng IP thật PASS244934mẫu:paper0sai,DDS phase đúng theo model trễ tương đối7tag,mẫu DDS cóRMS chuẩn hóa0.000561.
SFDR số mô phỏng tạiTW73/16384mẫu:paper76.642dBc,DDS90.217dBc;không phải số đo RF hoặc bảo đảm mọiTW.
ILA phải đặt C_MONITOR_TYPE=Native trước khi đặt width;AXI default từng làm probe1 thực32 thay64,đã có guard width.
Project chuẩn bị tại `D:/FHPair_20261126/fhpair.xpr`;user tự build jobs1,maxThreads1;chưa nạp kit,baseline AR0112 giữ nguyên.
Hồ sơ mới:`reports/dds_paired_20261126/REPORT.md` và `simulation_result.json`.

## Đã đo cặp DDS vật lý
Bit44a69712… đã nạp:4cửa sổ×4096=16384cặp,32768mẫu;paper0sai,DDS phase0sai ở lag7tag,biên độ/sine đạt tolerance.
Hai cửa sổ sweep đều phủ1024TW;hai dense TW73 choSFDR số76.6419/90.2174dBc,paper/DDS;không phảiRF.
Đếm primitive theo hierarchy trong cùng routed run:paper11LUT/10FF/1RAMB18/0DSP;DDS66LUT/202FF/1RAMB18/0DSP.
Độ rộng hai lõi khác nhau;không suy lợi ích kiến trúc thuần túy hoặc thắng toàn diện từSFDR một tone.
Không kiểm lại timing/DRC theo yêu cầu user trước;đã xuất/nạp bit-LTX-XSA cùng run,không gán slack cũ cho bit này.
Baseline phục hồi PASS AR0113.WAV,MAC0,CRC8c2eec53,quiesced=true,COM3 mở lại/nhả;WAV PC còn chờ.
Hồ sơ:`reports/dds_paired_board_20261126/REPORT.md`;`run_paired_board.py`,`capture_paired.tcl`,`paired_capture_checker.py`,`test_paired_capture.py` là công cụ đo/kiểm.
