import hashlib,json,os
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'; card=Path('E:/')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
a=json.loads((out/'SD_ACTIVE.json').read_text()); assert sha(card/'input.wav')==a['active_sha256']
fixtures=[]
for n in [4031,4032,4033,4068,4095,4096,4097,8192]: fixtures.append((out/f'fixtures/edge_{n}.wav',f'PV{n}.WAV',n))
fixtures.append((root/'build/security/streaming_next_fixtures_20261118/large_2497066.wav','PV2497.WAV',2497066))
records=[]
for source,name,n in fixtures:
    dest=card/name; assert not dest.exists(),name+' already exists'
    with dest.open('xb') as f: f.write(source.read_bytes());f.flush();os.fsync(f.fileno())
    assert sha(source)==sha(dest)
    records.append({'local':str(source),'card_name':name,'samples':n,'sha256':sha(dest)})
backup=out/'original_input.wav'; assert sha(backup)==a['original_sha256']
tmp=card/'PVNEW.TMP'; assert not tmp.exists()
with tmp.open('xb') as f:f.write(backup.read_bytes());f.flush();os.fsync(f.fileno())
os.replace(tmp,card/'input.wav');assert sha(card/'input.wav')==a['original_sha256']
(out/'staged_fixtures.json').write_text(json.dumps(records,indent=2),encoding='utf-8')
a.update(status='ORIGINAL_RESTORED_FIXTURES_STAGED',active_fixture=str(backup),active_sha256=a['original_sha256'],restoration_required=False)
(out/'SD_ACTIVE.json').write_text(json.dumps(a,indent=2),encoding='utf-8')
(out/'card_before_batch.json').write_text(json.dumps([p.name for p in card.iterdir()],indent=2),encoding='utf-8')
print('NINE_FIXTURES_STAGED_ORIGINAL_INPUT_RESTORED')
