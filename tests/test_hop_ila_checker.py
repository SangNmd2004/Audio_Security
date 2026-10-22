"""Synthetic event captures only; not hardware measurement evidence."""
from pathlib import Path
import csv,json,sys,tempfile
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'scripts'))
from verify_hop_ila import verify,MODES,KEY,SESSION
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
OUT=ROOT/'build/security/hop_checker_tests';OUT.mkdir(parents=True,exist_ok=True)
def write(path,records,side):
    with path.open('w',newline='') as f:
        w=csv.writer(f);w.writerow(['Sample in Buffer','TRIGGER',f'hop_test_observer_0/{side}_record[127:0]',f'{side}_event'])
        w.writerow(['Radix - UNSIGNED','HEX','HEX','HEX'])
        for i,(index,cycle,value) in enumerate(records):
            magic=0x48535231 if side=='src' else 0x48445231
            w.writerow([i,1 if i==0 else 0,f'{(magic<<96)|(index<<64)|(cycle<<32)|value:032x}','1'])
enc=Cipher(algorithms.AES(KEY),modes.ECB()).encryptor()
hops=[enc.update(b'\x80'+SESSION+b'\0\0\1'+i.to_bytes(4,'big'))[-1]&63 for i in range(1024)]
cases=0
with tempfile.TemporaryDirectory(dir=OUT) as folder:
    src=Path(folder)/'src.csv';dst=Path(folder)/'dst.csv'
    for mode,(lo,hi,dwell) in MODES.items():
        period=(dwell+9)//10+1;start=lo*(1<<28)//200000000;step=(hi*(1<<28)//200000000-start)//63
        a=[(i,(0xffff0000+i*period)&0xffffffff,hops[i]) for i in range(1024)]
        b=[(i,(0xffff0000+i*period*10+(i%2))&0xffffffff,start+step*hops[i]) for i in range(1024)]
        write(src,a,'src');write(dst,b,'dst');assert verify(src,dst,mode)['status']=='PASS';cases+=1
    def rejected(x,y):
        global cases
        write(src,x,'src');write(dst,y,'dst')
        try: verify(src,dst,mode)
        except ValueError: cases+=1;return
        raise AssertionError('Corrupt capture accepted')
    rejected(a[:-1],b)
    bad=a.copy();bad[4]=(4,a[4][1],a[4][2]^1);rejected(bad,b)
    bad=b.copy();bad[10]=(10,b[10][1],b[10][2]+1);rejected(a,bad)
    bad=b.copy();bad[8]=(7,b[8][1],b[8][2]);rejected(a,bad)
    bad=b.copy();bad[20]=(20,(b[20][1]+10)&0xffffffff,b[20][2]);rejected(a,bad)
    bad=a.copy();bad[20]=(20,(a[20][1]+1)&0xffffffff,a[20][2]);rejected(bad,b)
(OUT/'results.json').write_text(json.dumps({'status':'PASS','cases':cases,'scope':'synthetic captures; no board claim'},indent=2))
print(f'HOP_CHECKER_PASS {cases} cases: six modes, wrap, jitter, bad PRF/FTW/timing/count/order')
