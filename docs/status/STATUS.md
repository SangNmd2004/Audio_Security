# Trạng thái và checkpoint
29/11 kiểm chứng cuối: routedDCP khớp payload bit046b2e…;setup+0,150ns/hold+0,011ns,DRC0Error/0Critical,CDC0Critical. RO/DACIO exclusions và debug warnings giữ rõ trong reports/final_validation_20261129/.
CCM4vector cố định TX/RX PASS;20frame sửa từng nhóm trường không RELEASE;4unitV3 mới PASS. Host receipt/source hash ởhost_final;LOC ghi riêng.
Demo mới B/R/B PASS:AR0122/123/124,117120frame,MAC0,3rekey target/quan sát74/74,90/90,106/106. Baseline cuốiAR0124 quiesced,COM3 nhả;SD ởkit. WAV mới chỉCRC/model,chưa soPC.
Các dòng ngày25/11 và22/10 bên dưới là lịch sử,không đại diện gate hiện hành;PC comparison16WAV ngày26/11 thay trạng thái "chưa soPC" củaAR0105–0120. Không gộp cohort/bit hoặc biến guard2/8 thành mâu thuẫn.
29/11: repo kỹ thuật: firmware/src còn 19 file C, loại app vitis_main.c cũ không dùng; xóa MD trùng/prompt và Phụ lục E. Word/slide/DATN, bản xuất và audit bảo trì ignore/giữ local. README gốc là bản tổng hợp chính; đặc tả, code, test, dữ liệu đo vẫn giữ. Build-plan và hash120file PASS.
26/11:matchedP10/W10 board PASS32768cặp/8capture,paper vàIPvendor0bit sai;SFDR76.6419/75.5330dBc ở3tone;resource11LUT10FF/11LUT43FF,BRAM0.5mỗi lõi.DatasetCSV đã chốt,chưa vẽ charts.Baseline AR0121 PASS/quiesced,COM3 nhả,SD ởkit;`reports/dds_matched_board_20261126/REPORT.md`.
25/11 23:44:bit046b2e… đã PASS capture ILA fixture công khai và phiên KEM thật;mỗi lượt1024 hop/64 kênh,epoch1–4,3rekey đúng slot;MAC0,CRC8c2eec53.
Bằng chứng:`reports/hop_capture_20261125_233119/REPORT.md`;baseline vận hành phục hồi AR0111 PASS,COM3 đã nhả.SD giữ trong kit;chưa so từng mẫu WAV mới trên PC,cửa sổ capture có phần sau DMA.
25/11 export mới:impl setup+0,059977/hold+0,014443ns,TNS/THS/TPWS0;nhưng netlist/LTX metadata probe2 chỉ2bit thay64,CHƯA NẠP KIT.
Chờ sửa thủ công/tái tạo IP và kiểm probe trong synth netlist trước impl: `reports/hop_v3_integration_20261125/MANUAL_METADATA_WIDTH_FIX.md`.Nguyên nhân BD/netlist lệch chưa chốt.
25/11/2026: bổ sung trực tiếp metadata PRF epoch/slot vào TX V3 và probe2 của ILA nguồn;
script áp dụng `scripts/integrate_hop_v3_observation.tcl`, test `tests/test_hop_v3_observed.py`.
PRF/CCM/ghép ILA/reset-abort và so frame/hop trước-sau PASS;observer cũ128 event/loopback V3 PASS.
Handoff: `reports/hop_v3_integration_20261125/README.md`;chưa apply script trong GUI Vivado.
GUI dừng tại update_files/-filesets:sửa bỏ option này;API Vivado2020.2 cập nhật2 file/chạy lặp PASS,workflow BD còn chờ user chạy tiếp.
GUI tiếp tục dừng guard endpoint/get_bd_pins null sau refresh;clock chưa kết luận mất.User chọn nối/kiểm thủ công theo `reports/hop_v3_integration_20261125/MANUAL_VIVADO.md`.
User đã refresh thủ công;chuẩn bị `scripts/check_hop_v3_current.tcl` chỉ đọc,không update/nối/build.
Vivado test project nhỏ xác nhận handle cũ hết hiệu lực;copy tên đầy đủ/checker helpers PASS,dây clock/AXI ngắt thật vẫn bị phát hiện.Hồ sơ `reports/hop_v3_integration_20261125/checker_api_result.json`;PVHop chờ user kiểm.
Chưa build/nạp bản bổ sung; slack checkpoint cũ không áp dụng cho thay đổi này.
Baseline bit/ELF đã đo được giữ nguyên;hồi quy board25/11 baseline/rekey/negative/phục hồi PASS,
bằng chứng mới: `reports/digital_readiness_20261125_211503/readiness.json`.
Cập nhật 19/11/2026: đã đo 30 cặp baseline/rekey; baseline cuối PASS, COM3 đã nhả.
**Observer SG 19/11 đã sửa:** Debug Hub input200MHz/divider100MHz;WNS+0,048ns,WHS+0,012ns,WPWS+1,100ns;TNS/THS/TPWS0,DRC0 Error/0 Critical Warning.
Đã xuất bit/LTX/checkpoint riêng;clock xử lý/lấy mẫu20/200MHz giữ nguyên,không thêm false-path;RO/IO coverage còn ghi riêng,chưa nạp board.
Bằng chứng: reports/timing_diagnosis_20261119/observer_result.json; báo cáo: reports/system_summary_20261119/REPORT.md;impl_1 cũ còn timing trước sửa.
**Backlog hiện hành:[NEXT_ACTIONS.md](NEXT_ACTIONS.md).** Các mục dưới giữ lịch sử/bằng chứng.
## Mốc đã xác nhận
- **Board SD loopback PASS:** 1,248,533 mẫu / 48 kHz / 38 rekey; CRC32 `8c2eec53`.
- Từng mẫu khớp mô hình codec/FIR độc lập; `baseline_equal=true` với bản không rekey.
- Phiếu lưu: `docs/results/sd_loopback_20261015_094207_052314.json`.
- ZIP: `archive/validated_runs/sd_loopback_20261015_094207_052314.zip`.
- SHA-256 kiểm lại khớp: `48faabde9e32bf96d95ec2a9c4025e36f4af428b4e9bb5f63ce79543b6df552c`.
- **Hopping board PASS (16/10):** mode1/4/7; mỗi mode 1024 hop/64 kênh, PRF/CDC/FTW/DDS PASS.
  Hồ sơ: `docs/results/HOPPING_BOARD_PASS_20261016.md`; STA build hiện tại chưa xác nhận.
