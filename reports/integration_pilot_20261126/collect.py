"""Fixed new-bit pilot. Stop on failure, preserve attempts, restore only if safe."""
import hashlib,json,re,subprocess,sys
from pathlib import Path
import serial
from replay import verify_text

ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
PROTOCOL=OUT/'protocol.json';p=json.loads(PROTOCOL.read_text())
protocol_hash=hashlib.sha256(PROTOCOL.read_bytes()).hexdigest()
attempts=[];last_safe=True;mount_error=False;error=None


def save(status):
    (OUT/'summary.json').write_text(json.dumps({'status':status,'protocol_sha256':protocol_hash,
        'planned_pairs':3,'attempts':attempts,'error':error},indent=2))


def run(pair,rekeys,mode):
    global last_safe,mount_error
    assert hashlib.sha256(PROTOCOL.read_bytes()).hexdigest()==protocol_hash
    assert hashlib.sha256(Path(p['input']).read_bytes()).hexdigest()==p['input_sha256']
    index=len(attempts)+1;row={'index':index,'pair':pair,'mode':mode,'rekeys':rekeys,'status':'STARTED'}
    attempts.append(row);save('RUNNING');last_safe=False
    log=OUT/f'{index:03d}_{mode}.txt'
    cmd=[sys.executable,str(ROOT/'scripts/run_streaming_hardened.py'),'--bundle',p['bundle'],
         '--input',p['input'],'--rekeys',str(rekeys)]
    with log.open('w') as stream:
        child=subprocess.Popen(cmd,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT)
        try:rc=child.wait(timeout=180)
        except subprocess.TimeoutExpired:
            subprocess.run(['taskkill','/PID',str(child.pid),'/T','/F'],capture_output=True)
            child.wait(timeout=15);row.update(status='TIMEOUT',log=str(log));save('STOPPED_ERROR');raise
    text=log.read_text(errors='replace');paths=re.findall(r'Receipt: (.+)',text)
    if not paths:row.update(status='NO_RECEIPT',log=str(log));raise RuntimeError('No receipt; no reset permitted')
    receipt=Path(paths[-1].strip());r=json.loads(receipt.read_text())
    last_safe=r.get('board_quiesced') is True;mount_error='fatfs_mount_error' in r
    row.update(status=r['status'],receipt=str(receipt),log=str(log))
    if rc!=0 or r['status']!='BOARD_STREAMING_PASS':
        row['failure']=r;save('STOPPED_ERROR');raise RuntimeError(f'Run failed: {receipt}')
    assert r['expected']==p['expected']
    raw=receipt.parent/'uart.txt';uart=raw.read_bytes()
    replay=verify_text(uart.decode(errors='replace'),r,rekeys)
    row.update(replay=replay,uart_sha256=hashlib.sha256(uart).hexdigest())
    for k in ['elapsed_us','max_gap_us','kem_us','keygen_us','encaps_us','decaps_us','init_kdf_us',
              'published_file','samples','auth_ok','auth_err','output_crc32','rekey_events']:
        row[k]=r[k]
    save('RUNNING')
    print(f'PILOT_VERIFIED index={index} pair={pair} mode={mode} worker_us={r["elapsed_us"]} file={r["published_file"]}',flush=True)


if (OUT/'summary.json').exists():raise RuntimeError('Pilot already started; do not overwrite/retry')
try:
    save('RUNNING')
    for pair,schedule in enumerate(p['schedule'],1):
        for rekeys in schedule:run(pair,rekeys,'rekey' if rekeys else 'baseline')
except Exception as exc:
    error=repr(exc);save('STOPPED_ERROR');print('PILOT_STOPPED '+error,flush=True)
finally:
    if last_safe and not mount_error and attempts:
        try:run(0,0,'restoration')
        except Exception as exc:error=(error or '')+' RESTORE '+repr(exc)
    else:
        (OUT/'restoration_skipped.txt').write_text('No confirmed safe state, or mount failure; no automatic reset/retry')
    port_free=False
    try:
        with serial.Serial('COM3',115200,timeout=.1):pass
        port_free=True
    except Exception as exc:
        error=(error or '')+' COM3 '+repr(exc)
    (OUT/'port_release.json').write_text(json.dumps({'COM3_reopened_and_released':port_free,'last_confirmed_quiesced':last_safe}))
    save('PILOT_COMPLETE_PC_WAV_PENDING' if error is None and len(attempts)==7 and last_safe and port_free else 'STOPPED_ERROR')
    print('PILOT_FINAL '+json.loads((OUT/'summary.json').read_text())['status'],flush=True)
