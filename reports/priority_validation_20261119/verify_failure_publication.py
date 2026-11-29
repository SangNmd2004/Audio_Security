import hashlib,json
from pathlib import Path
out=Path('reports/priority_validation_20261119');card=Path('E:/')
before=set(json.loads((out/'card_before_batch.json').read_text()));after={p.name for p in card.iterdir()};expected=set()
for name in ['eof_runs.json','control_recovery_runs.json']:
    for row in json.loads((out/name).read_text()):
        r=json.loads(Path(row['receipt']).read_text());expected.add(Path(r['published_file'].replace('0:/','')).name)
newwav={n for n in after-before if n.upper().endswith('.WAV')};newtmp={n for n in after-before if n.upper().endswith('.TMP')}
assert newwav==expected,(newwav,expected);assert not newtmp,newtmp
active=json.loads((out/'SD_ACTIVE.json').read_text());assert hashlib.sha256((card/'input.wav').read_bytes()).hexdigest()==active['original_sha256']
(out/'failure_publication_check.json').write_text(json.dumps({'status':'NO_UNEXPECTED_WAV_OR_TMP','new_wav':sorted(newwav),'expected_success_wav':sorted(expected),'new_tmp':sorted(newtmp),'original_input_restored':True,'card_directory_after':sorted(after)},indent=2),encoding='utf-8')
print('FAILURE_PUBLICATION_AND_ORIGINAL_INPUT_PASS')
