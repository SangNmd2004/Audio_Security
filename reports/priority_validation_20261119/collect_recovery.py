import json,re
from pathlib import Path
out=Path('reports/priority_validation_20261119')
control=json.loads((out/'fault_runs.json').read_text())[0]
text=(out/'recovery_console.txt').read_text(encoding='utf-16' if (out/'recovery_console.txt').read_bytes().startswith(b'\xff\xfe') else 'utf-8-sig')
receipt=re.search(r'Receipt: (.+)',text)[1].strip();r=json.loads(Path(receipt).read_text());assert r['status']=='BOARD_STREAMING_PASS' and r['board_quiesced']
rows=[control,{'mode':'recovery','returncode':0,'input':str(out.resolve()/'original_input.wav'),'receipt':receipt}]
(out/'control_recovery_runs.json').write_text(json.dumps(rows,indent=2),encoding='utf-8')
