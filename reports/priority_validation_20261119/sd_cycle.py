import argparse,hashlib,json,os,shutil,sys,wave
from pathlib import Path
import numpy as np
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'
sys.path.insert(0,str(root/'scripts')); from audio_reference import model_pcm
p=argparse.ArgumentParser(); p.add_argument('--stage',type=Path); p.add_argument('--verify',type=Path); args=p.parse_args()
card=Path('E:/'); active=json.loads((out/'SD_ACTIVE.json').read_text()); sha=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
assert sha(card/'input.wav')==active['active_sha256'],'Unexpected SD input'
if args.verify:
    captures=out/'wav_captures'; captures.mkdir(exist_ok=True); results=[]
    for row in json.loads(args.verify.read_text()):
        assert row['returncode']==0
        r=json.loads(Path(row['receipt']).read_text()); fixture=Path(row.get('input',active['active_fixture']))
        assert sha(fixture)==r['input_sha256']
        with wave.open(str(fixture),'rb') as w:
            n,rate=w.getnframes(),w.getframerate(); expected=model_pcm(np.frombuffer(w.readframes(n),dtype='<i2')).tobytes()
        name=Path(r['published_file'].replace('0:/','')).name; target=captures/name
        if not target.exists(): shutil.copy2(card/name,target)
        assert sha(card/name)==sha(target)
        with wave.open(str(target),'rb') as w:
            assert (w.getnchannels(),w.getsampwidth(),w.getframerate(),w.getnframes())==(1,2,rate,n)
            pcm=w.readframes(n)
        assert len(pcm)==len(expected)
        mismatches=int(np.count_nonzero(np.frombuffer(pcm,dtype='<i2')!=np.frombuffer(expected,dtype='<i2')))
        assert mismatches==0
        results.append({'file':name,'samples':n,'mismatches':mismatches,'sha256':sha(target),'receipt':row['receipt'],'fixture':str(fixture)})
    report=out/(args.verify.stem+'_pc.json'); report.write_text(json.dumps({'status':'EXACT_PCM_PASS','files':results},indent=2),encoding='utf-8')
    print('PCM_PASS',len(results),'files',flush=True)
if args.stage:
    fixture=args.stage.resolve(); tmp=card/'PVNEW.TMP'; assert not tmp.exists()
    with tmp.open('xb') as f: f.write(fixture.read_bytes()); f.flush(); os.fsync(f.fileno())
    assert sha(tmp)==sha(fixture); os.replace(tmp,card/'input.wav'); assert sha(card/'input.wav')==sha(fixture)
    history=out/'sd_stage_history.json'; records=json.loads(history.read_text()) if history.exists() else [active]
    active.update(status='FIXTURE_STAGED',active_fixture=str(fixture),active_sha256=sha(fixture))
    records.append(dict(active)); history.write_text(json.dumps(records,indent=2),encoding='utf-8')
    (out/'SD_ACTIVE.json').write_text(json.dumps(active,indent=2),encoding='utf-8')
    print('STAGED',fixture.name,flush=True)
