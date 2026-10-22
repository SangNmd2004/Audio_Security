"""Full SG UART evidence must include completed descriptors, IRQs and packet accounting."""
from pathlib import Path
import importlib.util,sys,tempfile,tkinter,json,zipfile,hashlib
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'scripts'))
def main():
    spec=importlib.util.spec_from_file_location('runner',ROOT/'scripts/run_rekey_v3_board.py')
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    session='[V3] SESSION_READY SINGLE_NODE KEM_CALLS=1 KEM_US=5000 INIT_KDF_US=150 EPOCH=1\n'
    rows=''.join(f'ASYNCRAM_V1 REKEY epoch={e} target={e*16} observed_slot={e*16} arm_busy=3 switch_busy=3 wait_us=150000\n' for e in [2,3,4])
    begin='SGRAM_V1 BEGIN total=1249280 packet_words=4096 ring_depth=4\n'
    sg='SGRAM_V1 DONE blocks=305 tx_bd=305 rx_bd=305 tx_irq=300 rx_irq=299 ring_depth=4 packet_words=4096\n'
    dma='ASYNCRAM_V1 DMA_DONE elapsed_us=3000000 max_poll_gap_us=180 max_step_us=104 frames=39040 last_seq=39039 epoch=4\n'
    end='ASYNCRAM_V1 COMPLETE samples=1248533 rate=48000 rekeys=3 input_crc32=91b24bc7 output_crc32=8c2eec53 clips=0 file=0:/AR0003.WAV\n'
    status='[V3] KEM_CALLS=1 SW_EPOCH=4 TX_EPOCH=4 RX_EPOCH=4 TX_SLOT=1000 RX_SEQ=39039\n[V3] TX_STATUS=00000001 RX_STATUS=00000009 AUTH_OK=39040 AUTH_ERR=0\n'
    good=session+begin+rows+sg+dma+end+status
    got=m.parse_uart(good,'sg_async');assert got['sg_blocks']==305 and got['rekeys']==3
    bad=[good.replace('tx_irq=300','tx_irq=0'),good.replace('rx_bd=305','rx_bd=304'),good.replace('total=1249280','total=1248608'),
         good.replace('ring_depth=4','ring_depth=8'),good.replace('frames=39040','frames=39019'),good.replace('arm_busy=3','arm_busy=2'),
         good.replace(begin,''),good.replace(sg,''),good+sg,good.replace('packet_words=4096','packet_words=32')]
    for text in bad:
        try:m.parse_uart(text,'sg_async')
        except ValueError:pass
        else:raise AssertionError('Incomplete/invalid SG accepted')
    with tempfile.TemporaryDirectory() as folder:
        out=Path(folder);init=out/'ps7_init.tcl';init.write_text('')
        bundle={'sg':True,'artifacts':{name:{'path':str(init)} for name in ['rekey_v3.bit','ps7_init.tcl','rekey_v3.elf']}}
        body=m.loader(out,bundle).read_text()
        for sg_status in [9,1]:
            t=tkinter.Tcl();t.eval('''set messages {};set result -1;proc puts {s} {lappend ::messages $s}
            proc exit {code} {set ::result $code};proc after {args} {};proc targets {args} {return one}
            foreach c {connect rst stop fpga ps7_init ps7_post_config bpremove dow con disconnect configparams} {proc $c {args} {}}
            proc mrd {addr count} {if {$addr==0x40000004} {set v $::sg_status} elseif {$addr==0x4004000c} {set v 0x41443132} else {set v 0x53454333};return [format {%08X:   %08X} $addr $v]}
            ''');t.setvar('sg_status',sg_status);t.eval(body)
            messages=t.eval('set messages')
            assert ('V3_PROGRAM_PASS' in messages)==bool(sg_status&8)
        xsa=out/'test.xsa';manifest=out/'manifest.json';bit=out/'bit';bit.write_bytes(b'bit')
        for status_stream in [0,1]:
            xml='<SYSTEM><MODULE INSTANCE="axi_dma_0"><PARAMETERS>'+''.join(f'<PARAMETER NAME="{k}" VALUE="{v}"/>' for k,v in [('C_INCLUDE_SG',1),('C_SG_LENGTH_WIDTH',26),('C_SG_INCLUDE_STSCNTRL_STRM',status_stream)])+'</PARAMETERS></MODULE></SYSTEM>'
            with zipfile.ZipFile(xsa,'w') as z:z.writestr('design_1.hwh',xml);z.writestr('design_1_wrapper.bit',b'bit')
            manifest.write_text(json.dumps({'sg':True,'xsa':str(xsa),'xsa_sha256':hashlib.sha256(xsa.read_bytes()).hexdigest(),'artifacts':{'rekey_v3.bit':{'path':str(bit),'sha256':hashlib.sha256(bit.read_bytes()).hexdigest()}}}))
            try:m.verify_artifacts(manifest)
            except ValueError:assert status_stream==1
            else:assert status_stream==0,'Accepted unused status-stream hardware'
    print('PASS: SG UART accounting and 10 refusal cases')
if __name__=='__main__':main()
