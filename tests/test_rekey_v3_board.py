"""Host guards for board runner: failed/partial UART cannot count as board PASS."""
import importlib.util,json,tempfile,tkinter
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def main():
    p=ROOT/'scripts/run_rekey_v3_board.py';assert p.exists(),'RED: board runner missing'
    spec=importlib.util.spec_from_file_location('board_v3',p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    session='[V3] SESSION_READY SINGLE_NODE KEM_CALLS=1 KEM_US=1000 INIT_KDF_US=100 EPOCH=1\n'
    status='[V3] KEM_CALLS=1 SW_EPOCH=39 TX_EPOCH=39 RX_EPOCH=39 TX_SLOT=1000 RX_SEQ=39018\n[V3] TX_STATUS=00000001 RX_STATUS=00000009 AUTH_OK=39019 AUTH_ERR=0\n'
    sd='SDLOOP_V1 COMPLETE samples=1248533 rate=48000 rekeys=38 input_crc32=12345678 output_crc32=8c2eec53 clips=0 file=0:/LB0008.WAV\n[V3] SD_RESULT=PASS TX_EPOCH=39 RX_EPOCH=39 AUTH_OK=39019 AUTH_ERR=0\n'
    turns=''.join(f'[V3] TX_EPOCH={e} TARGET_SLOT={e*8} WAIT_US=76000 KDF_US=65\n' for e in range(2,40))
    good=session+turns+sd+status
    assert m.parse_uart(good,'rekey')['rekeys']==38
    cases=[(session+sd+status).replace('AUTH_ERR=0','AUTH_ERR=1'),
           (session+sd+status).replace('SD_RESULT=PASS','SD_RESULT=FAIL'),
           (session+sd+status).replace('KEM_CALLS=1','KEM_CALLS=2'),
           (session+sd+status).replace('RX_EPOCH=39','RX_EPOCH=38'),
           session+status,(session+sd+status).replace('rekeys=38','rekeys=0'),
           (session+sd+status).replace('TX_STATUS=00000001','TX_STATUS=00000005')]
    cases=[s.replace(session,session+turns) for s in cases]
    cases.extend([session+sd+status,good.replace('TX_EPOCH=3 TARGET_SLOT=24','TX_EPOCH=2 TARGET_SLOT=24'),
                  good.replace('RX_SEQ=39018','RX_SEQ=39017')])
    for text in cases:
        try:m.parse_uart(text,'rekey')
        except (ValueError,AssertionError):pass
        else:raise AssertionError('accepted failed/partial board run')
    rows=''.join(f'ASYNCRAM_V1 REKEY epoch={e} target={e*16} observed_slot={e*16} arm_busy=3 switch_busy=3 wait_us=160000\n' for e in [2,3,4])
    done='ASYNCRAM_V1 DMA_DONE elapsed_us=3000000 max_poll_gap_us=180 max_step_us=70 frames=39019 last_seq=39018 epoch=4\n'
    end='ASYNCRAM_V1 COMPLETE samples=1248533 rate=48000 rekeys=3 input_crc32=12345678 output_crc32=8c2eec53 clips=0 file=0:/AR0002.WAV\n'
    asyncgood=session+rows+done+end+status.replace('EPOCH=39','EPOCH=4')
    assert m.parse_uart(asyncgood,'async')['arm_inflight']==3
    for bad in [asyncgood.replace('arm_busy=3','arm_busy=2'),asyncgood.replace('switch_busy=3','switch_busy=1'),
                asyncgood.replace('observed_slot=32','observed_slot=31'),asyncgood.replace('COMPLETE','FAIL'),
                asyncgood.replace('frames=39019','frames=39018')]:
        try:m.parse_uart(bad,'async')
        except (ValueError,AssertionError):pass
        else:raise AssertionError('accepted failed async run')
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'manifest.json';path.write_text(json.dumps({'artifacts':{'bad':{'path':str(Path(d)/'absent'),'sha256':'00'}}}))
        try:m.verify_artifacts(path)
        except (ValueError,FileNotFoundError):pass
        else:raise AssertionError('accepted missing artifact')
    class Fake:
        def read(self,n):return b'READY'
    with tempfile.TemporaryDirectory() as d:
        with (Path(d)/'uart.txt').open('wb') as f:
            c=m.Console(Fake(),f);assert c.wait('READY',0,1)=='READY'
        init=Path(d)/'ps7_init.tcl';init.write_text('')
        bundle={'artifacts':{n:{'path':str(init)} for n in ['rekey_v3.bit','ps7_init.tcl','rekey_v3.elf']}}
        script=m.loader(Path(d),bundle);body=script.read_text()
        assert body.index('configparams force-mem-access 1')<body.index('foreach address')<body.index('configparams force-mem-access 0')
        t=tkinter.Tcl()
        t.eval('''set messages {};proc puts {s} {lappend ::messages $s}
        proc exit {code} {};proc after {args} {};proc targets {args} {return one}
        foreach c {connect rst stop fpga ps7_init ps7_post_config bpremove dow con disconnect configparams} {proc $c {args} {}}
        proc mrd {addr count} {if {$addr==0x4004000c} {set v 0x41443132} else {set v 0x53454333};return [format {%08X:   %08X} $addr $v]}
        ''')
        t.eval(script.read_text());assert 'V3_PROGRAM_PASS' in t.eval('set messages')
    print('PASS: V3 board-runner guards (10 SD + 5 async refusal cases, loader, artifacts and serial)')
if __name__=='__main__':main()