- **Clock:** 20/200 MHz. Chưa xác nhận đường analog DAC/LO trên board hiện tại.

## Các phát hiện lịch sử trong baseline v2
| Mã | Trạng thái đối chiếu hiện tại |
|---|---|
| ERR-01 | Đã sửa: firmware nạp hai khóa, RTL dùng hai AES engine và tách miền PRF/CTR |
| ERR-02 | Baseline dùng PL RO-TRNG/DRBG; đánh giá entropy toàn dải vận hành còn mở |
| ERR-03 | Đã sửa: tag/header hợp lệ mới chuyển RELEASE, trước đó output valid=0 |
| ERR-04 | Đã sửa: mapper xuất 0 khi hết bit trong bộ đệm |
| ERR-05 | Đã sửa: step_ftw tính theo hai đầu dải IF / 63 khoảng |
| ERR-06 | DSB đúng về nguyên lý; số đo LO lịch sử chưa tái xác nhận, dBc cần mốc tham chiếu |

TASK-001/002/003 đóng mốc sửa ban đầu;entropy toàn điều kiện còn mở riêng.
## Các mốc hoàn thành và giới hạn còn mở
- TASK-013 V3 SD baseline/rekey PASS: 38 rekeys, epoch 39, CRC 8c2eec53.
- TASK-014 SG soak & WAV PC PASS: 262k 11 PASS, 2.09M (512 BD) 2 PASS; AR0006-18 0 mẫu lệch.
- TASK-015 cơ bản PASS;giữ mở cleanup/sync/close/tail,hồi quy file lớn và hopping V3/SG.
- KEM bóc tách Cortex-A9: T_keygen 1.64ms, T_enc 1.83ms, T_dec 2.07ms (Tổng 5.54ms).
- Negative control test: lệch 1 slot tại S_target=37 bắt 33 lỗi MAC, RX Gating abort, 0 WAV.
- Two-role HOST test: cả transmitter mô phỏng và PCReceiverNode chạy trên PC; chưa chứng minh liên kết ZC702–PC live/OTA.
- T5: LC=2501 ở N=5000; Chi2 chưa bác bỏ giả thuyết đều. T7: 35.5x bytes, 142 vs 4 khung là mô hình.
- Stall/orphan HOST harness PASS; chưa chứng minh stall85–512ms board hoặc startup cleanup trong main C; xem DIAGRAM_AUDIT_20261022.md.
- Ratchet/ephemeral KEM hiện là mô hình HOST; C giữ master HKDF, chưa có bằng chứng PFS giao thức; xem DIAGRAM_AUDIT_20261022.md.
| Mã | Việc cần làm / phạm vi bằng chứng |
|---|---|
| GAP-01 | Lịch sử V2:epoch1; V3 đặc tả epoch32/rekey theo slot. Đã đồng bộ |
| GAP-02 | Receipt SG bit ac827…: WNS +0.134ns, WHS +0.017ns; không trộn artifact, analog còn chờ |
| TOOL-01 | Runner gồm RFC 5869 + ML-KEM KAT + Domain + Two-node + T5/T7 + Stall + Ratchet (12/12 PASS) |
| SG-01 | SD probe & streaming board PASS: 305 BDs CRC 8c2eec53; stall 26.5ms N=8 |
| DOC-03 | Rà soát22/10: sửa sơ đồ KEM/ratchet và phân tầng HOST/BOARD; lỗi guard WAV PC/test PFS ghi tại docs/results/DIAGRAM_AUDIT_20261022.md |
| STREAM-01 |18/11 cleanup/tail/final guard:HOST PASS,baseline/rekey board305 block/39040 frame/MAC0/CRC8c2eec53 |
| STREAM-02 |8 writer faults HOST PASS;board happy path PASS,negative control mới chưa chạy do XSCT crash/MemoryError |
| SD-01 |Sau cắm lại kit mount/baseline/rekey PASS;chưa chốt nguyên nhân FR_NOT_READY cũ |
| SD-02 |PC E:FAT32,VolumeDirty=True,input hash đúng;backup37 mục,CHKDSK access denied;SD_CARD_INSPECTION_20261118.md |
| HANDOFF-18 |User yêu cầu dừng/lưu;đọc STREAMING_BOARD_RETEST_20261118.md trước resume;C:123MB,tool cần kiểm lại |
| EVIDENCE-01 | DMA continuity analyzer tự sinh gap; median/P99/0.129% không phải thống kê timestamp đo; xem DIAGRAM_AUDIT_20261022.md |

