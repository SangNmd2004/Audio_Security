"""Bounded board campaign; unchanged bundle, fresh PL/session for every run."""
import csv, datetime, hashlib, json, os, re, subprocess, sys
from pathlib import Path
import numpy as np
ROOT=Path('D:/XilinxProjects/project_3')
OUT=ROOT/'reports/integration_measurement_20261119_resume'
sys.path.insert(0,str(ROOT/'scripts'))
from run_streaming_board import parse_stream_output
from run_streaming_hardened import validate
bundle=Path(json.loads((ROOT/'build/security/hardened_latest.json').read_text())['manifest'])
rows=[]
metrics=['elapsed_us','max_gap_us','keygen_us','encaps_us','decaps_us','kem_us','init_kdf_us']
def save(status, error=None):
    summary={'status':status,'planned_pairs':15,'completed_runs':len(rows),'bundle':str(bundle),
             'bundle_sha256':hashlib.sha256(bundle.read_bytes()).hexdigest(),
             'updated_at':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),
             'negative_control_receipt':str(ROOT/'build/security/rekey_v3_board_runs/hardened_20261119_090519_22c4b877/result.json'),
             'error':error,'groups':{},'cohort':'after SD removal, read-only PC backup and card reinsertion; no SD content modifications','parent_report':'reports/integration_measurement_20261119/REPORT.md'}
    for mode in ['baseline','rekey']:
        selected=[r for r in rows if r['mode']==mode]
        summary['groups'][mode]={'n':len(selected),'metrics':{}}
        for metric in metrics:
            values=[r[metric] for r in selected]
            if values:
                summary['groups'][mode]['metrics'][metric]={'min':min(values),'median':float(np.median(values)),
                    'p95':float(np.percentile(values,95)),'max':max(values),'mean':float(np.mean(values))}
    if rows:
        with (OUT/'runs.csv').open('w',newline='',encoding='utf-8') as f:
            writer=csv.DictWriter(f,fieldnames=list(rows[0])); writer.writeheader(); writer.writerows(rows)
    (OUT/'summary.json').write_text(json.dumps(summary,indent=2),encoding='utf-8')

def run(index,rekeys,mode):
    command=[sys.executable,str(ROOT/'scripts/run_streaming_hardened.py'),'--bundle',str(bundle),'--rekeys',str(rekeys)]
    print(f'BEGIN index={index} mode={mode}',flush=True)
    result=subprocess.run(command,cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,env=os.environ)
    (OUT/f'{index:03d}_{mode}.txt').write_text(result.stdout,encoding='utf-8')
    print(result.stdout.strip(),flush=True)
    if result.returncode: raise RuntimeError(f'Board runner failed at {index}: {result.returncode}')
    match=re.search(r'Receipt: (.+)',result.stdout)
    if not match: raise RuntimeError('Missing receipt path')
    receipt=Path(match[1].strip()); r=json.loads(receipt.read_text())
    text=(receipt.parent/'uart.txt').read_text(encoding='ascii',errors='replace')
    replay=parse_stream_output(text,False); validate(replay,r['expected'],rekeys)
    if r['status']!='BOARD_STREAMING_PASS' or not r['board_quiesced'] or replay['output_crc32']!=r['expected']['output_crc32']:
        raise RuntimeError('Replay/quiesce/reference validation failed')
    row={'index':index,'pair':(index+1)//2 if mode!='restoration' else 0,'mode':mode,
         'receipt':str(receipt),'uart_sha256':hashlib.sha256((receipt.parent/'uart.txt').read_bytes()).hexdigest(),
         'samples':r['samples'],'auth_ok':r['auth_ok'],'auth_err':r['auth_err'],'rekeys':r['rekeys'],
         'output_crc32':r['output_crc32'],'published_file':r['published_file'],
         'slot_errors':';'.join(str(e['observed_slot']-e['target']) for e in r['rekey_events'])}
    row.update({k:r[k] for k in metrics}); rows.append(row); save('RUNNING')
    print(f'VERIFIED index={index} mode={mode} elapsed_us={r["elapsed_us"]} file={r["published_file"]}',flush=True)
try:
    save('RUNNING')
    for pair in range(1,16):
        run(2*pair-1,0,'baseline')
        run(2*pair,3,'rekey')
    run(31,0,'restoration')
    save('COMPLETE_PC_WAV_COMPARISON_PENDING')
    print('CAMPAIGN_COMPLETE baseline=15 rekey=15 restoration=1',flush=True)
except Exception as exc:
    save('STOPPED_ERROR',repr(exc))
    raise

