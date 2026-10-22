"""Deterministic format tests only; these samples are NOT board entropy."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from decode_trng_restart import decode_restart
from run_nist_assessment import compare_reference
parts=['TRNGRESTART_V1 BEGIN 1000 1000 CAPTURE_BITS 1024']
for row in range(1000):
    parts.append(f'TRNGRESTART_V1 ROW {row}')
    parts.extend(['80000001']*32)
    parts.append(f'TRNGRESTART_V1 ROW_STATUS {row} 00000011')
parts.append('TRNGRESTART_V1 END PASS ROWS 1000')
text='\n'.join(parts);data=decode_restart(text)
assert len(data)==1000000
pattern=bytes([1]+[0]*30+[1])*32
assert data==pattern[:1000]*1000
for bad in [text.replace('END PASS','END FAIL'),text.replace('ROW 7\n','ROW 6\n'),
            text.replace('ROW_STATUS 9 00000011','ROW_STATUS 9 00000019'),text.replace('80000001\n','',1)]:
    try:decode_restart(bad)
    except ValueError:pass
    else:raise AssertionError('Bad restart accepted')
ref='Literal test Estimate: probability = 0.8\nAssessed min entropy = 0.9\n'
assert compare_reference(ref,ref)==0
try:compare_reference(ref.replace('0.8','0.7'),ref)
except ValueError:pass
else:raise AssertionError('Selftest mismatch accepted')
print('TRNG_RESTART_FORMAT_PASS; row boundary trimming, fault/reorder/truncation rejection; NIST reference comparator PASS.')