## Kiểm tra lịch sử22/10 (không phải số đo board mới)
- `python scripts/run_tests.py`: 11 nhóm kiểm thử + LOC PASS = 12/12.
- `python tests/run_rtl_security.py`: PASS CCM, gating, replay, timeout, rekey,
  counter exhaustion, AXI stalls, serializer, PRF và XPM CDC (10000); chỉ mô phỏng.
- LOC: 0 FAIL, 4 WARN theo script hiện tại; 5 doc sửa đều <=120 dòng.
- TASK-006/007: smoke test PASS, giữ 78 net cũ; ILA mới 20/200 MHz, depth 1024 có qualifier.
- TASK-008/009: mock PASS; launcher COM3/115200 đã thu/đối soát mode1/4/7 trên board PASS.
- TASK-010: đóng file DDS rõ ràng; 7 ca DDS, 14 ca pipeline và runner 6/6 PASS.
- TASK-011: cấu hình fanout/post-route sẵn sàng; đã sửa tên step thành `{phys_opt_design (Post-Route)}`.
- Ba ILA cũ giữ nguyên; dùng lại `system_ila_1` đo DDS/FTW. Báo cáo: `build/security/ila_review/applied.txt`.
- Agent không chạy synthesis/implementation; đã reset/nạp bit+ELF bằng XSCT theo ủy quyền 16/10.
- ZIP baseline là checkpoint SD đã xác nhận; chưa bao gồm tổ chức tài liệu mới này.
- 2026-10-16: người dùng báo đã build/nạp bit mới; chưa nhận timing summary hoặc capture.
  Disassembly ELF xác nhận inbyte/outbyte dùng DCC, khớp BSP export 0xF8800000.
