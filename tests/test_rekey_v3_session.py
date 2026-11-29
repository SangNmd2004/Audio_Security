"""Host KDF/state tests with deterministic TEST secrets; never a production RNG."""
import ctypes as C
import _ctypes
import hashlib
import hmac
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/security/rekey_v3_session_tests'
U8 = C.c_uint8


class Session(C.Structure):
    _fields_ = [('master', U8*32), ('session', U8*8), ('enc', U8*16), ('hop', U8*16),
                ('next_enc', U8*16), ('next_hop', U8*16), ('epoch', C.c_uint32),
                ('next_epoch', C.c_uint32), ('direction', U8), ('valid', U8), ('pending', U8)]


def ref(ss, session, epoch, direction, role):
    prk = hmac.new(b'PQFHSS/v3/session', ss, hashlib.sha256).digest()
    info = b'PQFHSS/v3/' + role + bytes([direction]) + session + epoch.to_bytes(4, 'big')
    return hmac.new(prk, info+b'\x01', hashlib.sha256).digest()[:16]


def main():
    cc = shutil.which('gcc')
    if not cc:
        raise SystemExit('Host GCC required')
    if not (ROOT/'firmware/src/rekey_v3_session.c').exists():
        raise SystemExit('FAIL: V3 session manager missing')
    OUT.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=OUT, ignore_cleanup_errors=True) as folder:
        tmp = Path(folder)
        # Use the existing validated crypto DLL without inspecting mlkem_src.
        crypto = ROOT/'build/security/security_test.dll'
        if not crypto.exists():
            raise SystemExit('Build the existing security crypto host tests first')
        shim = tmp/'shim.c'
        shim.write_text('''
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <windows.h>
static unsigned calls, fail_at;
typedef int (*hkdf_fn)(uint8_t *,size_t,const uint8_t *,size_t,
                      const uint8_t *,size_t,const uint8_t *,size_t);
typedef void (*wipe_fn)(void *,size_t);
static hkdf_fn actual_hkdf;
static wipe_fn actual_wipe;
int attach(const char *path) {
    HMODULE dll=LoadLibraryA(path);
    union {FARPROC raw;hkdf_fn hkdf;wipe_fn wipe;} symbol;
    if (!dll) return -1;
    symbol.raw=GetProcAddress(dll,"security_hkdf"); actual_hkdf=symbol.hkdf;
    symbol.raw=GetProcAddress(dll,"security_zero"); actual_wipe=symbol.wipe;
    return actual_hkdf && actual_wipe ? 0 : -1;
}
void security_zero(void *p,size_t n) {actual_wipe(p,n);}
void inject(unsigned n) {calls=0;fail_at=n;}
unsigned call_count(void) {return calls;}
int security_hkdf(uint8_t *o,size_t n,const uint8_t *s,size_t ns,
                  const uint8_t *a,size_t na,const uint8_t *i,size_t ni) {
    if (++calls==fail_at) {memset(o,0xa5,n);return -1;}
    return actual_hkdf(o,n,s,ns,a,na,i,ni);
}
''', encoding='ascii')
        dll = tmp/'session.dll'
        subprocess.run([cc, '-shared', '-O2', '-Wall', '-Wextra', '-Werror', '-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
                        str(ROOT/'firmware/src/rekey_v3_session.c'), str(shim), '-o', str(dll)], check=True)
        lib = C.CDLL(str(dll))
        lib.attach.argtypes=[C.c_char_p]
        assert lib.attach(str(crypto).encode())==0
        lib.rv3_session_begin.argtypes = [C.POINTER(Session), C.c_void_p, C.c_void_p, U8]
        lib.rv3_session_prepare.argtypes = [C.POINTER(Session)]
        lib.rv3_session_activate.argtypes = [C.POINTER(Session), C.c_uint32]
        lib.rv3_session_clear.argtypes = [C.POINTER(Session)]
        ss = bytes(range(32)); sid = bytes.fromhex('0123456789abcdef')
        s = Session(); lib.inject(0)
        assert lib.rv3_session_begin(C.byref(s), ss, sid, 0)==0
        assert s.valid and s.epoch==1 and not s.pending
        assert bytes(s.enc)==ref(ss,sid,1,0,b'COMSEC')
        assert bytes(s.hop)==ref(ss,sid,1,0,b'TRANSEC') and bytes(s.enc)!=bytes(s.hop)
        saved = bytes(s)
        assert lib.rv3_session_begin(C.byref(s),ss,sid,0)!=0 and bytes(s)==saved
        for epoch in range(2,12):
            active=(bytes(s.enc),bytes(s.hop),s.epoch)
            assert lib.rv3_session_prepare(C.byref(s))==0 and s.pending
            assert (bytes(s.enc),bytes(s.hop),s.epoch)==active
            assert bytes(s.next_enc)==ref(ss,sid,epoch,0,b'COMSEC')
            assert bytes(s.next_hop)==ref(ss,sid,epoch,0,b'TRANSEC')
            saved=bytes(s)
            assert lib.rv3_session_prepare(C.byref(s))!=0 and bytes(s)==saved
            assert lib.rv3_session_activate(C.byref(s),epoch+1)!=0 and bytes(s)==saved
            assert lib.rv3_session_activate(C.byref(s),epoch)==0
            assert s.epoch==epoch and not s.pending and not any(s.next_enc) and not any(s.next_hop)
        assert lib.call_count()==22
        for failed_call in (1,2):
            lib.inject(failed_call); saved=bytes(s)
            assert lib.rv3_session_prepare(C.byref(s))!=0 and bytes(s)==saved
            f=Session();lib.inject(failed_call)
            assert lib.rv3_session_begin(C.byref(f),ss,sid,0)!=0 and not any(bytes(f))
        lib.inject(0)
        for direction in (0,1):
            for identity in (sid, bytes.fromhex('fedcba9876543210')):
                other=Session()
                assert lib.rv3_session_begin(C.byref(other),ss,identity,direction)==0
                assert bytes(other.enc)==ref(ss,identity,1,direction,b'COMSEC')
                assert bytes(other.hop)==ref(ss,identity,1,direction,b'TRANSEC')
        s.epoch=0xffffffff;saved=bytes(s)
        assert lib.rv3_session_prepare(C.byref(s))!=0 and bytes(s)==saved
        lib.rv3_session_clear(C.byref(s)); assert not any(bytes(s))
        assert lib.rv3_session_prepare(C.byref(s))!=0
        assert lib.rv3_session_begin(C.byref(s),ss,b'\0'*8,0)!=0 and not any(bytes(s))
        assert lib.rv3_session_begin(C.byref(s),ss,sid,2)!=0 and not any(bytes(s))
        assert lib.rv3_session_begin(None,ss,sid,0)!=0
        assert lib.rv3_session_begin(C.byref(s),None,sid,0)!=0
        assert lib.rv3_session_prepare(None)!=0 and lib.rv3_session_activate(None,1)!=0
        lib.rv3_session_clear(None)
        _ctypes.FreeLibrary(lib._handle)
    report=dict(status='HOST_PASS',reference='independent Python HMAC/HKDF',
                epochs_checked=11,roles=2,faults='HKDF first/second calls',board_verified=False)
    (OUT/'results.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
    print('PASS: V3 HKDF labels/context, 11 epochs, staging, failure, overflow and key wipe')


if __name__=='__main__':main()
