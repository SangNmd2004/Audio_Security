import hashlib,json,subprocess
from pathlib import Path
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/priority_validation_20261119'
base=root/'build/security/rekey_sg_firmware_nominal'; build=json.loads((base/'build_info.json').read_text())
original=json.loads((root/'build/security/streaming_hardened_deploy_20261118_171742/manifest.json').read_text())
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(Path(build['elf']))==original['artifacts']['rekey_v3.elf']['sha256']
assert json.loads((out/'fault_wrapper_host/results.json').read_text())['status']=='HOST_WRAPPER_PASS'
objects=[]
for source in map(Path,build['sources']):
    obj=base/(('crypto_' if source.parent.name=='mlkem_src' else '')+source.stem+'.o')
    assert obj.is_file(); objects.append(obj)
gcc=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc.exe')
results=[]
for kind in range(6):
    dest=out/f'fault_bundle_{kind}'; dest.mkdir(exist_ok=False)
    obj=dest/'fault_wrap.o'; elf=dest/'rekey_v3.elf'
    subprocess.run([str(gcc),*build['flags'],'-Werror',f'-DPV_FAULT_KIND={kind}','-c',str(out/'fault_wrap.c'),'-o',str(obj)],check=True)
    wraps=['f_read','f_write','f_sync','f_close','sgx_stream_reap']
    command=[str(gcc),*build['flags'],'-Wl,-build-id=none','-specs=D:/VitisFinal/final1/src/Xilinx.spec','-Wl,-T,D:/VitisFinal/final1/src/lscript.ld','-L'+str(Path(build['bsp'])/'bsplib/lib'),'-o',str(elf),*map(str,objects),str(obj),*['-Wl,--wrap='+name for name in wraps],'-Wl,--start-group','-lxilffs','-lxil','-lgcc','-lc','-Wl,--end-group']
    subprocess.run(command,check=True)
    bundle=json.loads(json.dumps(original)); bundle['artifacts']['rekey_v3.elf']={'path':str(elf),'sha256':sha(elf)}
    bundle.update(status='DIAGNOSTIC_DRIVER_INJECTION',diagnostic_fault_kind=kind,diagnostic_scope='controlled driver-return injection on board; not physical media or DMA hardware failure',fault_wrapper_sha256=sha(out/'fault_wrap.c'))
    (dest/'manifest.json').write_text(json.dumps(bundle,indent=2),encoding='utf-8')
    results.append({'kind':kind,'manifest':str(dest/'manifest.json'),'elf_sha256':sha(elf)})
(out/'fault_builds.json').write_text(json.dumps({'status':'ARM_LINK_PASS','original_elf_unchanged':sha(Path(build['elf']))==original['artifacts']['rekey_v3.elf']['sha256'],'objects':{str(p):sha(p) for p in objects},'variants':results},indent=2),encoding='utf-8')
print('ARM_LINK_PASS: six isolated diagnostics; original ELF unchanged')
