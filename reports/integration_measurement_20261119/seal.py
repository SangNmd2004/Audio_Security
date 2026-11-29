"""Seal a fresh local checkpoint without modifying previous checkpoints."""
import csv,hashlib,json,zipfile
from pathlib import Path
ROOT=Path('D:/XilinxProjects/project_3')
OUT=ROOT/'reports/integration_measurement_20261119'
archive=ROOT/'archive/validated_runs/integration_measurement_20261119_board.zip'
if archive.exists(): raise RuntimeError('Checkpoint already exists; never overwrite sealed evidence')
assert (OUT/'REPORT.md').exists() and (OUT/'port_release.json').exists()
assert json.loads((OUT/'port_release.json').read_text())['com3_released']
rows=list(csv.DictReader((OUT/'runs.csv').open(encoding='utf-8')))
paths=set(p for p in OUT.rglob('*') if p.is_file())
paths.update(ROOT/p for p in json.loads((OUT/'measurement_source_hashes.json').read_text(encoding='utf-8-sig')))
for row in rows:
    paths.update(p for p in Path(row['receipt']).parent.iterdir() if p.is_file())
negative=json.loads((OUT/'summary.json').read_text())['negative_control_receipt']
paths.update(p for p in Path(negative).parent.iterdir() if p.is_file())
failed=json.loads((OUT/'summary.json').read_text())['failed_receipt']
paths.update(p for p in Path(failed).parent.iterdir() if p.is_file())
manifest={p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(paths)}
(OUT/'sealed_file_hashes.json').write_text(json.dumps(manifest,indent=2),encoding='utf-8')
paths.add(OUT/'sealed_file_hashes.json')
with zipfile.ZipFile(archive,'x',compression=zipfile.ZIP_DEFLATED) as z:
    for path in sorted(paths): z.write(path,str(path.relative_to(ROOT)))
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
    for name,expected in manifest.items(): assert hashlib.sha256(z.read(name)).hexdigest()==expected
sha=hashlib.sha256(archive.read_bytes()).hexdigest()
archive.with_suffix('.zip.sha256').write_text(sha+'  '+archive.name+'\n',encoding='ascii')
print(json.dumps({'archive':str(archive),'sha256':sha,'files':len(paths),'bytes':archive.stat().st_size},indent=2))
