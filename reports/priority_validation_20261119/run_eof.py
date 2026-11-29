import json,re,subprocess,sys
from pathlib import Path
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119';rows=[]
variants=json.loads((out/'eof_builds.json').read_text())['variants']
for variant in variants:
    n=variant['samples'];print('BEGIN EOF',n,flush=True)
    p=subprocess.run([sys.executable,str(root/'scripts/run_streaming_hardened.py'),'--bundle',variant['manifest'],'--input',variant['input'],'--rekeys','0'],cwd=root,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    (out/f'eof_{n}_console.txt').write_text(p.stdout,encoding='utf-8');print(p.stdout,flush=True)
    m=re.search(r'Receipt: (.+)',p.stdout);row={'samples':n,'input':variant['input'],'returncode':p.returncode,'receipt':m[1].strip() if m else None};rows.append(row)
    (out/'eof_runs.json').write_text(json.dumps(rows,indent=2),encoding='utf-8')
    if p.returncode:raise RuntimeError('EOF test failed; stop at '+str(n))
    r=json.loads(Path(row['receipt']).read_text());assert r['samples']==n and r['board_quiesced'] and r['status']=='BOARD_STREAMING_PASS'
    print('VERIFIED EOF',n,r['published_file'],flush=True)
print('EOF_BATCH_PASS',flush=True)
