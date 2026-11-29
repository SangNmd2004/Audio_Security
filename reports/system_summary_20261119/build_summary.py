import collections,csv,datetime,hashlib,json,re
from pathlib import Path
from docx import Document
from docx.shared import Cm,Pt
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
ROOT=Path('D:/XilinxProjects/project_3');OUT=ROOT/'reports/system_summary_20261119'
A=ROOT/'reports/integration_measurement_20261119';B=ROOT/'reports/integration_measurement_20261119_resume';P=ROOT/'reports/priority_validation_20261119'
load=lambda p:json.loads(p.read_text(encoding='utf-8-sig'))
a=load(B/'analysis_all.json');resources=load(P/'baseline_resources.json')
receipts={}
def receipt(path):
 p=Path(path).resolve();receipts[str(p).lower()]={'path':str(p),'result':load(p)}
for row in csv.DictReader((B/'all_runs.csv').open(encoding='utf-8')):receipt(row['receipt'])
s=load(A/'summary.json');receipt(s['negative_control_receipt']);receipt(s['failed_receipt'])
for name in ['large_runs.json','eof_runs.json','control_recovery_runs.json','fault_runs.json']:
 for row in load(P/name):receipt(row['receipt'])
receipt(P/'dma_halt/result.json')
counts=collections.Counter(v['result']['status'] for v in receipts.values())
assert len(receipts)==82 and counts['BOARD_STREAMING_PASS']==74 and counts['FAIL']==1
assert counts['NEGATIVE_CONTROL_PASS']==1 and counts['CONTROLLED_DRIVER_FAULT_PASS']==5 and counts['BOARD_DMA_HALT_ABORT_PASS']==1
waves={}
for p in [B/'pc_wav_comparison.json',P/'large_runs_pc.json',P/'eof_runs_pc.json',P/'control_recovery_runs_pc.json']:
 data=load(p)
 for f in data['files']:
  assert f['mismatches']==0
  key=f['file'].upper()
  if key in waves:assert waves[key]['sha256']==f['sha256']
  waves[key]=f
assert len(waves)==76
samples=sum(f['samples'] for f in waves.values());assert samples==88682487
successful=[v['result'] for v in receipts.values() if v['result']['status']=='BOARD_STREAMING_PASS']
rekeys=sum(r['rekeys'] for r in successful);assert rekeys==93
frames=sum(r['auth_ok'] for r in successful)
timing_image={'source':'user screenshot, 19/11/2026','project_binding':'unconfirmed by screenshot alone','path':'Path21','clock':'clk_fpga_1','period_ns':5.0,'setup_slack_ns':-.337,'data_delay_ns':4.984,'logic_delay_ns':1.905,'route_delay_ns':3.079,'route_percent':61.781,'logic_levels':6,'displayed_high_fanout':302,'endpoint_names':'hidden'}
metadata={'created_at':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),'report_scope':'measured baseline plus supplementary tests; corrected observer timing/DRC closed; board capture pending',
 'new_physical_receipts':82,'successful_new_runs':74,'controlled_negative_tests':7,'unplanned_mount_failures':1,'unique_verified_wavs':76,'sample_comparisons':samples,
 'today_verified_wavs':74,'previous_day_verified_wavs':2,'successful_rekey_events_today':rekeys,'successful_frames_in_74_runs':frames,'main_cohort_frames':a['successful_main_frames'],
 'main_rekeys':90,'timing_image':timing_image,'observer_file_setup':'Initial PVHop build completed but failed timing; corrected separate checkpoint passes setup/hold/pulse-width/DRC; no observer board validation', 'observer_diagnosis':{'project':'D:/PVHop/pvhop.xpr','wns_ns':-0.337313,'tns_ns':-1.803357,'whs_ns':0.048598,'ths_ns':0.0,'worst_10_setup_paths':'internal XSDB register readback in hop_ila_src/dst','evidence':'reports/timing_diagnosis_20261119/path_summary.txt'}}
