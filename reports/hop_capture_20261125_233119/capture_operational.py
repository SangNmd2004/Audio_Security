"""Capture the operational KEM session, then restore baseline; no secret key export."""
import json,os,queue,re,subprocess,sys,threading,time
from pathlib import Path
import serial
ROOT=Path('D:/XilinxProjects/project_3');BASE=Path(__file__).parent
HERE=BASE/'operational';HERE.mkdir(exist_ok=False)
sys.path[:0]=[str(ROOT/'scripts'),str(BASE)]
from run_rekey_v3_board import Console,verify_artifacts
from run_streaming_board import loader,XSCT,PROMPT
from run_hop_capture import stop_process
from metadata_checker import verify as metadata
from transport_checker import verify as transport

bundle=verify_artifacts(ROOT/'reports/new_image_board_20261125_231625/manifest.json')
result={'status':'FAIL','public_fixture':False,'secret_keys_exported':False,
        'scope':'Operational KEM/rekey+observed metadata/CDC/FTW; 10.24s window extends past DMA'}
program=None;capture=None;quiet=True;started=False
try:
    with serial.Serial('COM3',115200,timeout=.1) as port,(HERE/'uart.txt').open('wb') as log,(HERE/'program.txt').open('w') as tool:
        con=Console(port,log);script=loader(HERE,bundle);text=script.read_text()
        lo=10000000*(1<<28)//200000000;hi=30000000*(1<<28)//200000000
        setup='targets -set -nocase -filter {name =~ "APU*"}\nconfigparams force-mem-access 1\n'
        for address,value in [(0x43c00000,0),(0x43c00008,lo),(0x43c0000c,hi),
                              (0x43c00010,hi-lo),(0x43c00014,(hi-lo)//63),
                              (0x43c00018,63),(0x43c0001c,2000000),(0x43c00000,1)]:
            setup+=f'mwr 0x{address:08x} 0x{value:08x}\n'
        setup+='configparams force-mem-access 0\ntargets -set -nocase -filter {name =~ "ARM*#0"}\n'
        assert text.count('puts "V3_PROGRAM_PASS"')==1
        script.write_text(text.replace('puts "V3_PROGRAM_PASS"',setup+'puts "V3_PROGRAM_PASS"'))
        program=subprocess.Popen([XSCT,str(script)],stdout=tool,stderr=subprocess.STDOUT,cwd=ROOT)
        con.wait(PROMPT,0,90);assert program.wait(timeout=20)==0
        print('OPERATIONAL_FIRMWARE_READY',flush=True)
        env=os.environ.copy();env.update(HOP_AUTO_RUN='1',HOP_AUTO_LTX=str(BASE/'actual_run.ltx'),
            HOP_AUTO_OUTPUT=str(HERE),HOP_AUTO_DDS='0',HOP_AUTO_HW_URL='localhost:3121',
            HOP_AUTO_TARGET='',HOP_AUTO_DEVICE='')
        capture=subprocess.Popen(['D:/Xilinx/Vivado/2020.2/bin/vivado.bat','-mode','batch','-notrace',
            '-nolog','-nojournal','-source',str(ROOT/'scripts/capture_hop_auto.tcl')],cwd=ROOT,
            stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,encoding='utf-8',errors='replace',env=env)
        q=queue.Queue()
        def reader():
            for line in capture.stdout:q.put(line)
            q.put(None)
        threading.Thread(target=reader,daemon=True).start()
        complete=False;deadline=time.monotonic()+180
        with (HERE/'capture_console.txt').open('w',encoding='utf-8') as out:
            while True:
                con.pump()
                if time.monotonic()>deadline:raise TimeoutError('Bounded operational capture deadline')
                try:line=q.get(timeout=.02)
                except queue.Empty:continue
                if line is None:break
                out.write(line);out.flush();msg=line.strip()
                if msg=='HOP_AUTO_ARMED':
                    assert not started
                    mark=con.command('6\r\n');con.wait('SESSION_READY',mark,30);con.wait(PROMPT,mark,15)
                    con.command('K\r\n');started=True;quiet=False
                    print('OPERATIONAL_ILA_ARMED_KEM_REKEY_STARTED',flush=True)
                if msg=='HOP_AUTO_COMPLETE':complete=True
                if msg.startswith('HOP_AUTO_ERROR='):raise RuntimeError(msg)
        assert capture.wait(timeout=15)==0 and complete and started
        con.wait('STREAM_V1 COMPLETE',0,20);con.wait(PROMPT,0,15);quiet=True
        mark=con.command('D\r\n');con.wait(PROMPT,mark,15)
        text=con.text
        assert 'STREAM_V1 FAIL' not in text
        assert len(re.findall(r'SESSION_READY SINGLE_NODE KEM_CALLS=1\b',text))==1
        assert re.search(r'STREAM_V1 COMPLETE samples=1248533 rate=48000 blocks=305 rekeys=3 input_crc32=91b24bc7 output_crc32=8c2eec53 auth_ok=39040 auth_err=0 last_seq=39039',text)
        events=[tuple(map(int,e)) for e in re.findall(r'STREAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)',text)]
        assert len(events)==3 and [e[0] for e in events]==[2,3,4]
        assert all(e[1]==e[2] and e[3]==e[4]==3 for e in events)
        assert re.search(r'KEM_CALLS=1 SW_EPOCH=4 TX_EPOCH=4 RX_EPOCH=4',text[mark:])
        result.update(metadata=metadata(HERE/'src.csv',[e[1] for e in events]),
                      transport=transport(HERE/'src.csv',HERE/'dst.csv'),rekeys=events,KEM_calls=1,
                      status='BOARD_OPERATIONAL_KEM_REKEY_HOP_CAPTURE_PASS')
except Exception as exc:
    result['error']=repr(exc);print('OPERATIONAL_CAPTURE_FAILED '+repr(exc),flush=True)
finally:
    if not quiet and (HERE/'uart.txt').exists():
        text=(HERE/'uart.txt').read_bytes().decode(errors='replace');quiet='STREAM_V1 COMPLETE' in text
    if capture and capture.poll() is None:stop_process(capture)
    if program and program.poll() is None:stop_process(program)
    result['stream_quiet_before_restore']=quiet
    if quiet:
        p=subprocess.run(['python','scripts/run_streaming_hardened.py','--bundle',
            'reports/new_image_board_20261125_231625/manifest.json','--rekeys','0'],cwd=ROOT,
            capture_output=True,text=True,errors='replace',timeout=180)
        (HERE/'restore_console.txt').write_text(p.stdout+p.stderr,encoding='utf-8')
        m=re.search(r'Receipt: (.+result\.json)',p.stdout)
        result['restore_return_code']=p.returncode
        if m:
            receipt=Path(m[1].strip());r=json.loads(receipt.read_text())
            result['restore_receipt']=str(receipt)
            result['baseline_restored']=r['status']=='BOARD_STREAMING_PASS' and r['board_quiesced']
        else:result['baseline_restored']=False
    else:result['baseline_restored']=False
    (HERE/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
print(json.dumps(result,indent=2),flush=True)
