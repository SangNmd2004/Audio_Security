"""Analyze both cohorts from raw UART, retaining the intervening mount failure."""
import csv,hashlib,json,re,sys,wave,zlib
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
ROOT=Path('D:/XilinxProjects/project_3')
A=ROOT/'reports/integration_measurement_20261119'; OUT=ROOT/'reports/integration_measurement_20261119_resume'
sys.path.insert(0,str(ROOT/'scripts'))
from run_streaming_board import parse_stream_output
from run_streaming_hardened import validate
from audio_reference import model_pcm
assert json.loads((OUT/'summary.json').read_text())['status'] in ('COMPLETE_PC_WAV_COMPARISON_PENDING','COMPLETE_PCM_VERIFIED')
source=ROOT/'Measure/input.wav'; source_hash=hashlib.sha256(source.read_bytes()).hexdigest()
assert source_hash=='88638e63464f47b57ab3af6f54f105302e122eac484892872ea6f32fb81f1c99'
with wave.open(str(source),'rb') as w:
    n,rate=w.getnframes(),w.getframerate(); raw=w.readframes(n)
expected={'samples':n,'sample_rate':rate,'input_crc32':f'{zlib.crc32(raw):08x}',
          'output_crc32':f'{zlib.crc32(model_pcm(np.frombuffer(raw,dtype="<i2")).tobytes()):08x}'}
rows=[]; replays=[]
for cohort,path in [('A_before_mount_failure',A),('B_after_card_reinsertion',OUT)]:
    for row in csv.DictReader((path/'runs.csv').open(encoding='utf-8')):
        row={'cohort':cohort,**row}; rows.append(row)
        receipt=Path(row['receipt']); saved=json.loads(receipt.read_text()); uart=receipt.parent/'uart.txt'
        text=uart.read_text(encoding='ascii',errors='replace')
        assert hashlib.sha256(uart.read_bytes()).hexdigest()==row['uart_sha256']
        r=parse_stream_output(text,False); validate(r,expected,int(row['rekeys']))
        assert saved['input_sha256']==source_hash and saved['board_quiesced']
        assert 'STREAM_V1 FAIL' not in text and 'V3_PROGRAM_PASS' in (receipt.parent/'program.txt').read_text()
        states=re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)',text)
        epoch=int(row['rekeys'])+1
        assert tuple(map(int,states[-1]))==(1,epoch,epoch,epoch)
        counters=re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+)',text,re.I)
        assert counters and all(int(s,16)&7==1 for s in counters[-1])
        replays.append({'receipt':str(receipt),'status':'RAW_MODEL_REPLAY_PASS','cohort':cohort})
assert len(rows)==61
negative=Path(json.loads((A/'summary.json').read_text())['negative_control_receipt'])
text=(negative.parent/'uart.txt').read_text(encoding='ascii',errors='replace')
neg=parse_stream_output(text,True)
assert re.search(r'STREAM_V1 FAIL[^\r\n]*quiesced=1 files_closed=1',text) and 'STREAM_V1 COMPLETE' not in text
replays.append({'receipt':str(negative),'status':'NEGATIVE_RAW_REPLAY_PASS','auth_err':neg['auth_err']})
failed=Path(json.loads((A/'summary.json').read_text())['failed_receipt'])
text=(failed.parent/'uart.txt').read_text(encoding='ascii',errors='replace')
assert 'FatFS mount failed: 3' in text and re.search(r'STREAM_V1 FAIL phase=1 auth_err=0 quiesced=1 files_closed=1',text)
assert 'STREAM_V1 COMPLETE' not in text
replays.append({'receipt':str(failed),'status':'MOUNT_FAILURE_REPLAY','auth_err':0})
(OUT/'independent_replay_all.json').write_text(json.dumps(replays,indent=2),encoding='utf-8')
with (OUT/'all_runs.csv').open('w',newline='',encoding='utf-8') as f:
    writer=csv.DictWriter(f,fieldnames=list(rows[0])); writer.writeheader(); writer.writerows(rows)
