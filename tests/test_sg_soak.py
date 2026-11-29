"""Variable-length SG replay and cleanup stress using the real driver/scheduler."""
from pathlib import Path
import json
import shutil
import subprocess
import tempfile
from test_rekey_sg_dma import harness

ROOT = Path(__file__).resolve().parents[1]


def stress_harness():
    source = harness().replace(
        'static uint32_t regs[2][16],bytes;',
        'static unsigned test_blocks=305,test_spacing=3000,closed;\n'
        'static uint32_t regs[2][16],bytes;')
    source = source.replace('305*SG_', 'test_blocks*SG_')
    source = source.replace('fault==6?40000:800000',
                            '(uint64_t)test_blocks*(fault==6?10:test_spacing)')
    source = source.replace('fault==6?10:3000', 'fault==6?10:test_spacing')
    source = source.replace('int sgx_close(void){', 'int sgx_close(void){closed++;')
    source = source.replace('return fault==10?-1:0;',
                            'return fault==10||(fault==11&&p->id>=5)?-1:0;')
    source = source.replace('int sgx_reap(unsigned ch,sg_ledger *s){',
                            'int sgx_reap(unsigned ch,sg_ledger *s){'
                            'if(fault==12&&ch==1)return 0;')
    source = source.replace('fault=argc>1?atoi(argv[1]):0;keys.valid=1;',
                            'fault=argc>1?atoi(argv[1]):0;'
                            'test_blocks=argc>2?(unsigned)atoi(argv[2]):305;'
                            'test_spacing=argc>3?(unsigned)atoi(argv[3]):3000;'
                            'keys.valid=1;')
    source = source.replace('if(fault && fault!=7)assert(r!=0);',
                            'if(argc>4?atoi(argv[4]):(fault&&fault!=7))assert(r!=0);')
    anchor = '\n return 0;}\n'
    assert source.endswith(anchor), 'Main harness changed; cleanup checks were not inserted'
    return source[:-len(anchor)] + (
        '\n assert(closed);if(r)assert(h.failed&&!h.ready&&'
        '!(regs[0][1]&1)&&!(regs[1][1]&1));return 0;}\n')


def main():
    # 1/4/5 BDs straddle first ring reuse; 512 reaches the DDR replay limit.
    cases = [(7, n, 3000, 0) for n in (1, 4, 5, 65, 305, 512)]
    cases += [(0, n, 3000, 1) for n in (1, 4, 5, 65)]
    cases += [(0, 65, 10000, 0), (0, 512, 3000, 0)]
    cases += [(fault, 305, 3000, 1) for fault in range(1, 13) if fault != 7]
    cases += [(7, 65, 1000000, 1)]  # 30-second replay timeout.
    cases += [(0 if i % 2 else 7, 305, 3000, 0) for i in range(24)]
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder)
        (path/'test.c').write_text(stress_harness())
        stubs = {
            'xil_io.h': '#include <stdint.h>\nuint32_t Xil_In32(uintptr_t);void Xil_Out32(uintptr_t,uint32_t);\n',
            'xtime_l.h': '#include <stdint.h>\ntypedef uint64_t XTime;\n#define COUNTS_PER_SECOND 1000000u\nvoid XTime_GetTime(XTime*);\n',
            'sleep.h': 'void usleep(unsigned);\n',
        }
        for name, text in stubs.items():
            (path/name).write_text(text)
        exe = path/'stress.exe'
        subprocess.run([shutil.which('gcc'), '-O2', '-Wall', '-Wextra', '-Werror',
                        '-Wno-misleading-indentation', '-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'), '-I'+str(path),
                        *[str(ROOT/'firmware/src'/n) for n in ('rekey_sg_dma.c', 'sg_ownership.c',
                                               'rekey_async.c', 'rekey_v3_hw.c')],
                        str(path/'test.c'), '-o', str(exe)], check=True)
        for case in cases:
            result = subprocess.run([str(exe), *map(str, case)], capture_output=True,
                                    text=True, timeout=15)
            assert result.returncode == 0, (case, result.stdout, result.stderr)
            if case[-1]:
                assert 'SGRAM_V1 FAIL' in result.stdout, case
    report = dict(status='HOST_SG_SOAK_PASS', board=False, cases=len(cases),
                  block_counts=[1, 4, 5, 65, 305, 512], repeated_sessions=24,
                  cleanup='close called; failures disable hardware session and both crypto engines')
    out = ROOT/'build/security/sg_soak_20261020/host_stress.json'
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(report, indent=2)+'\n')
    print(f'PASS: {len(cases)} SG stress cases; 1..512 BDs, early EOF, faults, timeout, cleanup')


if __name__ == '__main__':
    main()
