"""Program a verified V3 bundle and capture one fresh UART/SD run (COM3 by default)."""
from pathlib import Path
from datetime import datetime
import argparse,hashlib,json,re,subprocess,time,uuid,wave,zlib
import serial
ROOT=Path(__file__).resolve().parents[1]
XSCT='D:/Xilinx/Vitis/2020.2/bin/xsct.bat'
PROMPT=r'Select \(6=session, S=SD rekey, B=SD baseline, D=status\): '
def verify_artifacts(path):
    m=json.loads(path.read_text())
    for a in m['artifacts'].values():
        if hashlib.sha256(Path(a['path']).read_bytes()).hexdigest()!=a['sha256']:raise ValueError('Artifact hash changed')
    if m.get('sg'):
        from sg_capture_checks import validate_hardware
        validate_hardware(m)
    return m
class Console:
    def __init__(self,port,log):self.port=port;self.log=log;self.text=''
    def pump(self):
        b=self.port.read(4096)
        if b:self.log.write(b);self.log.flush();self.text+=b.decode('ascii','replace')
    def wait(self,pattern,start,timeout):
        end=time.monotonic()+timeout
        while not re.search(pattern,self.text[start:]):
            if time.monotonic()>end:raise TimeoutError('UART waiting for '+pattern)
            self.pump()
        return self.text[start:]
    def command(self,cmd):
        start=len(self.text);self.port.write(cmd.encode('ascii'));self.port.flush();return start
