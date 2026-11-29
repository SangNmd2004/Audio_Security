from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/'build/security'
paths=[ROOT/'firmware/src/vitis_main_custom_board.c',ROOT/'firmware/include/security_registers.h',ROOT/'board_config.h',ROOT/'api.h',
       ROOT/'mlkem_src/randombytes.c',ROOT/'mlkem_src/randombytes.h',ROOT/'mlkem_src/security_crypto.h',ROOT/'mlkem_src/kem.c']
paths += [ROOT/'project_3.srcs/sources_1/new'/n for n in ['aes_ccm_stream_wrapper.v','loopback_rx_wrapper.v','bpsk_mapper.v','key_expansion.v','prf_hopper_top.v']]
paths += [ROOT/'dac3171_constraints.xdc']
paths += [OUT/'security_v2.xsa',OUT/'firmware/final1_security_v2.elf',OUT/'crypto_results.json',OUT/'rtl/results.json']
paths += list((OUT/'vivado/security_v2.runs/impl_1').glob('*.bit'))
paths += list((ROOT/'mlkem_src').glob('*.c'))+list((ROOT/'mlkem_src').glob('*.h'))
def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
result={'files':{str(p.relative_to(ROOT)):digest(p) for p in paths if p.exists()},'missing':[str(p.relative_to(ROOT)) for p in paths if not p.exists()]}
for name in ['aes_ccm_stream_wrapper.v','loopback_rx_wrapper.v','bpsk_mapper.v','key_expansion.v','prf_hopper_top.v']:
 original=ROOT/'project_3.srcs/sources_1/new'/name
 copied=OUT/'vivado/security_v2.srcs/sources_1/new'/name
 if copied.exists() and digest(original)!=digest(copied): raise SystemExit(f'Source mismatch in build copy: {name}')
(OUT/'manifest.json').write_text(json.dumps(result,indent=2)+'\n')
print(f'Manifest: {len(result["files"])} files; missing: {result["missing"]}')
