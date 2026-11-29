import json
from pathlib import Path
out=Path('reports/priority_validation_20261119');partial=out/'wav_captures/AR0101.WAV'
assert partial.exists() and partial.stat().st_size==0
preserved=out/'read_failure_AR0101_partial.WAV';assert not preserved.exists();partial.rename(preserved)
(out/'sd_read_failure.json').write_text(json.dumps({'operation':'PC copy AR0101.WAV','error':'OSError22 invalid argument; subsequent WinError87 reading E root','partial_bytes':0,'preserved_partial':str(preserved),'intervention':'user unplugged/replugged reader; no format or filesystem repair','root_cause':'UNDETERMINED'},indent=2),encoding='utf-8')
