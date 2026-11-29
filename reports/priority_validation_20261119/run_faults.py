import datetime,json,re,subprocess,sys
from pathlib import Path
import serial
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119'
sys.path.insert(0,str(root/'scripts'))
from run_rekey_v3_board import Console,verify_artifacts
from run_streaming_board import loader,XSCT,PROMPT
from run_streaming_hardened import failure_details
records=[]
for kind in range(6):
    bundle_path=out/f'fault_bundle_{kind}/manifest.json'
    if kind==0:
        p=subprocess.run([sys.executable,str(root/'scripts/run_streaming_hardened.py'),'--bundle',str(bundle_path),'--input',str(out/'original_input.wav')],cwd=root,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        (out/'fault_control_console.txt').write_text(p.stdout,encoding='utf-8');print(p.stdout,flush=True)
        m=re.search(r'Receipt: (.+)',p.stdout);assert p.returncode==0 and m
        records.append({'kind':0,'status':'NOOP_CONTROL_PASS','receipt':m[1].strip(),'returncode':0,'input':str(out/'original_input.wav')})
    else:
        dest=out/f'fault_run_{kind}';dest.mkdir(exist_ok=False);bundle=verify_artifacts(bundle_path);script=loader(dest,bundle)
        result={'kind':kind,'status':'FAIL','scope':'on-board controlled driver-return injection, not physical media/DMA hardware fault','bundle':str(bundle_path)}
        process=None
        try:
            with serial.Serial('COM3',115200,timeout=.1) as port,(dest/'uart.txt').open('wb') as log,(dest/'program.txt').open('w') as tool:
                con=Console(port,log);process=subprocess.Popen([XSCT,str(script)],stdout=tool,stderr=subprocess.STDOUT,cwd=root)
                con.wait(PROMPT,0,90);assert process.wait(timeout=20)==0
                mark=con.command('6\r\n');con.wait('SESSION_READY',mark,30);con.wait(PROMPT,mark,15)
                print('BEGIN DRIVER FAULT',kind,flush=True);mark=con.command('T\r\n')
                con.wait(r'STREAM_V1 (FAIL|COMPLETE)',mark,90);con.wait(PROMPT,mark,15)
                diagnostic=con.command('D\r\n');con.wait(PROMPT,diagnostic,15)
                text=con.text;details=failure_details(text);result.update(details)
                assert text.count('[PV_FAULT]')==1 and f'KIND={kind} ' in text
                assert 'STREAM_V1 COMPLETE' not in text and details['fail_phase']==4 and details['auth_err']==0
                assert details['board_quiesced'] and details['files_closed']==(kind!=4)
                result.update(status='CONTROLLED_DRIVER_FAULT_PASS',injection=re.search(r'\[PV_FAULT\][^\r\n]*',text)[0])
        except Exception as exc:
            result['error']=repr(exc);raise
        finally:
            (dest/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
            if process and process.poll() is None:process.terminate()
        records.append({'kind':kind,'status':result['status'],'receipt':str(dest/'result.json')})
        print('VERIFIED DRIVER FAULT',kind,result['injection'],flush=True)
    (out/'fault_runs.json').write_text(json.dumps(records,indent=2),encoding='utf-8')
print('DRIVER_FAULT_BATCH_PASS',flush=True)
