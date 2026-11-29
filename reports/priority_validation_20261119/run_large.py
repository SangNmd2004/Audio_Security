import json,re,subprocess,sys
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'
bundle=json.loads((root/'build/security/hardened_latest.json').read_text())['manifest']
fixture=root/'build/security/streaming_next_fixtures_20261118/large_2497066.wav'
rows=[]
for rekeys in [0,3]:
    mode='large_baseline' if not rekeys else 'large_rekey'
    p=subprocess.run([sys.executable,str(root/'scripts/run_streaming_hardened.py'),'--bundle',bundle,'--input',str(fixture),'--rekeys',str(rekeys)],cwd=root,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    (out/(mode+'_console.txt')).write_text(p.stdout,encoding='utf-8'); print(p.stdout,flush=True)
    m=re.search(r'Receipt: (.+)',p.stdout)
    row={'mode':mode,'returncode':p.returncode,'receipt':m[1].strip() if m else None}; rows.append(row)
    (out/'large_runs.json').write_text(json.dumps(rows,indent=2),encoding='utf-8')
    if p.returncode: raise RuntimeError('Stop on '+mode+' failure')
    r=json.loads(Path(row['receipt']).read_text()); assert r['status']=='BOARD_STREAMING_PASS' and r['samples']==2497066 and r['board_quiesced']
    print('VERIFIED '+mode+' '+r['published_file'],flush=True)
print('LARGE_PAIR_PASS',flush=True)