- Đã thêm console UART1 riêng cho diagnostic; 6 ca host mock PASS và build ELF PASS.
  Disassembly xác nhận TX/RX qua XUartPs, không còn DCC byte I/O; chưa xác nhận board.
- Run 20261016_120050_4f64452d xác nhận UART COM3 READY trên board; chưa gửi G.
  Lỗi arm hw_ila_2 do dùng WIDTH sai loại object; đã sửa hop/common và test metadata.
- Cùng lỗi trong DDS đã sửa; Tcl mock PASS gồm qualifier, metadata thiếu/sai,
  event mơ hồ, comparator hop/DDS, auto capture, device mơ hồ và timeout.
- Run 20261016_120518_e3002fe0 vẫn dừng trước G vì LTX có nhiều logical probe 1-bit.
  Đã chọn event theo PROBE_PORT=1/PROBE_PORT_BITS=0; replay 2 ILA từ LTX hiện tại PASS
  (`tests/test_hop_ltx_metadata.py`), hash LTX 9f0b83df9a4411e79a17a29b33fff43c44f9d16071ae57dc8054f90c6755f62a.
- Đã sửa DDS capture ALWAYS chỉ đọc và alias cột probe0_1/probe1_1; Tcl mock + 24 ca DDS PASS.
- Board PASS: 121513_38d0d85e (mode1), 121626_03a1ee90 (mode4), 121729_fb721d63 (mode7).
  Mỗi mode có 1024 hop/64 kênh và một cửa sổ DDS hợp lệ; mode7 loại 3 cửa sổ cắt ngang hop.
- Checkpoint: `archive/validated_runs/hopping_20261016_121859_2963f82c.zip`.
  SHA-256: `4ebcd59d757e898aa57d55b3709b8b612d9be0abe4a4c2996640e8558ad079c7`.

## Đo tích hợp trên board — 19/11/2026
- 30 cặp baseline/rekey chia hai đợt; 90 rekey, 2.342.400 frame chính, MAC0.
- Negative control mới PASS:29 MAC errors,quiesced1,files_closed1,không COMPLETE.
- Một mount failure code3 trước DMA; tháo/cắm thẻ rồi chạy tiếp cohort riêng,chưa chốt nguyên nhân.
- Đã backup/so63 WAV trên PC:mỗi file1.248.533 mẫu,0 sai khác;gồm60 lượt chính,baseline cuối vàAR0026/27.
- Baseline phục hồi AR0088.WAV PASS;COM3 mở/đóng độc quyền thành công.
- Có lượt3.441428s,RX progress interval138.085ms;không coi là đo dropout audio.
- Báo cáo/CSV/biểu đồ:../../reports/integration_measurement_20261119_resume/REPORT.md.


## Điểm dừng theo user 19/11 — chỉ theo dõi build
- Dừng nạp board/đo tiếp;giữ build observer jobs=1 đang chạy và chỉ báo khi kết thúc.
- Ba mục file/EOF,tài nguyên và lỗi đã có báo cáo:../../reports/priority_validation_20261119/REPORT.md.
- Trạng thái build/resume:../../reports/priority_validation_20261119/BUILD_MONITOR_STATUS.json.

## Tái tạo observer sạch — 19/11/2026
- Clone cũ vẫn lỗi get_files PS7 XDC trong project synthesis tạm dù file trên đĩa tồn tại.
- Đã chuẩn bị recipe D:/PVHop,kiểm cú pháp/preflight/hash nguồn;chưa tạo project hoặc build.
- Handoff:../../reports/priority_validation_20261119/clean_recreate/README.md;user thao tác Vivado.