def parse_uart(text,mode):
    setup=re.findall(r'SESSION_READY SINGLE_NODE KEM_CALLS=(\d+) KEM_US=(\d+) INIT_KDF_US=(\d+) EPOCH=1',text)
    if len(setup)!=1 or setup[0][0]!='1':raise ValueError('Expected exactly one successful KEM setup')
    states=re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)',text)
    counters=re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+) AUTH_OK=(\d+) AUTH_ERR=(\d+)',text,re.I)
    if not states or not counters:raise ValueError('Missing final status')
    kem,sw,tx,rx=map(int,states[-1]);ts,rs,ok,err=counters[-1]
    if kem!=1 or sw!=tx or tx!=rx or tx<1 or int(err)!=0:raise ValueError('Epoch/KEM/MAC mismatch')
    if int(ts,16)&7!=1 or int(rs,16)&7!=1:raise ValueError('Not valid/idle or pending/fatal status')
    result=dict(kem_calls=kem,epoch=tx,auth_ok=int(ok),auth_errors=int(err),kem_us=int(setup[0][1]),init_kdf_us=int(setup[0][2]))
    if mode=='session':return result
    if mode in ('ram_baseline','async','sg_baseline','sg_async'):return parse_async(text,mode,result)
    records=re.findall(r'SDLOOP_V1 COMPLETE samples=(\d+) rate=(\d+) rekeys=(\d+) input_crc32=([0-9a-f]+) output_crc32=([0-9a-f]+) clips=(\d+) file=(\S+)',text,re.I)
    if len(records)!=1 or '[V3] SD_RESULT=PASS' not in text or 'SD_RESULT=FAIL' in text:raise ValueError('Missing successful SD run')
    n,rate,r,ic,oc,clips,name=records[0];n,rate,r=int(n),int(rate),int(r)
    if (mode=='baseline' and r!=0) or (mode=='rekey' and r<1) or tx!=r+1:raise ValueError('Wrong rekey/epoch count')
    frames=((n+64+31)//32)
    if int(ok)!=frames:raise ValueError('Authenticated frame count mismatch')
    seqs=re.findall(r'RX_SEQ=(\d+)',text)
    if not seqs or int(seqs[-1])+1!=frames:raise ValueError('RX sequence count mismatch')
    turns=[tuple(map(int,row)) for row in re.findall(r'TX_EPOCH=(\d+) TARGET_SLOT=(\d+) WAIT_US=(\d+) KDF_US=(\d+)',text)]
    if len(turns)!=r or [t[0] for t in turns]!=list(range(2,r+2)) or any(a[1]>=b[1] for a,b in zip(turns,turns[1:])):
        raise ValueError('Missing/duplicate rekey acknowledgment or nonmonotonic slot')
    return dict(result,samples=n,sample_rate=rate,rekeys=r,input_crc32=ic,output_crc32=oc,clips=int(clips),file=name,
                rx_last_seq=int(seqs[-1]),rekey_records=[dict(epoch=e,target_slot=s,wait_us=w,kdf_us=k) for e,s,w,k in turns])

def parse_async(text,mode,result):
    rows=re.findall(r'ASYNCRAM_V1 COMPLETE samples=(\d+) rate=(\d+) rekeys=(\d+) input_crc32=([0-9a-f]+) output_crc32=([0-9a-f]+) clips=(\d+) file=(\S+)',text,re.I)
    if len(rows)!=1 or 'ASYNCRAM_V1 FAIL' in text:raise ValueError('RAM replay incomplete/failed')
    n,rate,count,ic,oc,clips,name=rows[0];n,rate,count=int(n),int(rate),int(count)
    extra={}
    if mode.startswith('sg_'):
        from sg_capture_checks import evidence
        extra=evidence(text,n)
    goal=3 if mode in ('async','sg_async') else 0;frames=extra['sg_total']//32 if extra else (n+95)//32
    if count!=goal or result['epoch']!=count+1 or result['auth_ok']!=frames:raise ValueError('RAM count/epoch mismatch')
    records=[tuple(map(int,r)) for r in re.findall(r'ASYNCRAM_V1 REKEY epoch=(\d+) target=(\d+) observed_slot=(\d+) arm_busy=(\d+) switch_busy=(\d+) wait_us=(\d+)',text)]
    if len(records)!=count or [r[0] for r in records]!=list(range(2,count+2)):raise ValueError('Missing RAM epoch records')
    if any(a!=3 or b!=3 or not t<=s<=t+1 for e,t,s,a,b,w in records):raise ValueError('Rekey was not observed in flight/on time')
    if any(b[1]-a[1]!=16 for a,b in zip(records,records[1:])):raise ValueError('RAM slot grid changed')
    done=re.findall(r'ASYNCRAM_V1 DMA_DONE elapsed_us=(\d+) max_poll_gap_us=(\d+) max_step_us=(\d+) frames=(\d+) last_seq=(\d+) epoch=(\d+)',text)
    if len(done)!=1:raise ValueError('Missing DMA metrics')
    elapsed,gap,step,got,last,epoch=map(int,done[0])
    if got!=frames or last+1!=frames or epoch!=count+1:raise ValueError('RAM DMA accounting mismatch')
    return dict(result,**extra,samples=n,sample_rate=rate,rekeys=count,input_crc32=ic,output_crc32=oc,clips=int(clips),file=name,
        elapsed_us=elapsed,max_poll_gap_us=gap,max_step_us=step,rx_last_seq=last,arm_inflight=count,switch_inflight=count,
        rekey_records=[dict(epoch=e,target_slot=t,observed_slot=s,arm_busy=a,switch_busy=b,wait_us=w) for e,t,s,a,b,w in records])
def loader(out,bundle):
    def path(name):return Path(bundle['artifacts'][name]['path']).as_posix()
    body='''connect -url tcp:127.0.0.1:3121
if {[llength [targets -target-properties -filter {name =~ "APU*"}]]!=1} {error "Expected exactly one APU"}
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 1000
targets -set -nocase -filter {name =~ "ARM*#0"}
catch {stop}
fpga -file {%s}
uplevel #0 [list source {%s}]
ps7_init
ps7_post_config
rst -processor
bpremove -all
configparams force-mem-access 1
foreach address {0x40020000 0x40030000 0x4004000c} expected {53454333 53454333 41443132} {
 set value [mrd $address 1]
 puts "V3_REGISTER $value"
 if {![regexp [format {:\\s+%%s} $expected] $value]} {error "ID mismatch at $address"}
}
configparams force-mem-access 0
dow {%s}
con
after 1000
puts "V3_PROGRAM_PASS"
disconnect
'''%(path('rekey_v3.bit'),path('ps7_init.tcl'),path('rekey_v3.elf'))
    if bundle.get('sg'):
        guard=r'''set sg_value [mrd 0x40000004 1]
if {![regexp {:\s+([0-9a-fA-F]+)} $sg_value unused hex]} {error "Cannot read DMA SG capability"}
scan $hex %x sg_status
if {!($sg_status & 8)} {error "SG hardware required; refuse Simple bit"}
puts "SG_HARDWARE_VERIFIED"
configparams force-mem-access 0'''
        body=body.replace('configparams force-mem-access 0',guard)
    script=out/'program.tcl';script.write_text('if {[catch {\n'+body+'\n} message]} {puts "V3_PROGRAM_ERROR=$message";exit 1}\nexit 0\n')
    return script
def reference(result,input_path):
    import numpy as np
    from audio_reference import model_pcm
    with wave.open(str(input_path),'rb') as w:
        assert w.getnchannels()==1 and w.getsampwidth()==2
        rate,n=w.getframerate(),w.getnframes();source=w.readframes(n)
    if (result['samples'],result['sample_rate'])!=(n,rate) or int(result['input_crc32'],16)!=zlib.crc32(source):raise ValueError('Board input differs from host WAV')
    expected=model_pcm(np.frombuffer(source,dtype='<i2')).tobytes()
    if int(result['output_crc32'],16)!=zlib.crc32(expected):raise ValueError('Board WAV CRC differs from independent model')
    return dict(independent_model_crc32=f'{zlib.crc32(expected):08x}',model_crc_match=True,external_wav_sample_comparison=False)
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--mode',choices=['session','baseline','rekey','ram_baseline','async','sg_baseline','sg_async'],default='session')
    p.add_argument('--bundle',type=Path,default=ROOT/'build/security/rekey_v3_deploy/manifest.json')
    p.add_argument('--port',default='COM3');p.add_argument('--input',type=Path,default=ROOT/'Measure/input.wav');a=p.parse_args()
    bundle=verify_artifacts(a.bundle)
    sg=a.mode.startswith('sg_');ram=sg or a.mode in ('ram_baseline','async')
    if sg!=bool(bundle.get('sg')) and a.mode!='session':raise ValueError('SG modes and SG bundle must match')
    if ram and not bundle.get('async_rekey'):raise ValueError('Use an async firmware bundle')
    out=ROOT/'build/security/rekey_v3_board_runs'/(datetime.now().strftime('%Y%m%d_%H%M%S')+'_'+uuid.uuid4().hex[:8]+'_'+a.mode);out.mkdir(parents=True)
    report=dict(status='FAIL',mode=a.mode,board=True,artifacts=bundle['artifacts'],timing_verified=bundle.get('timing_verified',False))
    process=None
    try:
        with serial.Serial(a.port,115200,timeout=.1) as port,(out/'uart.txt').open('wb') as log,(out/'program_output.txt').open('w') as tool:
            port.reset_input_buffer();c=Console(port,log);script=loader(out,bundle)
            process=subprocess.Popen([XSCT,str(script)],stdout=tool,stderr=subprocess.STDOUT,cwd=ROOT)
            c.wait(PROMPT,0,90);print('V3_UART_READY',flush=True)
            start=c.command('6');c.wait(r'\[V3\] (SESSION_READY|Session setup failed|Trusted entropy unavailable)',start,90)
            c.wait(PROMPT,start,10)
            if 'SESSION_READY' not in c.text[start:]:raise ValueError('Session setup failed; see UART')
            print('V3_SESSION_READY',flush=True)
            if a.mode!='session':
                start=c.command({'baseline':'B','rekey':'S','ram_baseline':'R','async':'A','sg_baseline':'R','sg_async':'A'}[a.mode])
                c.wait(r'ASYNCRAM_V1 (COMPLETE|FAIL)' if ram else r'\[V3\] SD_RESULT=(PASS|FAIL)',start,300);c.wait(PROMPT,start,10)
                print('V3_SD_FINISHED',flush=True)
            start=c.command('D');c.wait(PROMPT,start,10)
            result=parse_uart(c.text,a.mode)
            if a.mode!='session':result.update(reference(result,a.input))
            report.update(status='BOARD_SESSION_PASS' if a.mode=='session' else 'BOARD_SG_CRC_PASS' if sg else 'BOARD_RAM_ASYNC_CRC_PASS' if ram else 'BOARD_SD_UART_MODEL_CRC_PASS',**result)
        try:code=process.wait(timeout=20)
        except subprocess.TimeoutExpired:code=None
        report['programmer_exit_code']=code
        if code not in (0,None):raise RuntimeError('XSCT returned failure')
        output=(out/'program_output.txt').read_text(errors='replace')
        if 'V3_PROGRAM_PASS' not in output or 'V3_PROGRAM_ERROR=' in output:raise RuntimeError('Missing successful programming/ID checks')
    except Exception as e:
        report.update(status='FAIL',error=type(e).__name__+': '+str(e));print(report['error'],flush=True)
    finally:
        (out/'result.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
    print(report['status']+': '+str(out/'result.json'),flush=True)
    raise SystemExit(0 if report['status']!='FAIL' else 1)
if __name__=='__main__':main()
