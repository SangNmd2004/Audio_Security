import hashlib,json,os,shutil,datetime
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'; card=Path('E:/')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
original=card/'input.wav'; expected='88638e63464f47b57ab3af6f54f105302e122eac484892872ea6f32fb81f1c99'
assert sha(original)==expected,'SD input differs from preserved baseline'
backup=out/'original_input.wav'; shutil.copy2(original,backup); assert sha(backup)==expected
entries=[{'name':e.name,'is_file':e.is_file()} for e in os.scandir(card)]
(out/'card_directory_before.json').write_text(json.dumps(entries,indent=2),encoding='utf-8')
fixture=root/'build/security/streaming_next_fixtures_20261118/large_2497066.wav'
assert sha(fixture)=='93a85f9f0b0082919033619f69e9b51219cedf45614b8bef0ea23017d78d8a15'
tmp=card/'PVNEW.TMP'; assert not tmp.exists()
with tmp.open('xb') as f:
    f.write(fixture.read_bytes()); f.flush(); os.fsync(f.fileno())
assert sha(tmp)==sha(fixture)
os.replace(tmp,original); assert sha(original)==sha(fixture)
receipt={'status':'LARGE_FIXTURE_STAGED','card':'E:/','original_backup':str(backup),'original_sha256':expected,
         'active_fixture':str(fixture),'active_sha256':sha(fixture),'restoration_required':True,
         'staged_at':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat()}
(out/'SD_ACTIVE.json').write_text(json.dumps(receipt,indent=2),encoding='utf-8')
print(json.dumps(receipt,indent=2))
