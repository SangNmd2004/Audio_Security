import hashlib,json
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/integration_measurement_20261119_resume'
archive=root/'archive/validated_runs/integration_measurement_20261119_board.zip'
sha=hashlib.sha256(archive.read_bytes()).hexdigest()
assert sha==archive.with_suffix('.zip.sha256').read_text().split()[0]
(out/'parent_checkpoint.json').write_text(json.dumps({'path':str(archive),'sha256':sha,'verified':True},indent=2),encoding='utf-8')
print('PARENT_CHECKPOINT_HASH_PASS')
