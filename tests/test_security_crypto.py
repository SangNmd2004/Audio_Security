"""Host cross-checks: C vs independent Python HMAC/HKDF/DRBG and KEM failures."""
import ctypes as c
import hashlib, hmac, json, subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/security'; OUT.mkdir(parents=True,exist_ok=True)
sources=[str(p) for p in (ROOT/'mlkem_src').glob('*.c')]
dll=OUT/'security_test.dll'
subprocess.run(['gcc','-shared','-O2','-Wall','-Wextra','-Werror','-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(ROOT/'mlkem_src'),
                *sources,str(ROOT/'tests/entropy_test_provider.c'),'-lbcrypt','-o',str(dll)],check=True)
lib=c.CDLL(str(dll))
B=c.c_ubyte
def buf(data): return (B*len(data)).from_buffer_copy(data)
def hm(k,m): return hmac.new(k,m,hashlib.sha256).digest()
def hmac_c(k,m):
    o=(B*32)(); assert lib.security_hmac_sha256(o,buf(k),len(k),buf(m),len(m))==0
    return bytes(o)
assert hmac_c(bytes([0x0b])*20,b'Hi There').hex()=='b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7'
ikm=bytes([0x0b])*22; salt=bytes(range(13)); info=bytes(range(0xf0,0xfa)); o=(B*42)()
assert lib.security_hkdf(o,42,buf(ikm),len(ikm),buf(salt),len(salt),buf(info),len(info))==0
assert bytes(o).hex()=='3cb25f25faacd57a90434f64d0362f2a2d2d0a90cf1a5a4c5db02d56ecc4c5bf34007208d5b887185865'
lib.test_entropy_mode(0)
k=bytes(32); v=bytes([1])*32
def update(seed):
    global k,v
    k=hm(k,v+b'\0'+seed); v=hm(k,v)
    if seed: k=hm(k,v+b'\1'+seed); v=hm(k,v)
update(bytes(range(48)))
for n in [1,31,32,33,64,127,1024]:
    expected=b''
    while len(expected)<n: v=hm(k,v); expected+=v
    update(b'')
    out=(B*n)(); assert lib.PQCLEAN_randombytes(out,n)==0
    assert bytes(out)==expected[:n],n
# Exhaust request budget and verify a reseed failure erases output/state.
lib.test_entropy_fail_without_reset()
scratch=(B*1)()
for _ in range(65528): assert lib.PQCLEAN_randombytes(scratch,1)==0
scratch[0]=0xaa
assert lib.PQCLEAN_randombytes(scratch,1)==-1 and scratch[0]==0
lib.test_entropy_mode(0)
pk=(B*1184)(); sk=(B*2400)(); ct=(B*1088)(); ss=(B*32)(); sr=(B*32)()
for _ in range(10):
    assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(pk,sk)==0
    assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct,ss,pk)==0
    assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(sr,ct,sk)==0
    assert bytes(ss)==bytes(sr)
    ct[0]^=1; lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(sr,ct,sk)
    assert bytes(ss)!=bytes(sr)
lib.test_entropy_mode(1)
out=(B*64)(*([0xaa]*64)); assert lib.PQCLEAN_randombytes(out,64)==-1 and bytes(out)==bytes(64)
assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(pk,sk)==-1
assert bytes(pk)==bytes(1184) and bytes(sk)==bytes(2400)
assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct,ss,pk)==-1
assert bytes(ct)==bytes(1088) and bytes(ss)==bytes(32)
result={'HMAC_RFC4231':'PASS','HKDF_RFC5869_case1':'PASS','DRBG_python_crosscheck':'PASS',
        'DRBG_reseed_failure':'PASS',
        'MLKEM_loopback_10':'PASS','MLKEM_modified_ciphertext':'PASS','entropy_failure_propagation':'PASS',
        'note':'Deterministic entropy is test-only; no TRNG assessment or ACVP certification.'}
# Exercise the production Windows entropy provider without the test override.
osdll=OUT/'security_os_rng.dll'
subprocess.run(['gcc','-shared','-O2','-Wall','-Wextra','-Werror','-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),'-I'+str(ROOT/'mlkem_src'),
                *sources,'-lbcrypt','-o',str(osdll)],check=True)
oslib=c.CDLL(str(osdll)); first=(B*64)(); second=(B*64)()
assert oslib.PQCLEAN_randombytes(first,64)==0
oslib.security_rng_forget()
assert oslib.PQCLEAN_randombytes(second,64)==0
assert bytes(first)!=bytes(second)
result['Windows_BCrypt_reinstantiate']='PASS'
(OUT/'crypto_results.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
