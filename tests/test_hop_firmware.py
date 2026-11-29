from pathlib import Path
import json,subprocess
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'build/security/hop_firmware_tests';OUT.mkdir(parents=True,exist_ok=True)
exe=OUT/'hop_firmware_test.exe'
subprocess.run(['gcc','-std=c11','-Wall','-Wextra','-Werror','-O2','-I'+str(ROOT/'tests/hop_stubs'),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
               str(ROOT/'tests/hop_firmware_mock.c'),'-o',str(exe)],check=True)
for mode in range(6):
    p=subprocess.run([str(exe),str(mode)],text=True,capture_output=True,check=True)
    assert 'HOP_FIRMWARE_PASS' in p.stdout
    (OUT/f'mode_{mode}.log').write_text(p.stdout)
(OUT/'results.json').write_text(json.dumps({'status':'PASS','cases':6,'scope':'actual diagnostic C against host MMIO stubs'},indent=2))
print('HOP_FIRMWARE_PASS: six modes, complete public test keys/session, DMA held idle')
