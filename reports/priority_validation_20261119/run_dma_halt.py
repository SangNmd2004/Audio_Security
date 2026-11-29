import json,re,subprocess,sys,time
from pathlib import Path
import serial
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119';dest=out/'dma_halt'
sys.path.insert(0,str(root/'scripts'))
from run_rekey_v3_board import Console,verify_artifacts
from run_streaming_board import loader,XSCT,PROMPT
from run_streaming_hardened import failure_details
dest.mkdir(exist_ok=False)
bundle_path=Path(json.loads((root/'build/security/hardened_latest.json').read_text())['manifest']);bundle=verify_artifacts(bundle_path)
result={'status':'FAIL','scope':'actual RX DMA RS cleared while active; bounded firmware timeout and abort, no deliberate media removal'}
program=None;injector=None
try:
    with serial.Serial('COM3',115200,timeout=.1) as port,(dest/'uart.txt').open('wb') as log,(dest/'program.txt').open('w') as tool,(dest/'injector.txt').open('w') as injlog:
        con=Console(port,log);program=subprocess.Popen([XSCT,str(loader(dest,bundle))],stdout=tool,stderr=subprocess.STDOUT,cwd=root)
        con.wait(PROMPT,0,90);assert program.wait(timeout=20)==0
        mark=con.command('6\r\n');con.wait('SESSION_READY',mark,30);con.wait(PROMPT,mark,15)
        injector=subprocess.Popen([XSCT,str(out/'inject_dma_halt.tcl')],stdout=injlog,stderr=subprocess.STDOUT,cwd=root)
        deadline=time.monotonic()+20
        while not (dest/'injector_ready').exists():
            if injector.poll() is not None or time.monotonic()>deadline:raise RuntimeError('Injector not ready')
            time.sleep(.05)
        mark=con.command('T\r\n');con.wait('Streaming pipeline ACTIVE',mark,15)
        (dest/'inject_go').write_text('go',encoding='ascii')
        print('RX DMA halt requested while stream active; waiting bounded abort',flush=True)
        assert injector.wait(timeout=15)==0
        con.wait(r'STREAM_V1 (FAIL|COMPLETE)',mark,75);con.wait(PROMPT,mark,15)
        diagnostic=con.command('D\r\n');con.wait(PROMPT,diagnostic,15)
        text=con.text;details=failure_details(text);result.update(details)
        assert 'STREAM_V1 COMPLETE' not in text and details['fail_phase']==4 and details['board_quiesced'] and details['files_closed']
        assert 'PV_DMA_HARDWARE_HALT_CONFIRMED' in (dest/'injector.txt').read_text()
        result.update(status='BOARD_DMA_HALT_ABORT_PASS',auth_err=details['auth_err'])
except Exception as exc:result['error']=repr(exc);raise
finally:
    (dest/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
    for p in [program,injector]:
        if p and p.poll() is None:p.terminate()
print(json.dumps(result),flush=True)
