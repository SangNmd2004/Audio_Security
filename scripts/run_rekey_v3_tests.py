"""Compact V3 regression and source/artifact receipt. No build or board programming."""
from pathlib import Path
from datetime import datetime,timezone
import hashlib,json,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    checks=[(name,[sys.executable,'tests/test_rekey_v3_'+name+'.py'])
            for name in ('session','hw','audio','app','build','prepare')]
    checks += [('rtl_'+u,[sys.executable,'tests/run_rekey_v3.py','--unit',u])
               for u in ('axi','tx','rx','loopback')]
    checks += [('baseline_smoke',[sys.executable,'scripts/run_tests.py'])]
    results=[]
    for name,cmd in checks:
        try:
            p=subprocess.run(cmd,cwd=ROOT,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=180)
            ok=p.returncode==0;detail=(p.stdout+p.stderr).strip().splitlines()
        except subprocess.TimeoutExpired:
            ok=False;detail=['timeout']
        results.append(dict(name=name,status='PASS' if ok else 'FAIL',detail=detail[-1:]));print(name+': '+results[-1]['status'],flush=True)
    firmware={}
    for profile in ('default','nominal'):
        out=ROOT/f'build/security/rekey_v3_firmware_{profile}';elf=out/'rekey_v3.elf';info=out/'build_info.json'
        record=json.loads(info.read_text()) if info.exists() else {}
        good=elf.exists() and record.get('sha256')==digest(elf)
        firmware[profile]=dict(status='ARM_BUILD_PASS' if good else 'MISSING_OR_CHANGED',sha256=record.get('sha256'))
        print('ARM_'+profile+': '+firmware[profile]['status'],flush=True)
    files=[]
    for folder,pattern in [('firmware/src', 'rekey_v3_*'),('firmware/include', 'rekey_v3_*'),('rtl','*v3*.v'),('tests','*rekey_v3*'),('scripts','*rekey_v3*')]:
        files.extend(p for p in (ROOT/folder).glob(pattern) if p.is_file())
    passed=all(x['status']=='PASS' for x in results) and all(x['status']=='ARM_BUILD_PASS' for x in firmware.values())
    report=dict(status='PRE_BITSTREAM_PASS' if passed else 'FAIL',utc=datetime.now(timezone.utc).isoformat(),
        board=False,bitstream_generated=False,checks=results,firmware=firmware,
        source_sha256={str(p.relative_to(ROOT)):digest(p) for p in sorted(set(files))})
    out=ROOT/'build/security/rekey_v3_regression';out.mkdir(parents=True,exist_ok=True)
    (out/'result.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
    print(report['status']);raise SystemExit(0 if passed else 1)
if __name__=='__main__':main()
