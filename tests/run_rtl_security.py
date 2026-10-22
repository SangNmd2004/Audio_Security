from pathlib import Path
import subprocess, json
from cryptography.hazmat.primitives.ciphers.aead import AESCCM
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/'build/security/rtl'; OUT.mkdir(parents=True,exist_ok=True)
keys=[bytes(range(16)),bytes(range(16,32)),bytes(range(32,48)),bytes(range(48,64))]
sessions=[bytes.fromhex('0123456789abcdef'),bytes.fromhex('fedcba9876543210')]
payload=bytes.fromhex('0123456789abcdef0123456789abcdef')
frames=[]
for bank,seqs in [(0,range(16)),(1,range(3)),(1,[0x7fffffff])]:
 for seq in seqs:
  header=((seq<<1)|(1-bank)).to_bytes(4,'big')
  frame=header+AESCCM(keys[2*bank+1],tag_length=16).encrypt(sessions[bank]+header,payload,header)
  frames += [frame[i:i+4].hex() for i in range(0,36,4)]
(OUT/'frames.mem').write_text('\n'.join(frames)+'\n')
(OUT/'keys.mem').write_text('\n'.join(k.hex() for k in keys)+'\n')
(OUT/'sessions.mem').write_text('\n'.join(k.hex() for k in sessions)+'\n')
hops=[]
for bank in [0,1]:
 for slot in range(10000):
  block=b'\x80'+sessions[bank]+(1-bank).to_bytes(3,'big')+slot.to_bytes(4,'big')
  e=Cipher(algorithms.AES(keys[2*bank]),modes.ECB()).encryptor()
  hops.append(f'{e.update(block)[-1]&63:02x}')
(OUT/'hops.mem').write_text('\n'.join(hops)+'\n')
BIN=Path('D:/Xilinx/Vivado/2020.2/bin'); SRC=ROOT/'project_3.srcs/sources_1/new'
sources=['sbox.v','subbytes.v','shiftrows_1.v','mixcolumns_1.v','addroundkey.v','key_expansion.v','aes_top_en.v','aes_ccm_stream_wrapper.v','loopback_rx_wrapper.v','bpsk_mapper.v','ctr.v','prf_hopper_top.v']
def run(cmd,log):
 p=subprocess.run(cmd,cwd=OUT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 (OUT/log).write_text(p.stdout,encoding='utf-8')
 if p.returncode: print(p.stdout); raise SystemExit(p.returncode)
 return p.stdout
run([str(BIN/'xvlog.bat'),'--sv',str(BIN.parent/'data/verilog/src/glbl.v'),str(BIN.parent/'data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv'),*[str(SRC/s) for s in sources],str(ROOT/'tests/tb_security.sv')],'compile.log')
run([str(BIN/'xelab.bat'),'tb_security','glbl','-s','security_sim','-debug','typical'],'elaborate.log')
result=run([str(BIN/'xsim.bat'),'security_sim','-runall'],'simulation.log')
assert 'SECURITY_RTL_PASS' in result,result
assert 'Error:' not in result and 'Fatal:' not in result,result
(OUT/'results.json').write_text(json.dumps({'status':'PASS','reference':'cryptography AESCCM / AES ECB',
 'simulation_log':'simulation.log','testbench':'tests/tb_security.sv'},indent=2))
print(result)