fixed_result_path=ROOT/'reports/timing_diagnosis_20261119/observer_result.json'
if fixed_result_path.exists():metadata['observer_timing_fix']=load(fixed_result_path)
(OUT/'summary.json').write_text(json.dumps(metadata,indent=2,ensure_ascii=False),encoding='utf-8')
source_hashes={str(Path(v['path']).relative_to(ROOT)):hashlib.sha256(Path(v['path']).read_bytes()).hexdigest() for v in receipts.values()}
(OUT/'receipt_hashes.json').write_text(json.dumps(source_hashes,indent=2),encoding='utf-8')
rows=[]
for group in ['baseline','rekey']:
 for metric,stats in a['pooled'][group].items():
  for stat in ['min','median','p95','max','mean']:rows.append({'group':'main_'+group,'metric':metric+'_'+stat,'unit':'us','n':stats['n'],'value':stats[stat],'evidence':str(B/'analysis_all.json')})
for name,v in resources['resources'].items():
 for stat in ['used','available','percent']:rows.append({'group':'baseline_implementation','metric':name+'_'+stat,'unit':'percent' if stat=='percent' else 'resource','n':1,'value':v[stat],'evidence':str(P/'baseline_resources.json')})
for key in ['new_physical_receipts','successful_new_runs','controlled_negative_tests','unplanned_mount_failures','unique_verified_wavs','sample_comparisons','successful_rekey_events_today']:
 rows.append({'group':'aggregate','metric':key,'unit':'count','n':'','value':metadata[key],'evidence':'summary.json + receipt_hashes.json'})
if 'observer_timing_fix' in metadata:
 fix=metadata['observer_timing_fix']
 for name,v in fix['resources'].items():
  for stat in ['used','available','percent']:rows.append({'group':'observer_corrected_implementation','metric':name+'_'+stat,'unit':'percent' if stat=='percent' else 'resource','n':1,'value':v[stat],'evidence':str(fixed_result_path)})
 for name,value in fix['timing'].items():rows.append({'group':'observer_corrected_timing','metric':name,'unit':'ns' if name.endswith('_ns') else 'endpoint','n':1,'value':value,'evidence':str(fixed_result_path)})
with (OUT/'statistics.csv').open('w',newline='',encoding='utf-8-sig') as f:
 w=csv.DictWriter(f,fieldnames=['group','metric','unit','n','value','evidence']);w.writeheader();w.writerows(rows)
num=lambda x:format(x,',').replace(',','.')
ms=lambda x:f'{x/1000:.3f}'.replace('.',',')
lines=['# Báo cáo tổng hợp hệ thống ZC702 — 19/11/2026','',
'## 1. Kết luận và phạm vi','',
f'- Đã kiểm chứng loopback số theo file, xác thực và rekey trên board; {len(waves)} WAV, {num(samples)} phép so mẫu, 0 sai khác.',
'- Hopping V3/SG quanh rekey chưa có capture được xác minh; observer ban đầu vi phạm timing, bản sửa Debug Hub đã khép timing trên các đường ràng buộc.',
'- Các kết quả baseline đã đo giữ riêng với observer đang xử lý; chưa kết luận toàn hệ thống RF/live/PFS/entropy đạt yêu cầu.','',
'## 2. Bài toán và lý do tích hợp','',
'Bài toán: PS quản lý/chuẩn bị khóa, PL xử lý luồng và chuyển khóa theo slot khi DMA hoạt động, giữ đúng dữ liệu và xử lý lỗi có kiểm soát.',
'Tích hợp cần thiết để kiểm chứng phối hợp slot/epoch, CDC, descriptor/cache/buffer và điều kiện công bố đầu ra.',
'Đóng góp hiện có là kiến trúc phối hợp và bằng chứng triển khai; chưa xác lập thuật toán mật mã mới hoặc mức tăng tốc so với PS-only.','',
'## 3. Thống kê chiến dịch','',
'| Phạm vi | Kết quả | Cách hiểu |','|---|---:|---|',
'| Ma trận chính | 30 baseline + 30 rekey | Hai cohort 15 cặp, trước/sau tháo cắm thẻ |',
'| Frame của ma trận chính | 2.342.400; MAC lỗi 0 | Chỉ 60 lượt chính, không gồm các thử lỗi |',
'| Rekey của ma trận chính | 90; observed−target 0..1 slot | ARM/switch khi cả hai DMA hoạt động |',
f'| Receipt vật lý ngày 19/11 | 82 = 74 thành công + 7 lỗi chủ động + 1 mount lỗi | Lỗi chủ động được giữ riêng, không tính là truyền thành công |',
f'| Rekey trong 74 lượt thành công | {rekeys} | Gồm 90 ở ma trận chính và 3 ở file lớn |',
f'| WAV đã so từng mẫu | 76; {num(samples)} phép so | 74 WAV mới và 2 WAV ngày 18/11; dữ liệu có lặp lại |',
'| Bộ bổ sung | 13 WAV; 10.024.908 phép so, 0 lệch | File lớn, EOF, no-op và phục hồi |','',
'## 4. Thời gian phần cứng — ma trận chính','',
'| Đại lượng | Baseline n=30 | Rekey n=30 |','|---|---:|---:|']
for metric,label,stat in [('elapsed_us','Worker median (ms)','median'),('elapsed_us','Worker P95 (ms)','p95'),('elapsed_us','Worker max (ms)','max'),('max_gap_us','Cực đại RX progress lớn nhất trong tập đo (ms)','max'),('kem_us','KEM setup median (ms)','median'),('init_kdf_us','KDF khởi tạo median (ms)','median')]:
 lines.append(f'| {label} | {ms(a["pooled"]["baseline"][metric][stat])} | {ms(a["pooled"]["rekey"][metric][stat])} |')
