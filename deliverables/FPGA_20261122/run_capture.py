"""Preflight/build dedicated TRN1 firmware, then --run captures COM3 without retries."""
import argparse
from datetime import datetime,timezone,timedelta
import hashlib,json,re,subprocess,time,zipfile
from pathlib import Path
import xml.etree.ElementTree as ET
import serial

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
XSCT=Path('D:/Xilinx/Vitis/2020.2/bin/xsct.bat')
ARM=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe')
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
def now():return datetime.now(timezone(timedelta(hours=7))).isoformat()

def prepare():
    previous=json.loads((ROOT/'build/security/trng_week1/board_probe/build_info.json').read_text())
    wanted=('.xsa','.bit','ps7_init.tcl','xparameters.h','libxil.a')
    inputs=[a for a in previous['inputs'] if a['path'].endswith(wanted)]
    for a in inputs:
        if sha(a['path'])!=a['sha256']:raise ValueError('Pairing hash mismatch: '+a['path'])
    xsa=ROOT/'build/security/streaming_sg/streaming_sg.xsa'
    bundle=ROOT/'build/security/streaming_sg_deploy_v2'
    bit=bundle/'rekey_v3.bit';init=bundle/'ps7_init.tcl'
    with zipfile.ZipFile(xsa) as z:
        embedded=[n for n in z.namelist() if n.endswith('.bit')]
        assert len(embedded)==1 and hashlib.sha256(z.read(embedded[0])).hexdigest()==sha(bit)
        assert z.read('ps7_init.tcl')==init.read_bytes()
        h=ET.fromstring(z.read('design_1.hwh'))
        modules={m.get('INSTANCE'):m for m in h.iter('MODULE')}
        params=lambda m:{p.get('NAME'):p.get('VALUE') for p in m.iter('PARAMETER')}
        trng=params(modules['security_trng_axi_0']);ps=params(modules['processing_system7_0'])
        assert trng['SIM_MODE']=='0' and trng['SAMPLE_DIV']=='2000'
        assert int(trng['C_BASEADDR'],16)==0x40050000
        assert float(ps['PCW_ACT_FPGA0_PERIPHERAL_FREQMHZ'])==20
    app=ROOT/'build/security/trng_week1/board_probe/vitis_workspace/trng_probe_board'
    bsp=ROOT/'build/security/trng_week1/board_probe/vitis_workspace/trng_probe_platform/export/trng_probe_platform/sw/trng_probe_platform/standalone_domain'
    elf=HERE/'capture.elf'
    command=[str(ARM),'-std=c11','-O2','-g','-Wall','-Wextra','-Werror','-mcpu=cortex-a9',
             '-mfpu=vfpv3','-mfloat-abi=hard','-I',str(bsp/'bspinclude/include'),str(HERE/'capture_main.c'),
             '-o',str(elf),'-specs='+str(app/'src/Xilinx.spec'),'-Wl,-T,'+str(app/'src/lscript.ld'),
             '-L'+str(bsp/'bsplib/lib'),'-Wl,--build-id=none','-Wl,--start-group','-lxil','-lc','-lgcc','-Wl,--end-group']
    p=subprocess.run(command,capture_output=True,text=True,timeout=60)
    (HERE/'build.txt').write_text(repr(command)+'\n'+p.stdout+p.stderr,encoding='utf-8')
    if p.returncode:raise RuntimeError('ARM build failed; see build.txt')
    for path in [HERE/'capture_main.c',app/'src/lscript.ld',app/'src/Xilinx.spec',elf,HERE/'program.tcl']:
        inputs.append({'path':str(path),'sha256':sha(path)})
    config={'created':now(),'method':'PS MMIO TRN1','TRNG_BASE':'0x40050000','ID':'54524e31',
            'FCLK0_MHz':20,'SAMPLE_DIV':2000,'nominal_sample_rate':10000,'RO_count':8,
            'RO_count_evidence':'existing RTL source profile; not a runtime readback',
            'SIM_MODE':0,'inputs':inputs,'bit':str(bit),'ps_init':str(init),'elf':str(elf)}
    (HERE/'build_info.json').write_text(json.dumps(config,indent=2)+'\n')
    print('BUNDLE_BUILD_PASS: XSA/embedded-bit/PS-init/BSP paired; TRN1 firmware ARM build',flush=True)
    return config

