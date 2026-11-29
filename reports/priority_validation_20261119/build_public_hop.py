import hashlib,json,subprocess
from pathlib import Path
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119';base=root/'build/security/rekey_sg_firmware_nominal';build=json.loads((base/'build_info.json').read_text())
assert json.loads((out/'v3_hop_checker_tests.json').read_text())['status']=='HOST_CHECKER_PASS'
dest=out/'public_hop_firmware';dest.mkdir(exist_ok=False)
gcc=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe');obj=dest/'public_hop_main.o';elf=dest/'public_hop.elf'
subprocess.run([str(gcc),*build['flags'],'-Werror','-c',str(out/'public_hop_main.c'),'-o',str(obj)],check=True)
objects=[base/(('crypto_' if p.parent.name=='mlkem_src' else '')+p.stem+'.o') for p in map(Path,build['sources']) if p.name!='rekey_v3_main.c']
subprocess.run([str(gcc),*build['flags'],'-Wl,-build-id=none','-specs=D:/VitisFinal/final1/src/Xilinx.spec','-Wl,-T,D:/VitisFinal/final1/src/lscript.ld','-L'+str(Path(build['bsp'])/'bsplib/lib'),'-o',str(elf),*map(str,objects),str(obj),'-Wl,--start-group','-lxilffs','-lxil','-lgcc','-lc','-Wl,--end-group'],check=True)
(dest/'build_info.json').write_text(json.dumps({'status':'ARM_BUILD_PASS','public_fixture':True,'KEM_calls':0,'public_master_hex':bytes(range(0xa0,0xc0)).hex(),'session_source':'fresh board RNG; publicly printed; nominal condition only','elf':str(elf),'sha256':hashlib.sha256(elf.read_bytes()).hexdigest(),'board':False},indent=2),encoding='utf-8')
print('PUBLIC_HOP_ARM_BUILD_PASS; not yet a physical hopping result')
