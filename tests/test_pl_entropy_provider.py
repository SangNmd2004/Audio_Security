"""Exercise actual target provider + DRBG with mocked MMIO on host.
No hardware entropy claim; no simulator/FPGA or firmware deployment.
"""
from pathlib import Path
import ctypes as c,hashlib,hmac,json,subprocess
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'build/security';B=c.c_ubyte
gcc='C:/msys64/mingw64/bin/gcc.exe'
def build_variant(assessed,nominal,label):
    obj=OUT/('pl_provider_'+label+'.o');dll=OUT/('pl_provider_'+label+'.dll')
    subprocess.run([gcc,'-c','-O2','-Wall','-Wextra','-Werror',
        '-D__arm__','-DSECURITY_PL_TRNG_PRESENT=1',f'-DSECURITY_PL_TRNG_ASSESSED={assessed}',
        f'-DSECURITY_NOMINAL_LOOPBACK_TEST={nominal}',
        '-I'+str(ROOT/'tests/pl_stubs'),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(ROOT/'mlkem_src'),
        str(ROOT/'mlkem_src/pl_trng.c'),'-o',str(obj)],check=True)
    subprocess.run([gcc,'-shared','-O2','-Wall','-Wextra','-Werror',
        '-I'+str(ROOT/'mlkem_src'),str(obj),str(ROOT/'mlkem_src/randombytes.c'),
        str(ROOT/'mlkem_src/sha2.c'),str(ROOT/'tests/pl_entropy_mock.c'),'-lbcrypt',
        '-o',str(dll)],check=True)
    return c.CDLL(str(dll))
lib=build_variant(1,0,'assessed')
def fresh(mode):lib.security_rng_forget();lib.mock_reset(mode)
def raw_block(start):
    return b''.join((0x01234567^((i*0x9e3779b9)&0xffffffff)).to_bytes(4,'big') for i in range(start,start+256))
seed=hashlib.sha256(raw_block(0)).digest()+hashlib.sha256(raw_block(256)).digest()[:16]
fresh(0);out=(B*48)();assert lib.security_pl_entropy_get(out,48)==0 and bytes(out)==seed
assert lib.mock_words()==512 and lib.mock_running()==0
for mode in range(1,9):
    fresh(mode);out=(B*48)(*([0xaa]*48));assert lib.security_pl_entropy_get(out,48)==-1
    assert bytes(out)==bytes(48) and lib.mock_running()==0
    if mode<=3:assert lib.mock_writes()==0
    if mode==6:assert lib.mock_waits()==1001
fresh(0);out=(B*16)(*([0xaa]*16));assert lib.security_pl_entropy_get(out,16)==-1
assert bytes(out)==bytes(16) and lib.mock_writes()==0
assert lib.security_pl_entropy_get(None,48)==-1 and lib.mock_writes()==0
# Full target-provider -> SHA256 -> HMAC-DRBG cross-check.
k=bytes(32);v=bytes([1])*32
def hm(k,m):return hmac.new(k,m,hashlib.sha256).digest()
def update(seed):
    global k,v
    k=hm(k,v+b'\0'+seed);v=hm(k,v)
    if seed:k=hm(k,v+b'\1'+seed);v=hm(k,v)
update(seed);expected=b''
while len(expected)<64:v=hm(k,v);expected+=v
fresh(0);out=(B*64)();assert lib.PQCLEAN_randombytes(out,64)==0 and bytes(out)==expected
fresh(5);out=(B*64)(*([0xaa]*64));assert lib.PQCLEAN_randombytes(out,64)==-1 and bytes(out)==bytes(64)
lab=build_variant(0,1,'nominal');lab.mock_reset(0);out=(B*48)()
assert lab.security_pl_entropy_get(out,48)==0 and bytes(out)==seed
normal=build_variant(0,0,'default');normal.mock_reset(0);out=(B*48)(*([0xaa]*48))
assert normal.security_pl_entropy_get(out,48)==-1 and bytes(out)==bytes(48) and normal.mock_words()==0
result={'status':'PASS','cases':['SHA256 two independent raw blocks and big-endian packing',
 'bad ID/divider/simulation refusal without writes','fault before data / mid-second-block / after-last-word',
 'bounded wait and unexpected stop','bad size and null output','48-byte seed erasure on failure',
 'target provider plus DRBG independent Python cross-check','entropy failure propagation to randombytes',
 'separate nominal ELF enabled; default unassessed ELF remains closed'],
 'note':'Deterministic test MMIO only; no real source validation or physical bus-abort simulation.'}
(OUT/'pl_provider_results.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
