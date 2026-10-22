"""Simulation reference only. Never pass production keys on a command line."""
import argparse
from pathlib import Path
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--test-key',required=True,help='32 hexadecimal characters: public simulation key')
p.add_argument('--session',required=True,help='16 hexadecimal characters')
p.add_argument('--epoch',type=int,choices=(0,1),required=True)
p.add_argument('--count',type=int,default=10000)
p.add_argument('--output',type=Path,default=Path('build/security/ref_hops_v2.txt'))
a=p.parse_args(); key=bytes.fromhex(a.test_key); session=bytes.fromhex(a.session)
if len(key)!=16 or len(session)!=8 or not 0<a.count<2**32: p.error('Invalid key/session/count')
a.output.parent.mkdir(parents=True,exist_ok=True)
enc=Cipher(algorithms.AES(key),modes.ECB()).encryptor()
with a.output.open('w') as f:
 for slot in range(a.count):
  block=b'\x80'+session+a.epoch.to_bytes(3,'big')+slot.to_bytes(4,'big')
  f.write(str(enc.update(block)[-1]&63)+'\n')
print(f'Generated {a.count} protocol v2 test hops: {a.output}')