def capture(cfg,session,port):
    folder=HERE/session
    folder.mkdir(exist_ok=False)
    for item in cfg['inputs']:
        if sha(item['path'])!=item['sha256']:raise ValueError('Artifact changed before programming')
    start_utc=now();begin=time.monotonic();data=bytearray();proc=None
    link=serial.Serial(port=None,baudrate=115200,timeout=.2,write_timeout=2)
    link.port=port;link.dtr=False;link.rts=False
    try:
        link.open();link.reset_input_buffer()
        print(f'{session}: UART open {port}; program/reset then capture',flush=True)
        with (folder/'uart.txt').open('xb') as uart,(folder/'jtag.txt').open('xb') as jtag:
            proc=subprocess.Popen([str(XSCT),str(HERE/'program.tcl'),'--program',cfg['bit'],cfg['ps_init'],cfg['elf']],stdout=jtag,stderr=subprocess.STDOUT)
            last=time.monotonic()
            while time.monotonic()-begin<260:
                chunk=link.read(min(max(link.in_waiting,1),65536))
                if chunk:data.extend(chunk);uart.write(chunk);uart.flush()
                text=data.decode('ascii',errors='replace')
                if proc.poll() not in (None,0):raise RuntimeError('JTAG failed; see log')
                if b'CAPTURE_V1 END PASS' in data or b'TRNG_PRECHECK_FAIL' in data:break
                if re.search(r'TRNG_RESULT rc=[1-9]',text):break
                if time.monotonic()-last>10:
                    print(f'{session}: {time.monotonic()-begin:.0f}s, UART {len(data)} bytes',flush=True);last=time.monotonic()
            proc.wait(timeout=15)
        text=data.decode('ascii',errors='strict')
        result=re.search(r'TRNG_RESULT rc=(\d+) words=(\d+) samples=(\d+) status=([0-9a-fA-F]+) fault=([0-9a-fA-F]+) elapsed_ms=(\d+) polls=(\d+)',text)
        block=re.search(r'CAPTURE_V1 BEGIN bits=1000000 words=31250 order=MSB_FIRST\s+(.*?)CAPTURE_V1 END PASS',text,re.S)
        if not result or not block:raise ValueError('No complete healthy capture receipt')
        rc,words,samples,status,fault,ms,polls=[int(v,16 if i in (3,4) else 10) for i,v in enumerate(result.groups())]
        assert rc==0 and words==31250 and not(status&12) and fault==0 and ms>0
        tokens=block[1].split();assert len(tokens)==words and all(re.fullmatch('[0-9a-fA-F]{8}',w) for w in tokens)
        assert 'TRNG_CAPTURE_ELF_STARTED' in (folder/'jtag.txt').read_text(errors='replace')
        raw=bytes((int(w,16)>>i)&1 for w in tokens for i in range(31,-1,-1))
        assert len(raw)==1000000 and set(raw)<={0,1}
        (folder/'raw_bits.bin').write_bytes(raw)
        packed=b''.join(int(w,16).to_bytes(4,'big') for w in tokens)
        (folder/'packed.bin').write_bytes(packed)
        meta={'status':'PHYSICAL_MMIO_CAPTURE_PASS','started':start_utc,'ended':now(),'port':port,
              'source':'ZC702 TRN1 physical RO source; SIM_MODE=0','valid_bits':len(raw),
              'format':'raw_bits.bin: 1 byte 0/1 per source bit; packed.bin: MSB first, big-endian words',
              'raw_sha256':sha(folder/'raw_bits.bin'),'packed_sha256':sha(folder/'packed.bin'),
              'ones':sum(raw),'zeros':len(raw)-sum(raw),'status_register':hex(status),'fault':fault,
              'samples_register':samples,'words':words,'polls':polls,'capture_ms':ms,
              'bit_per_second_excluding_dump':len(raw)*1000/ms,'host_seconds_including_reset_dump':time.monotonic()-begin,
              'source_loss':'NOT_MEASURED: no sequence counter at raw source','entropy_assessment':'NOT_PERFORMED',
              'build_info_sha256':sha(HERE/'build_info.json'),'uart_sha256':sha(folder/'uart.txt')}
        (folder/'metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
        print(json.dumps(meta,indent=2),flush=True)
    except Exception as err:
        (folder/'FAILED.json').write_text(json.dumps({'error':str(err),'time':now(),'capture_valid':False},indent=2))
        raise
    finally:
        link.close()
        if proc and proc.poll() is None:proc.terminate()

def main():
    p=argparse.ArgumentParser();p.add_argument('--run',action='store_true');p.add_argument('--port',default='COM3')
    args=p.parse_args();cfg=prepare()
    if args.run:
        stamp=datetime.now().strftime('%Y%m%d_%H%M%S')
        for n in (1,2):capture(cfg,f'{stamp}_run{n:02}',args.port)
    else:print('CHECK_ONLY: no board access; use --run to program/capture')
if __name__=='__main__':main()