source_hashes=json.loads((A/'measurement_source_hashes.json').read_text(encoding='utf-8-sig'))
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in source_hashes.items())
metrics=['elapsed_us','max_gap_us','keygen_us','encaps_us','decaps_us','kem_us','init_kdf_us']
stats=lambda x:{'n':len(x),'min':float(np.min(x)),'median':float(np.median(x)),'p95':float(np.percentile(x,95)),'max':float(np.max(x)),'mean':float(np.mean(x))}
analysis={'planned_main_runs':60,'successful_main_runs':60,'failed_main_attempts':1,'restoration_runs':1,
          'negative_control_pass':True,'negative_control_auth_err':neg['auth_err'],'cohorts':{},'pooled':{},
          'same_source_hashes':True,'raw_replays_passed':len(replays),'parent_checkpoint':'archive/validated_runs/integration_measurement_20261119_board.zip'}
for label in ['A_before_mount_failure','B_after_card_reinsertion','pooled']:
    group=[r for r in rows if r['mode']!='restoration' and (label=='pooled' or r['cohort']==label)]
    values={mode:{metric:stats([int(r[metric]) for r in group if r['mode']==mode]) for metric in metrics} for mode in ['baseline','rekey']}
    if label=='pooled': analysis['pooled']=values
    else: analysis['cohorts'][label]=values
b=np.array([int(r['elapsed_us']) for r in rows if r['mode']=='baseline'])
k=np.array([int(r['elapsed_us']) for r in rows if r['mode']=='rekey'])
assert len(b)==len(k)==30
analysis['paired_delta_us']=stats(k-b); analysis['paired_relative_percent']=stats((k-b)/b*100)
events=[int(e) for r in rows if r['mode']=='rekey' for e in r['slot_errors'].split(';')]
analysis.update(rekey_events=len(events),slot_error_min=min(events),slot_error_max=max(events),
    successful_main_frames=sum(int(r['auth_ok']) for r in rows if r['mode']!='restoration'),
    ordinary_mac_errors=sum(int(r['auth_err']) for r in rows),restoration_receipt=rows[-1]['receipt'],restoration_wav=rows[-1]['published_file'])
pc=OUT/'pc_wav_comparison.json'
analysis['pc_wav_comparison']=json.loads(pc.read_text())['status'] if pc.exists() else 'PENDING_PHYSICAL_SD_ACCESS'
(OUT/'analysis_all.json').write_text(json.dumps(analysis,indent=2),encoding='utf-8')
fig,axes=plt.subplots(3,1,figsize=(10,10),constrained_layout=True)
x=np.arange(1,31)
axes[0].plot(x,b/1e6,'o-',label='Baseline'); axes[0].plot(x,k/1e6,'s-',label='3 rekeys')
axes[0].set(ylabel='Worker duration (s)',title='ZC702 loopback: 30 pairs in two cohorts; one mount failure retained'); axes[0].legend()
axes[1].bar(x,(k-b)/1000); axes[1].axhline(0,color='black',linewidth=.7)
axes[1].set(ylabel='Rekey - baseline (ms)',title='Paired differences; ordered trials, not isolated rekey cost')
for mode,label in [('baseline','Baseline'),('rekey','3 rekeys')]:
    axes[2].plot(x,[int(r['max_gap_us'])/1000 for r in rows if r['mode']==mode],'o-',label=label)
axes[2].set(xlabel='Pair (A: 1-15; B: 16-30 after card reinsertion)',ylabel='Run maximum (ms)',title='Worker-observed RX progress intervals; not audio dropouts'); axes[2].legend()
for ax in axes:
    ax.grid(alpha=.25); ax.axvline(15.5,color='gray',linestyle='--')
fig.savefig(OUT/'measurements_all.png',dpi=180); fig.savefig(OUT/'measurements_all.pdf'); plt.close(fig)
print(json.dumps(analysis,indent=2))
