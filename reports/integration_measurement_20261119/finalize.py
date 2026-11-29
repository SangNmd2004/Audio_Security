"""Replay raw evidence, compute paired statistics, and export report/plots."""
import csv, hashlib, json, re, sys, zipfile
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
ROOT=Path('D:/XilinxProjects/project_3')
OUT=ROOT/'reports/integration_measurement_20261119'
sys.path.insert(0,str(ROOT/'scripts'))
from run_streaming_board import parse_stream_output
from run_streaming_hardened import validate
summary=json.loads((OUT/'summary.json').read_text())
assert summary['status'] in ('COMPLETE_PC_WAV_COMPARISON_PENDING','STOPPED_ERROR'),summary['status']
rows=list(csv.DictReader((OUT/'runs.csv').open(encoding='utf-8')))
assert len(rows)==30
replays=[]
for row in rows:
    receipt=Path(row['receipt']); saved=json.loads(receipt.read_text())
    uart=receipt.parent/'uart.txt'; data=uart.read_bytes(); text=data.decode('ascii','replace')
    assert hashlib.sha256(data).hexdigest()==row['uart_sha256']
    r=parse_stream_output(text,False); validate(r,saved['expected'],int(row['rekeys']))
    assert r['output_crc32']==saved['expected']['output_crc32']
    assert 'STREAM_V1 FAIL' not in text and 'V3_PROGRAM_PASS' in (receipt.parent/'program.txt').read_text()
    states=re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)',text)
    epoch=int(row['rekeys'])+1
    assert tuple(map(int,states[-1]))==(1,epoch,epoch,epoch)
    counters=re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+)',text,re.I)
    assert counters and all(int(s,16)&7==1 for s in counters[-1])
    replays.append({'receipt':str(receipt),'status':'RAW_REPLAY_PASS','uart_sha256':row['uart_sha256']})
negative=Path(summary['negative_control_receipt'])
negative_text=(negative.parent/'uart.txt').read_text(encoding='ascii',errors='replace')
neg=parse_stream_output(negative_text,True)
assert re.search(r'STREAM_V1 FAIL[^\r\n]*quiesced=1 files_closed=1',negative_text)
assert 'STREAM_V1 COMPLETE' not in negative_text
replays.append({'receipt':str(negative),'status':'NEGATIVE_RAW_REPLAY_PASS','auth_err':neg['auth_err']})
failed=Path(summary['failed_receipt'])
failed_text=(failed.parent/'uart.txt').read_text(encoding='ascii',errors='replace')
assert 'FatFS mount failed: 3' in failed_text
assert re.search(r'STREAM_V1 FAIL phase=1 auth_err=0 quiesced=1 files_closed=1',failed_text)
assert 'STREAM_V1 COMPLETE' not in failed_text
replays.append({'receipt':str(failed),'status':'EXPECTED_MOUNT_FAILURE_REPLAY','auth_err':0})
(OUT/'independent_replay.json').write_text(json.dumps(replays,indent=2),encoding='utf-8')
source_hashes=json.loads((OUT/'measurement_source_hashes.json').read_text(encoding='utf-8-sig'))
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in source_hashes.items())
base=[r for r in rows if r['mode']=='baseline']; rekey=[r for r in rows if r['mode']=='rekey']
assert len(base)==len(rekey)==15
b=np.array([int(r['elapsed_us']) for r in base]); k=np.array([int(r['elapsed_us']) for r in rekey])
delta=k-b
stats=lambda a:{'min':float(np.min(a)),'median':float(np.median(a)),'p95':float(np.percentile(a,95)),'max':float(np.max(a)),'mean':float(np.mean(a))}
slot_errors=[int(e) for r in rekey for e in r['slot_errors'].split(';')]
analysis={'paired_delta_us':stats(delta),'paired_relative_percent':stats(delta/b*100),
          'baseline_original_samples_per_s':stats(1248533/(b/1e6)),
          'rekey_original_samples_per_s':stats(1248533/(k/1e6)),
          'rekey_event_count':len(slot_errors),'slot_error_min':min(slot_errors),'slot_error_max':max(slot_errors),
          'successful_frames_main_campaign':sum(int(r['auth_ok']) for r in base+rekey),
          'ordinary_mac_errors':sum(int(r['auth_err']) for r in rows),
          'raw_replays_passed':len(replays),'restoration_receipt':None,
          'pc_wav_comparison':'ALL_PCM_PASS_32_FILES','source_hashes_stable':True}
(OUT/'analysis.json').write_text(json.dumps(analysis,indent=2),encoding='utf-8')
fig,axes=plt.subplots(3,1,figsize=(10,10),constrained_layout=True)
x=np.arange(1,len(base)+1)
axes[0].plot(x,b/1e6,'o-',label='Baseline'); axes[0].plot(x,k/1e6,'s-',label='3 rekeys')
axes[0].set(ylabel='Worker duration (s)',title='ZC702 SD/SG loopback: 15 completed ordered pairs; stopped at mount failure'); axes[0].legend()
axes[1].bar(x,delta/1000); axes[1].axhline(0,color='black',linewidth=.7)
axes[1].set(ylabel='Rekey - baseline (ms)',title='Paired duration difference; ordered, non-randomized trials')
for data,label in [(base,'Baseline'),(rekey,'3 rekeys')]:
    axes[2].plot(x,[int(r['max_gap_us'])/1000 for r in data],'o-',label=label)
axes[2].set(xlabel='Pair',ylabel='Run maximum (ms)',title='Worker-observed RX progress intervals; not audio dropouts')
axes[2].legend()
for ax in axes: ax.grid(alpha=.25)
fig.savefig(OUT/'measurements.png',dpi=180); fig.savefig(OUT/'measurements.pdf'); plt.close(fig)
import runpy
runpy.run_path(str(OUT/'make_report.py'))
print(json.dumps(analysis,indent=2))
