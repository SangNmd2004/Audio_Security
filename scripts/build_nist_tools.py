"""USER-RUN build of host NIST tools; does not build firmware or FPGA.
Requires MSYS2 MINGW64 GCC, cmake, mingw32-make, jsoncpp and existing libraries.
Official upstream sources stay untouched; all generated files go to build/.
"""
import argparse,os,subprocess,shutil,json,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def main():
    p=argparse.ArgumentParser();p.add_argument('--prefix',type=Path,default=Path('C:/msys64/mingw64'))
    a=p.parse_args();prefix=a.prefix;bindir=prefix/'bin'
    required=['g++.exe','gcc.exe','cmake.exe','mingw32-make.exe']
    missing=[str(bindir/n) for n in required if not (bindir/n).exists()]
    if not (prefix/'include/json/json.h').exists():missing.append('jsoncpp headers')
    if missing:raise SystemExit('Missing: '+', '.join(missing)+'; follow docs/TRNG_NIST_NEXT_STEPS.md')
    env=os.environ.copy();env['PATH']=str(bindir)+os.pathsep+env.get('PATH','')
    out=ROOT/'build/security/nist';out.mkdir(parents=True,exist_ok=True)
    libbuild=out/'divsufsort_build';install=out/'deps'
    def run(argv):subprocess.run([str(v) for v in argv],env=env,check=True)
    run([bindir/'cmake.exe','-S',ROOT/'third_party/libdivsufsort','-B',libbuild,
         '-G','MinGW Makefiles','-DCMAKE_BUILD_TYPE=Release','-DCMAKE_POLICY_VERSION_MINIMUM=3.5','-DBUILD_SHARED_LIBS=OFF',
         '-DBUILD_DIVSUFSORT64=ON','-DBUILD_EXAMPLES=OFF','-DCMAKE_INSTALL_PREFIX='+str(install)])
    run([bindir/'cmake.exe','--build',libbuild,'--parallel','1'])
    run([bindir/'cmake.exe','--install',libbuild])
    upstream_cpp=ROOT/'third_party/nist_entropy/cpp'
    cpp=out/'windows_source'
    shutil.copytree(upstream_cpp,cpp,dirs_exist_ok=True)
    # Windows portability adaptation, 2026-10-14. Preserve official source
    # untouched. Only the Monte-Carlo host PRNG seed backend changes; no
    # estimators, sanity cutoffs, source samples or health thresholds change.
    util=cpp/'shared/utils.h';text=util.read_text()
    start=text.index('void seed(uint64_t *xoshiro256starstarState){')
    end=text.index('/*Return an integer in the range',start)
    original=text[start:end]
    replacement='''#ifdef _WIN32
void seed(uint64_t *xoshiro256starstarState) {
    if (BCryptGenRandom(NULL, reinterpret_cast<PUCHAR>(xoshiro256starstarState),
                       4*sizeof(uint64_t), BCRYPT_USE_SYSTEM_PREFERRED_RNG) != 0) {
        fprintf(stderr, "Windows system RNG failed for NIST simulation seed\\n");
        exit(-1);
    }
}
#else
'''+original+'#endif\n\n'
    text=text[:start]+replacement+text[end:]
    text='''// Windows host-seed adaptation, 2026-10-14; NIST upstream retained separately.
#ifdef _WIN32
#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <bcrypt.h>
#endif
'''+text
    util.write_text(text)
    for name in ['non_iid','restart','conditioning']:
        run([bindir/'g++.exe','-std=c++11','-fopenmp','-O2','-ffloat-store',
             '-I'+str(install/'include'),'-I'+str(prefix/'include'),
             cpp/(name+'_main.cpp'),'-L'+str(install/'lib'),'-L'+str(prefix/'lib'),
             '-o',out/('ea_'+name+'.exe'),'-lbz2','-lpthread','-ldivsufsort',
             '-ldivsufsort64','-ljsoncpp','-lcrypto','-lbcrypt',*(['-lmpfr','-lgmp'] if name=='conditioning' else [])])
    (out/'build_info.json').write_text(json.dumps({'host':'Windows MinGW64; upstream mainly tested on GCC/Linux',
        'upstream':json.loads((ROOT/'third_party/nist_entropy/UPSTREAM.json').read_text()),
        'executables':{v.name:hashlib.sha256(v.read_bytes()).hexdigest() for v in out.glob('ea_*.exe')},
        'windows_adaptation':'Host simulation seed uses BCryptGenRandom instead of /dev/urandom; estimators unchanged.',
        'adapted_utils_sha256':hashlib.sha256(util.read_bytes()).hexdigest(),
        'selftest':'NOT_RUN; run scripts/run_nist_assessment.py'},indent=2)+'\n')
    print('NIST_TOOLS_BUILT. Must pass upstream reference self-tests before trusting results.')
if __name__=='__main__':main()
