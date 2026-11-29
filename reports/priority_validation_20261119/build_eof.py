import hashlib,json,subprocess
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'; base=root/'build/security/rekey_sg_firmware_nominal'
build=json.loads((base/'build_info.json').read_text()); original=json.loads((root/'build/security/streaming_hardened_deploy_20261118_171742/manifest.json').read_text()); sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(Path(build['elf']))==original['artifacts']['rekey_v3.elf']['sha256']
assert json.loads((out/'input_selector_host/results.json').read_text())['status']=='HOST_SELECTOR_PASS'
objects=[base/(('crypto_' if p.parent.name=='mlkem_src' else '')+p.stem+'.o') for p in map(Path,build['sources'])]
gcc=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe'); results=[]
for fixture in json.loads((out/'staged_fixtures.json').read_text()):
    n=fixture['samples']; dest=out/f'eof_bundle_{n}'; dest.mkdir(exist_ok=True); obj=dest/'input_select.o'; elf=dest/'rekey_v3.elf'; assert not elf.exists() and not (dest/'manifest.json').exists()
    config=dest/'fixture_config.h'; config.write_text('#define PV_INPUT_PATH \"0:/'+fixture['card_name']+'\"\n'.replace('\\\"','\"'),encoding='ascii')
    subprocess.run([str(gcc),*build['flags'],'-Werror','-include',str(config),'-c',str(out/'input_select.c'),'-o',str(obj)],check=True)
    subprocess.run([str(gcc),*build['flags'],'-Wl,-build-id=none','-specs=D:/VitisFinal/final1/src/Xilinx.spec','-Wl,-T,D:/VitisFinal/final1/src/lscript.ld','-L'+str(Path(build['bsp'])/'bsplib/lib'),'-o',str(elf),*map(str,objects),str(obj),'-Wl,--wrap=f_open','-Wl,--start-group','-lxilffs','-lxil','-lgcc','-lc','-Wl,--end-group'],check=True)
    bundle=json.loads(json.dumps(original));bundle['artifacts']['rekey_v3.elf']={'path':str(elf),'sha256':sha(elf)}
    bundle.update(status='DIAGNOSTIC_INPUT_PATH_ONLY',diagnostic_input_path='0:/'+fixture['card_name'],diagnostic_input_sha256=fixture['sha256'],input_selector_sha256=sha(out/'input_select.c'))
    (dest/'manifest.json').write_text(json.dumps(bundle,indent=2),encoding='utf-8')
    results.append({'samples':n,'input':fixture['local'],'card_name':fixture['card_name'],'manifest':str(dest/'manifest.json'),'elf_sha256':sha(elf)})
(out/'eof_builds.json').write_text(json.dumps({'status':'ARM_LINK_PASS','variants':results},indent=2),encoding='utf-8')
print('ARM_LINK_PASS: nine input-path-only variants; production source/ELF unchanged')
