"""Read-only SD capture and exact PCM verification for this board campaign."""
import argparse,csv,hashlib,json,shutil,sys,wave,zlib
from pathlib import Path
import numpy as np
ROOT=Path('D:/XilinxProjects/project_3')
OUT=ROOT/'reports/integration_measurement_20261119_resume'
sys.path.insert(0,str(ROOT/'scripts'))
from audio_reference import model_pcm
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--card',type=Path,required=True)
args=p.parse_args()
summary=json.loads((OUT/'summary.json').read_text())
assert summary['status'] in ('COMPLETE_PC_WAV_COMPARISON_PENDING','STOPPED_ERROR'),'Board campaign must be stopped'
if summary['status']=='STOPPED_ERROR':
    failure=json.loads(Path(summary['failed_receipt']).read_text())
    assert failure['board_quiesced'] and failure['files_closed'],'Do not remove active SD'
source=ROOT/'Measure/input.wav'
source_hash=hashlib.sha256(source.read_bytes()).hexdigest()
assert source_hash=='88638e63464f47b57ab3af6f54f105302e122eac484892872ea6f32fb81f1c99'
assert hashlib.sha256((args.card/'input.wav').read_bytes()).hexdigest()==source_hash,'SD input changed'
with wave.open(str(source),'rb') as w:
    rate,n=w.getframerate(),w.getnframes(); expected=model_pcm(np.frombuffer(w.readframes(n),dtype='<i2')).tobytes()
rows=list(csv.DictReader((ROOT/'reports/integration_measurement_20261119/runs.csv').open(encoding='utf-8')))+list(csv.DictReader((OUT/'runs.csv').open(encoding='utf-8')))
expected_files={Path(r['published_file'].replace('0:/','')).name:r for r in rows}
for name in ['AR0026.WAV','AR0027.WAV']:
    expected_files.setdefault(name,{'mode':'prior_hardened','index':'prior'})
dest=OUT/'card_wavs'
if dest.exists(): raise RuntimeError('card_wavs already exists; preserve the existing capture')
dest.mkdir()
shutil.copy2(source,dest/'reference_input.wav')
results=[]
for name,row in expected_files.items():
    result={'file':name,'mode':row['mode'],'index':row['index'],'status':'FAIL'}
    try:
        path=args.card/name
        captured=dest/name
        shutil.copy2(path,captured)
        assert hashlib.sha256(path.read_bytes()).digest()==hashlib.sha256(captured.read_bytes()).digest(),'Copy hash mismatch'
        with wave.open(str(captured),'rb') as w:
            assert (w.getnchannels(),w.getsampwidth(),w.getframerate(),w.getnframes())==(1,2,rate,n),'WAV metadata mismatch'
            pcm=w.readframes(n)
        assert len(pcm)==len(expected),'PCM byte count mismatch'
        mismatches=int(np.count_nonzero(np.frombuffer(pcm,dtype='<i2')!=np.frombuffer(expected,dtype='<i2')))
        result.update(samples=n,mismatches=mismatches,output_crc32=f'{zlib.crc32(pcm):08x}',sha256=hashlib.sha256(captured.read_bytes()).hexdigest())
        assert mismatches==0,'PCM sample mismatch'
        result['status']='EXACT_PCM_PASS'
    except Exception as exc:
        result['error']=repr(exc)
    results.append(result)
    print(json.dumps(result),flush=True)
    (OUT/'pc_wav_comparison.json').write_text(json.dumps({'status':'RUNNING','files':results},indent=2),encoding='utf-8')
status='ALL_PCM_PASS' if all(r['status']=='EXACT_PCM_PASS' for r in results) else 'PCM_COMPARISON_FAILED'
report={'status':status,'files':results,'samples_per_file':n,'all_equal_to_same_model':status=='ALL_PCM_PASS',
        'source_sha256':source_hash,'card_access':'read-only; files copied to local evidence directory'}
(OUT/'pc_wav_comparison.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
print(status,flush=True)
sys.exit(0 if status=='ALL_PCM_PASS' else 1)