lines+=['',
'- elapsed_us chỉ đo vòng worker; không gồm KEM và hoàn tất/công bố WAV, không phải độ trễ đầu-cuối.',
'- Chênh lệch rekey−baseline theo cặp: median −5,5µs; mean +17,0572ms; max +568,889ms.',
'- Chênh lệch gồm nhiễu SD/lập lịch; không suy median âm thành rekey tăng tốc hoặc chi phí bằng 0.',
'- max_gap_us là khoảng worker quan sát RX reap, không phải timestamp mẫu hoặc audio dropout; giữ nguyên outlier.','',
'## 5. File lớn, EOF và xử lý lỗi','',
'- File lớn 2.497.066 mẫu: baseline/rekey và ca chọn đường dẫn diagnostic đều PASS; các WAV khớp model.',
'- EOF board:4031,4032,4033,4068,4095,4096,4097,8192 mẫu; toàn bộ khớp từng mẫu.',
'- Pool cấu hình cố định N=8,128KiB mỗi chiều; đây là cấu hình/mã nguồn, chưa phải đo peak toàn DDR/stack/heap.',
'- MAC negative control:29 lỗi chủ động, dừng sạch và không COMPLETE.',
'- Năm lỗi driver chèn:read/write/sync/close/DMA reap; có no-op control và kiểm thử host trước.',
'- Ca close báo files_closed=0 trung thực; không được gọi là tất cả lỗi đều đóng sạch.',
'- RX DMA thật đã được dừng khi active:DMASR00010008→00011009; firmware timeout/abort,quiesced1,files_closed1.',
'- Baseline sau lỗi PASS; so thư mục PC không có WAV/TMP mới ngoài các lượt thành công dự kiến.','',
'## 6. Tài nguyên và timing baseline SG','',
'| Tài nguyên | Dùng / có | Tỷ lệ |','|---|---:|---:|']
for name,v in resources['resources'].items():lines.append(f'| {name} | {v["used"]:g} / {v["available"]:g} | {v["percent"]:.2f}% |')
lines+=['',
'- Baseline:xc7z020clg484-1,clock danh định20/200MHz,WNS+0,133571ns,WHS+0,017349ns,TNS/THS/TPWS0.',
'- Đây là toàn thiết kế baseline gồm debug, không phải tài nguyên riêng của AES hoặc KEM.',
'- Coverage:no_clock96 và internal-unconstrained192 đều truy về RO-TRNG; còn1 input/17 output thiếu delay.',
'- Không suy slack dương thành STA đầy đủ của toàn hệ thống; không thêm false-path để che cảnh báo.','',
'## 7. Ảnh timing mới và trạng thái observer','',
'- Ảnh người dùng:Path21,clk_fpga_1,5ns,setup slack−0,337ns; ảnh ẩn endpoint; truy vấn API đã xác nhận project D:/PVHop/pvhop.xpr.',
'- Data path4,984ns gồm logic1,905ns/route3,079ns (61,781%);6 levels,fanout hiển thị302,đường khác402.',
'- Trước sửa:10 setup path xấu nhất trong XSDB/readback ILA; tối ưu vật lý chỉ cải thiện WNS tới−0,199ns.',
'- Trước sửa:PVHop synth/bitstream Complete nhưng WNS−0,337313ns,TNS−1,803357ns; cấu hình Debug Hub khai báo300MHz/divider tắt.',
'- Đã sửa XDC riêng PVHop:input Debug Hub200MHz,MMCM divider100MHz;85 XSDB address register có chu kỳ10ns,clock xử lý/lấy mẫu vẫn20/200MHz.','',
'- Sau sửa:WNS+0,048ns,WHS+0,012ns,WPWS+1,100ns;TNS/THS/TPWS0;không còn endpoint vi phạm setup/hold/pulse width đã ràng buộc.',
'- DRC0 Error/0 Critical Warning;bit/LTX mới ở timing_diagnosis_20261119/debughub100_trial;chưa nạp board/chưa xuất XSA.',
'- Coverage giữ no_clock96/internal-unconstrained192 và1 input/17 output thiếu delay;không suy thành STA phủ mọi đường.',
'| Bản observer đã sửa | Dùng / có | Tỷ lệ |','|---|---:|---:|',
'| LUT | 27670 / 53200 | 52,01% |','| FF | 37319 / 106400 | 35,07% |','| BRAM tile | 29,5 / 140 | 21,07% |',
'| DSP | 31 / 220 | 14,09% |','| BUFG | 4 / 32 | 12,50% |','| MMCM | 1 / 4 | 25,00% |',
'- Chênh với baseline gồm instrumentation,divider và khác biệt tối ưu;không gán mọi chênh lệch cho riêng một module.',
'## 8. Trade-off và minh chứng đóng góp','',
'| Lựa chọn | Giá trị được kiểm chứng | Chi phí/giới hạn |','|---|---|---|',
'| PS–PL và rekey theo slot | 93 rekey trong các lượt thành công | Giao tiếp,staging,deadline,epoch |',
'| SG và multi-buffer | File lớn/biên EOF qua pool hữu hạn | Cache,ownership,descriptor,stall SD |',
'| MAC/gating và guard công bố | Thử MAC/driver/DMA và kiểm WAV/TMP | Tag,bộ đệm,độ trễ; chưa bao phủ mọi lỗi thực |',
'| Observer/ILA | Clock XSDB100MHz và timing/DRC đạt trong build riêng | LUT52,01%,BRAM21,07%,thêm1MMCM;capture board còn mở |','',
'## 9. Hạn chế và phép đo tiếp theo','',
'- Một board/thẻ/fixture chính; thứ tự baseline→rekey chưa ngẫu nhiên hóa; không suy độ tin cậy sản phẩm từ tập hữu hạn.',
'- Một mount failure và một lần PC đọc SD lỗi đã giữ bằng chứng; tháo/cắm phục hồi, nguyên nhân chưa xác định.',
'- Ưu tiên:xuất XSA/bundle khớp với bit/LTX đã sửa→baseline trên board→capture hopping quanh rekey.',
'- Còn thiếu:PS-only đối chứng,peak RAM/stack,đo công suất,pacing live,RF/OTA/hai nút và PFS giao thức.',
'- TRNG/hopping lịch sử được ghi trong MODEL_AND_CLAIMS.md; không coi là số đo tích hợp mới.','',
'## 10. Bằng chứng và mô hình','',
'- analysis_all.json/all_runs.csv của integration_measurement_20261119_resume:30 cặp và thống kê.',
'- priority_validation_20261119:large/eof/fault/DMA/PC verification và tài nguyên.',
'- statistics.csv:thống kê máy đọc;receipt_hashes.json:82 receipt và SHA256.',
'- MODEL_AND_CLAIMS.md:mô hình toán,mapping đóng góp và giới hạn lịch sử.',
'- Hai checkpoint ZIP integration_measurement_20261119_board/final giữ nguyên; chưa chốt observer mới.']
assert len(lines)<=120,len(lines)
(OUT/'REPORT.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
model=['# Mô hình toán và phạm vi minh chứng','',
'## Mô hình bám triển khai V3','',
'- T_audio=N/fs; vớiN=1.248.533,fs=48.000Hz:26,011104giây audio trong file.',
'- R_eff=N/(T_worker_us/10^6):thông lượng mẫu gốc trong vòng worker,không phải tốc độ wire/RF.',
'- Delta_i=T_rekey,i−T_baseline,i:chênh lệch theo cặp,không tách nhân quả khỏi nhiễu SD/lập lịch.',
'- e_slot=observed_slot−target_slot; tiêu chí runner0..1slot; không gọi mọi sự kiện trùng slot tuyệt đối.',
'- E=sum(PCM_board[n] != PCM_model[n]); E=0 kiểm tính đúng của codec/FIR/crypto pipeline,không đo chất lượng audio so input.',
'- n_block=ceil((N+64)/4096); frame_count=128*n_block; last_seq=frame_count−1.',
'- RAM_pool=2*8*4096*4=262.144byte=256KiB; chưa gồm BD/metadata/static/stack/heap.',
'- B_usable>=R_stream*T_stall+B_margin là ngân sách thiết kế,cần đo đúng điểm dữ liệu và worst-case service delay.',
'- k_hop,e=HKDF-SHA256(SS,salt=PQFHSS/v3/session,info=TRANSEC-role||direction8||session64||epoch32)[0:16].',
'- Role đầy đủ: PQFHSS/v3/TRANSEC; k_enc dùng role riêng PQFHSS/v3/COMSEC.',
'- PRF_input128=0x80||zero24||epoch32||slot32||zero32; hop_index=LSB6(AES128(k_hop,e,PRF_input)).',
'- FTW(f)=floor(f*2^28/f_DDS),f_DDS danh định200MHz; step=floor((FTW(stop)−FTW(start))/63).',
'- FTW_channel=FTW(start)+hop_index*step; lượng tử hóa và CDC phải kiểm bằng capture tương ứng.',
'- CCM nonce=session64||sequence32; sequence không reset theo rekey và phải dừng trước wrap.',
'- Các biểu thức này mô tả triển khai; chưa tự chứng minh toàn bộ giao thức an toàn hoặc PFS.','',
'## Mapping đóng góp–minh chứng','',
'| Phát biểu | Bằng chứng | Phạm vi được nói |','|---|---|---|',
'| Quản lý khóa phối hợp DMA | 30 cặp và file lớn,93 rekey | Functional trên một ZC702 |',
'| Đổi khóa giữ đúng dữ liệu |76 WAV/88.682.487 phép so,E=0 | Bao gồm dữ liệu lặp và2 file lịch sử |',
'| Xử lý EOF/tail đúng |8 ca EOF board/so PCM | Các biên đã chọn,chưa mọi độ dài file |',
'| Dừng khi lỗi |1 MAC +5 driver chèn +1 DMA halt | Một số fault model;driver chèn khác lỗi media tự phát |',
'| Chi phí FPGA |LUT/FF/BRAM/DSP/timing baseline | Toàn thiết kế có debug,chưa đối chứng tăng tốc PS-only |',
'| Hopping tích hợp quanh rekey |Checker/ELF và observer timing/DRC đạt | Chờ XSA/bundle và capture board |','',
'## Hồ sơ lịch sử,không phải phép đo mới của chiến dịch này','',
'- Hopping16/10:mode1/4/7,mỗi mode1024hop/64kênh,PRF/CDC/FTW/DDS PASS dưới khóa diagnostic công khai.',
'- Chu kỳ nguồn V2:200001/2001/261clock; không dùng các số này thay cho V3.',
'- Dữ liệu đó không xác nhận hopping V3/SG quanh rekey hoặc DAC/LO/RF.',
'- TRNG14/10:hai capture1.000.000mẫu; non-IID estimate0,8532825 và0,8796606bit/mẫu.',
'- Restart RO-enable1000x1000mẫu:Hr0,9058515,Hc0,8409643,HI0,8532825;min0,8409643bit/mẫu.',
'- Đây là thống kê trên dataset/điều kiện đã đo; không phải power-cycle1000lần hoặc chứng nhận toàn nhiệt độ/điện áp/conditioning.',
'- Giữ ASSESSED=0; không suy thống kê random/entropy thành chứng nhận an ninh hoặc FIPS.','',
'## Giới hạn của số đếm và so sánh','',
'- 82receipt mới gồm74success,7negative chủ động,1mountfail;2WAV ngày18/11 chỉ bổ sung kiểm mẫu.',
'- 76file khác tên không đồng nghĩa76đầu vào độc lập; audio chính được lặp qua nhiều phiên.',
'- Số phép so mẫu88.682.487 là khối lượng kiểm tra,không phải số mẫu độc lập để suy entropy/BER/FER.',
'- 63raw replays của ma trận trước và76WAV là hai tập khác mục đích; không cộng thành một tổng thử nghiệm.',
'- API D:/PVHop/pvhop.xpr xác nhận WNS−0,337313ns,TNS−1,803357ns,WHS+0,048598ns; bit tạo xong chưa đồng nghĩa timing đạt.',
'- Nguyên nhân trực tiếp nằm ở XSDB/readback ILA tại200MHz;divider debug100MHz đã cho WNS+0,048ns/WHS+0,012ns.',
'- Không giảm clock xử lý/lấy mẫu hoặc thêm multicycle/false-path;divider debug100MHz được kiểm thực trong netlist và STA.','',
'## Nguồn hiện có','',
'- docs/features/rekey-v3.md và rekey_v3_session.c:mô hình wire/KDF/slot.',
'- reports/integration_measurement_20261119_resume/:ma trận chính và waveform kiểm mẫu.',
'- reports/priority_validation_20261119/:file lớn/EOF/fault/tài nguyên.',
'- docs/results/HOPPING_BOARD_PASS_20261016.md và docs/TRNG_NIST_RESULTS.md:hồ sơ lịch sử.',
'- reports/timing_diagnosis_20261119/path_summary.txt:định vị endpoint và timing từ API Vivado.']
assert len(model)<=120
(OUT/'MODEL_AND_CLAIMS.md').write_text('\n'.join(model)+'\n',encoding='utf-8')
# Lightweight Word export: no Office process, no renderer, no FPGA tool launch.
doc=Document();section=doc.sections[0];section.page_height=Cm(29.7);section.page_width=Cm(21);section.top_margin=Cm(1.7);section.bottom_margin=Cm(1.7);section.left_margin=Cm(1.8);section.right_margin=Cm(1.8)
normal=doc.styles['Normal'];normal.font.name='Times New Roman';normal.font.size=Pt(11);normal.paragraph_format.space_after=Pt(5)
for name,size in [('Title',16),('Heading 1',14),('Heading 2',12)]:doc.styles[name].font.name='Times New Roman';doc.styles[name].font.size=Pt(size)
def add_md(block):
 i=0
 while i<len(block):
  line=block[i]
  if line.startswith('|'):
   group=[]
   while i<len(block) and block[i].startswith('|'):
    cells=[c.strip() for c in block[i].strip('|').split('|')]
    if not all(re.fullmatch(r':?-+:?',c.replace(' ','')) for c in cells):group.append(cells)
    i+=1
   table=doc.add_table(rows=1,cols=len(group[0]));table.style='Table Grid'
   for j,c in enumerate(group[0]):table.rows[0].cells[j].text=c
   repeat=OxmlElement('w:tblHeader');table.rows[0]._tr.get_or_add_trPr().append(repeat)

   for values in group[1:]:
    cells=table.add_row().cells
    for j,c in enumerate(values):cells[j].text=c
   for row in table.rows:
    row._tr.get_or_add_trPr().append(OxmlElement('w:cantSplit'))
    for cell in row.cells:
     for paragraph in cell.paragraphs:
      for run in paragraph.runs:run.font.size=Pt(9)
   doc.add_paragraph('');continue
  if line.startswith('# '):doc.add_heading(line[2:],0)
  elif line.startswith('## '):doc.add_heading(line[3:],1)
  elif line.startswith('- '):doc.add_paragraph(line[2:],style='List Bullet')
  elif line.strip():doc.add_paragraph(line)
  i+=1
add_md(lines);doc.add_page_break();add_md(model)
footer=section.footer.paragraphs[0];footer.alignment=2;footer.add_run('ZC702 — Tổng hợp bằng chứng — 19/11/2026 | ')
fld=OxmlElement('w:fldSimple');fld.set(qn('w:instr'),'PAGE');footer._p.append(fld)
doc.save(OUT/'BAO_CAO_TONG_HOP_ZC702_20261119.docx')
print(json.dumps({'report_lines':len(lines),'model_lines':len(model),'physical_receipts':len(receipts),'verified_wavs':len(waves),'sample_comparisons':samples,'rekeys_today':rekeys,'all_success_frames':frames,'docx':str(OUT/'BAO_CAO_TONG_HOP_ZC702_20261119.docx')},ensure_ascii=True))
