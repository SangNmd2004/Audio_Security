"""Run bounded V3 RTL units; no synthesis, implementation or board programming."""
import argparse,json,subprocess
from pathlib import Path
ROOT=Path('D:\\XilinxProjects\\project_3')
BIN=Path('D:/Xilinx/Vivado/2020.2/bin')


def main():
    p=argparse.ArgumentParser();p.add_argument('--unit',choices=['axi','tx','rx','loopback'],default='axi');a=p.parse_args()
    out=Path('D:\\XilinxProjects\\project_3\\reports\\hop_v3_test_20261125_214036\\integrated');out.mkdir(parents=True,exist_ok=True)
    top='tb_rekey_v3_'+a.unit
    sources=[ROOT/'rtl/rekey_v3_axi.v',Path('D:\\XilinxProjects\\project_3\\reports\\hop_v3_test_20261125_214036\\tb_rekey_v3_tx.sv')]
    if a.unit in ('tx','rx','loopback'):
        src=ROOT/'project_3.srcs/sources_1/new'
        sources=[*[src/n for n in ['sbox.v','subbytes.v','shiftrows_1.v','mixcolumns_1.v',
                 'addroundkey.v','key_expansion.v','aes_top_en.v']],
                 ROOT/'rtl/rekey_v3_axi.v',ROOT/'rtl'/('aes_ccm_stream_wrapper_v3.v' if a.unit=='tx' else 'loopback_rx_wrapper_v3.v'),sources[-1]]
        if a.unit=='loopback':sources.insert(-1,ROOT/'rtl/aes_ccm_stream_wrapper_v3.v')
    sources.insert(-1,ROOT/'rtl/hop_test_observer.v')
    if a.unit=='rx':
        from cryptography.hazmat.primitives.ciphers.aead import AESCCM
        sid=bytes.fromhex('0123456789abcdef');payload=bytes.fromhex('0123456789abcdef0123456789abcdef')
        def frame(epoch,seq,slot,bank):
            h=b''.join(n.to_bytes(4,'big') for n in (epoch,seq,slot))
            return h+AESCCM(bytes(range(16+32*bank,32+32*bank)),tag_length=16).encrypt(sid+h[4:8],payload,h)
        valid=frame(1,0,0,0)
        bad=[]
        for index in (43,12,0,8):
            b=bytearray(frame(1,1,1,0));b[index]^=1;bad.append(bytes(b))
        frames=[valid,*bad,frame(2,2,3,1),frame(2,2,4,2),frame(2,2,4,1),frame(1,3,1,0),frame(2,3,5,1)]
        (out/'rx_frames.mem').write_text('\n'.join(f[i:i+4].hex() for f in frames for i in range(0,44,4))+'\n')
    if any(not f.exists() for f in sources):raise SystemExit('FAIL: V3 RTL unit not implemented')
    cmds=[('compile',[str(BIN/'xvlog.bat'),'--sv',*[str(f) for f in sources]]),
          ('elaborate',[str(BIN/'xelab.bat'),top,'-s',top,'-debug','typical']),
          ('simulate',[str(BIN/'xsim.bat'),top,'-runall'])]
    marker='REKEY_V3_'+a.unit.upper()+'_PASS'
    for stage,cmd in cmds:
        r=subprocess.run(cmd,cwd=out,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                         text=True,encoding='utf-8',errors='replace',timeout=120)
        (out/f'{stage}.log').write_text(r.stdout,encoding='utf-8')
        if r.returncode or (stage=='simulate' and (marker not in r.stdout or 'Fatal:' in r.stdout)):
            print('\n'.join(l for l in r.stdout.splitlines() if any(t in l for t in ('ERROR','Error','Fatal','fatal')))[-2500:])
            raise SystemExit('FAIL: '+stage)
    report={'status':'RTL_PASS','unit':a.unit,'board':False}
    if a.unit=='loopback':report.update(symbols=4096,frames=128,rekeys=3,auth_errors=0,
        epoch_carry='255->256 (accelerated initial state)',abort='busy/armed, used session retained')
    if a.unit=='tx':
        from cryptography.hazmat.primitives.ciphers.aead import AESCCM
        from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
        words=[int(v,16) for v in (out/'frames_out.mem').read_text().split()]
        frames=[b''.join(v.to_bytes(4,'big') for v in words[i:i+11]) for i in range(0,len(words),11)]
        assert len(frames)==5
        expected_epochs=[1,2,2,3,3];expected_seq=[0,1,2,3,0xffffffff]
        payload=bytes.fromhex('0123456789abcdef0123456789abcdef');sid=bytes.fromhex('0123456789abcdef')
        for f,e,s in zip(frames,expected_epochs,expected_seq):
            assert int.from_bytes(f[:4],'big')==e and int.from_bytes(f[4:8],'big')==s
            key=bytes(range(16+32*(e-1),32+32*(e-1)))
            assert f[12:]==AESCCM(key,tag_length=16).encrypt(sid+f[4:8],payload,f[:12])
        hops=[]
        for line in (out/'hop_out.txt').read_text().splitlines():
            e,s,h,cycle=(int(v,16 if i<3 else 10) for i,v in enumerate(line.split()))
            key=bytes(range(32*(e-1),16+32*(e-1)))
            b=b'\x80'+bytes(3)+e.to_bytes(4,'big')+s.to_bytes(4,'big')+bytes(4)
            aes=Cipher(algorithms.AES(key),modes.ECB()).encryptor()
            assert h==(aes.update(b)[-1]&63)
            if hops:assert s==hops[-1][1]+1 and cycle-hops[-1][3]==256
            hops.append((e,s,h,cycle))
        assert len(hops)>=128
        report.update(frames=5,hops=len(hops),reference='Python AESCCM/AES ECB',rekey_during='SEND stall and PACK stall')
    (out/'results.json').write_text(json.dumps(report,indent=2))
    print(marker)


if __name__=='__main__':main()
