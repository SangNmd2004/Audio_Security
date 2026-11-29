import hashlib,json,os,queue,re,subprocess,sys,threading,time
from pathlib import Path
import serial
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119';dest=out/'v3_hop_capture'
sys.path.insert(0,str(root/'scripts'));sys.path.insert(0,str(out))
from run_rekey_v3_board import Console,verify_artifacts
from run_streaming_board import loader,XSCT
from run_hop_capture import uart_read,stop_process
from verify_dds_ila import verify as verify_dds
from verify_v3_hop import verify
bundle_path=out/'observed_bundle/manifest.json';bundle=verify_artifacts(bundle_path);dest.mkdir(exist_ok=False)
result={'status':'FAIL','public_fixture':True,'KEM_calls':0,'scope':'V3 PRF/CDC/FTW around rekey on observed SG build; not RF or a secret-key session'}
program=None;capture=None
try:
    with serial.Serial('COM3',115200,timeout=.1) as port,(dest/'uart.txt').open('wb') as log,(dest/'program.txt').open('w') as tool:
        con=Console(port,log);program=subprocess.Popen([XSCT,str(loader(dest,bundle))],stdout=tool,stderr=subprocess.STDOUT,cwd=root)
        con.wait('PV_HOP_READY',0,90);assert program.wait(timeout=20)==0
        env=os.environ.copy();env.update(HOP_AUTO_RUN='1',HOP_AUTO_LTX=bundle['ltx'],HOP_AUTO_OUTPUT=str(dest),HOP_AUTO_DDS='3',HOP_AUTO_HW_URL='localhost:3121',HOP_AUTO_TARGET='',HOP_AUTO_DEVICE='')
        capture=subprocess.Popen(['D:/Xilinx/Vivado/2020.2/bin/vivado.bat','-mode','batch','-notrace','-nolog','-nojournal','-source',str(root/'scripts/capture_hop_auto.tcl')],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,encoding='utf-8',errors='replace',env=env,cwd=root)
        q=queue.Queue()
        def reader():
            for line in capture.stdout:q.put(line)
            q.put(None)
        thread=threading.Thread(target=reader,daemon=True);thread.start();armed=False;complete=False;end=time.monotonic()+180
        with (dest/'capture_console.txt').open('w',encoding='utf-8') as console:
            while True:
                con.pump()
                if time.monotonic()>end:raise TimeoutError('Observed capture deadline')
                try:line=q.get(timeout=.02)
                except queue.Empty:continue
                if line is None:break
                console.write(line);console.flush();msg=line.strip()
                if msg=='HOP_AUTO_ARMED':
                    assert not armed;port.write(b'G');port.flush();armed=True;print('OBSERVED ILA armed; started public V3 stream',flush=True)
                if msg=='HOP_AUTO_COMPLETE':complete=True
                if msg.startswith('HOP_AUTO_ERROR='):raise RuntimeError(msg)
        assert capture.wait(timeout=10)==0 and armed and complete
        con.wait('PV_HOP_DONE',0,10);text=con.text
        match=re.search(r'PV_HOP_SESSION PUBLIC_MASTER=a0\.\.bf SESSION=([0-9a-f]{16}) KEM_CALLS=0',text);assert match
        session=bytes.fromhex(match[1]);events=[tuple(map(int,m)) for m in re.findall(r'STREAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)',text)]
        assert len(events)==3 and [e[0] for e in events]==[2,3,4] and all(e[3]==e[4]==3 for e in events)
        targets=[e[1] for e in events];result['hopping']=verify(dest/'src.csv',dest/'dst.csv',session,targets)
        assert 'STREAM_V1 FAIL' not in text and re.search(r'PV_HOP_DONE rc=0 epoch=4 auth_ok=39040 auth_err=0',text)
        result['dds_errors']=[]
        for i in range(1,4):
            try:result['dds']=verify_dds(dest/f'dds_{i}.csv');break
            except Exception as exc:result['dds_errors'].append(repr(exc))
        assert 'dds' in result
        result.update(status='BOARD_V3_HOP_REKEY_PASS',session=match[1],rekeys=events)
except Exception as exc:result['error']=repr(exc);raise
finally:
    if capture and capture.poll() is None:stop_process(capture)
    if program and program.poll() is None:program.terminate()
    result['file_sha256']={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in dest.iterdir() if p.suffix in ('.csv','.ila') or p.name=='uart.txt'}
    (dest/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
print(json.dumps(result,indent=2))
