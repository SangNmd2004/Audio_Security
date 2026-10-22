"""Run upstream reference self-tests, then non-IID assessment sequentially.
No compilation. Supports native MinGW executables or Linux tool directories.
Results alone do not authorize SECURITY_PL_TRNG_ASSESSED.
"""
import argparse,hashlib,json,math,os,re,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
NUMBER=r'[-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?'
def reference_values(text):
    values={}
    for line in text.splitlines():
        if not re.search(r'Estimate:|Assessed',line,re.I):continue
        m=re.fullmatch(r'([^=]+) = ('+NUMBER+r')',line)
        if m:values[m[1].rstrip()]=float(m[2])
    return values
def compare_reference(actual,expected):
    a=reference_values(actual);e=reference_values(expected)
    if not e:raise ValueError('No reference values found')
    max_delta=0
    for key,v in e.items():
        if key not in a or not math.isfinite(a[key]):raise ValueError('Missing/nonfinite self-test value: '+key)
        delta=abs(v-a[key]);scale=max(abs(v),abs(a[key]))
        delta=min(delta,delta/scale if scale else 0)
        max_delta=max(max_delta,delta)
        if delta>=1e-10:raise ValueError(f'Self-test mismatch {key}: {a[key]} vs {v}')
    return max_delta
def main():
    p=argparse.ArgumentParser();p.add_argument('--tool-dir',type=Path,default=ROOT/'build/security/nist')
    p.add_argument('--input',type=Path,nargs='+',default=[ROOT/'raw_samples.bin',ROOT/'raw_samples_run2.bin'])
    p.add_argument('--restart',type=Path,help='Optional REAL 1000x1000 restart row dataset')
    p.add_argument('--timeout',type=int,default=3600)
    args=p.parse_args();tool=args.tool_dir.resolve()
    suffix='.exe' if os.name=='nt' else ''
    exe=tool/('ea_non_iid'+suffix)
    if not exe.exists():raise SystemExit('NIST executable not built; see docs/TRNG_NIST_NEXT_STEPS.md')
    out=ROOT/'build/security/nist_results';out.mkdir(parents=True,exist_ok=True)
    env=os.environ.copy();env['OMP_NUM_THREADS']='1'
    if os.name=='nt':env['PATH']='C:/msys64/mingw64/bin'+os.pathsep+env.get('PATH','')
    def run(program,flags,log):
        print('Running '+log+' (one process, one OpenMP thread)',flush=True)
        with (out/log).open('w',encoding='utf-8') as stream:
            subprocess.run([str(program),*flags],cwd=out,env=env,stdout=stream,
                           stderr=subprocess.STDOUT,timeout=args.timeout,check=True)
        return (out/log).read_text()
    selftests={};up=ROOT/'third_party/nist_entropy'
    for data in sorted((up/'bin').glob('*.bin')):
        ref=up/'cpp/selftest/refdata'/data.with_suffix('.res').name
        if not ref.exists():raise ValueError('Missing official reference: '+str(ref))
        text=run(exe,['-vv',os.path.relpath(data,out)],'selftest_'+data.stem+'.log')
        selftests[data.name]=compare_reference(text,ref.read_text())
    (out/'selftest.json').write_text(json.dumps({'status':'PASS','exe_sha256':hashlib.sha256(exe.read_bytes()).hexdigest(),
            'upstream_epsilon':1e-10,'max_deltas':selftests},indent=2)+'\n')
    reports=[]
    for i,path in enumerate(args.input):
        path=path.resolve();data=path.read_bytes()
        if len(data)<1000000 or set(data)-{0,1}:raise ValueError('Require at least 1 million raw binary samples')
        text=run(exe,['-i','-a','-vv',os.path.relpath(path,out),'1'],f'non_iid_{i+1}.log')
        found=re.findall(r'Assessed min entropy:\s*('+NUMBER+r')',text)
        if len(found)!=1:raise ValueError('Could not parse assessed entropy; inspect log')
        h=float(found[0])
        if not math.isfinite(h) or not 0<=h<=1:raise ValueError('Invalid entropy estimate')
        reports.append({'input':str(path),'samples':len(data),'sha256':hashlib.sha256(data).hexdigest(),
                        'non_iid_H_bits_per_sample':h,'log':f'non_iid_{i+1}.log'})
    minimum=min(r['non_iid_H_bits_per_sample'] for r in reports)
    result={'official_selftests':'PASS','captures':reports,'minimum_capture_estimate':minimum,
            'meets_candidate_0_5_threshold':minimum>=.5,'restart':'NOT_RUN',
            'authorization':'ASSESSED remains 0; source rationale, restart and environmental validation required.'}
    if args.restart:
        data=args.restart.read_bytes()
        if len(data)!=1000000 or set(data)-{0,1}:raise ValueError('Require exactly 1000x1000 restart samples')
        rex=tool/('ea_restart'+suffix)
        text=run(rex,['-n','-v','-o','restart_nist.json',os.path.relpath(args.restart.resolve(),out),
                      '1',format(minimum,'.17g')],'restart.log')
        if 'Validation Test Passed' not in text:raise ValueError('Restart pass marker missing; inspect log')
        result['restart']='NIST_SOURCE_RESTART_PASS';result['restart_sha256']=hashlib.sha256(data).hexdigest()
        result['restart_log']='restart.log';result['restart_official_json']='restart_nist.json'
        official=json.loads((out/'restart_nist.json').read_text())
        if official.get('errorLevel')!=0:raise ValueError('NIST JSON reports a restart error')
        overall=next(v for v in official['testCases'] if all(k in v for k in ['h_r','h_c','h_i']))
        result['restart_entropy']={k:overall[k] for k in ['h_r','h_c','h_i']}
        result['minimum_statistical_estimate']=min(overall[k] for k in ['h_r','h_c','h_i'])
        result['authorization']='ASSESSED stays 0: source-enable restart PASS; physical/environmental/conditioning review remains.'
    (out/'assessment.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
