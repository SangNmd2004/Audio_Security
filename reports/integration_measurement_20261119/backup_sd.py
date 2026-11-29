import hashlib,json,os,shutil
from pathlib import Path
out=Path('reports/integration_measurement_20261119'); backup=out/'sd_root_backup'
backup.mkdir(exist_ok=False)
entries=[]
for i,e in enumerate(os.scandir('E:/')):
    record={'name':e.name,'index':i}
    try:
        if e.is_file():
            target=backup/f'{i:03d}.bin'
            shutil.copyfile(e.path,target)
            record.update(backup=str(target),size=target.stat().st_size,sha256=hashlib.sha256(target.read_bytes()).hexdigest())
            assert hashlib.sha256(Path(e.path).read_bytes()).hexdigest()==record['sha256']
        else: record['directory_not_copied']=True
    except Exception as exc: record['error']=repr(exc)
    entries.append(record)
(out/'sd_root_backup_manifest.json').write_text(json.dumps(entries,indent=2,ensure_ascii=True),encoding='utf-8')
print(json.dumps({'root_files_backed_up':sum('backup' in e for e in entries),'errors':[e for e in entries if 'error' in e]}))
