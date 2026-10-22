"""Run the bounded Vivado BD preparation, retain a compact structural receipt."""
from pathlib import Path
import hashlib,json,subprocess
ROOT=Path(__file__).resolve().parents[1]
def main():
    base=ROOT/'build/security/zc702_trng/zc702_trng.xpr'
    out=ROOT/'build/security/rekey_v3_prepare';out.mkdir(parents=True,exist_ok=True)
    before=hashlib.sha256(base.read_bytes()).hexdigest()
    command=['D:/Xilinx/Vivado/2020.2/bin/vivado.bat','-mode','batch','-nojournal','-nolog',
             '-source',str(ROOT/'scripts/prepare_rekey_v3.tcl')]
    markers=[];errors=[];context=0
    p=subprocess.Popen(command,cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                       text=True,encoding='utf-8',errors='replace')
    with (out/'tool_output.log').open('w',encoding='utf-8') as log:
        for line in p.stdout:
            log.write(line)
            if line.startswith('RV3_PREP '):markers.append(line.strip()[9:]);print(line.strip(),flush=True)
            elif line.startswith(('ERROR:','CRITICAL WARNING:')):
                errors.append(line.strip());print(line.strip(),flush=True);context=8
            elif context:
                if line.startswith(('INFO:','#')):context=0
                else:print(line.strip(),flush=True);context-=1
    code=p.wait();after=hashlib.sha256(base.read_bytes()).hexdigest()
    fields=dict(x.split('=',1) for x in markers if '=' in x)
    ok=not code and 'BD_VALIDATED' in markers and before==after
    result=dict(status='BD_VALIDATED' if ok else 'PREPARE_FAIL',baseline_sha256_before=before,
        baseline_sha256_after=after,clock_mhz=[20,200] if fields.get('CLOCKS')=='20,200' else [],
        connections_preserved=int(fields.get('CONNECTIONS',0)),full_axi_cells=int(fields.get('FULL_AXI',0)),
        address_segments=int(fields.get('SEGMENTS',0)),project=fields.get('PROJECT',''),
        modules=[x.split('=',1)[1] for x in markers if x.startswith('MODULE=')],
        synthesis_launched=False,board_programmed=False,messages=errors)
    (out/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
    if not ok:raise SystemExit('FAIL: V3 prepare. See compact result.json; no bitstream generated.')
    print('V3_PREPARE_PASS (no synthesis/implementation)')
if __name__=='__main__':main()
