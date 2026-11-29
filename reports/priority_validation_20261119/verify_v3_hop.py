"""V3 PRF/CDC checker for public master a0..bf and fresh printed session ID."""
import hashlib,hmac,sys
from pathlib import Path
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
ROOT=Path('D:/XilinxProjects/project_3');sys.path.insert(0,str(ROOT/'scripts'))
from verify_hop_ila import load_csv
MASTER=bytes(range(0xa0,0xc0))
def hop_key(session,epoch):
    info=b'PQFHSS/v3/TRANSEC'+b'\x00'+session+epoch.to_bytes(4,'big')
    prk=hmac.new(b'PQFHSS/v3/session',MASTER,hashlib.sha256).digest()
    return hmac.new(prk,info+b'\x01',hashlib.sha256).digest()[:16]
def reference(session,targets,count):
    assert len(session)==8 and len(targets)==3 and targets==sorted(set(targets))
    values=[]
    for slot in range(count):
        epoch=1+sum(slot>=target for target in targets)
        block=b'\x80'+bytes(3)+epoch.to_bytes(4,'big')+slot.to_bytes(4,'big')+bytes(4)
        enc=Cipher(algorithms.AES(hop_key(session,epoch)),modes.ECB()).encryptor()
        values.append(enc.update(block)[-1]&63)
    return values
def verify_records(a,b,session,targets,count=1024):
    assert len(a)==len(b)==count,'Incomplete capture'
    assert [r[0] for r in a]==[r[0] for r in b]==list(range(count)),'Missing/duplicate event'
    assert max(targets)<count,'Capture must include every rekey'
    expected=reference(session,targets,count)
    assert [r[2] for r in a]==expected,'V3 PRF mismatch'
    lo=10000000*(1<<28)//200000000;hi=30000000*(1<<28)//200000000;step=(hi-lo)//63
    assert [r[2] for r in b]==[lo+step*x for x in expected],'FTW/CDC mismatch'
    # Slot0 uses the initial key schedule; subsequent hop launch periods are fixed.
    for i in range(2,count):
        assert (a[i][1]-a[i-1][1])&0xffffffff==200000,'Source dwell mismatch'
        assert abs(((b[i][1]-b[i-1][1])&0xffffffff)-2000000)<=2,'Destination dwell mismatch'
    skew=[((d[1]-b[1][1])&0xffffffff)-10*((s[1]-a[1][1])&0xffffffff) for s,d in zip(a[1:],b[1:])]
    assert max(map(abs,skew))<=2,'Relative CDC drift'
    return {'status':'V3_PUBLIC_PRF_CDC_FTW_PASS','events':count,'rekey_targets':targets,'epochs':[1,2,3,4],
            'source_period_cycles':200000,'max_relative_cdc_skew_cycles':max(map(abs,skew)),
            'scope':'Public functional fixture; requires captured ILA and UART, not a security or RF claim'}
def verify(src,dst,session,targets,count=1024):
    return verify_records(load_csv(src,0x48535231,count),load_csv(dst,0x48445231,count),session,targets,count)
