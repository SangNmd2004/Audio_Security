"""No compilation: UART decoder and independently calculated health cutoffs."""
import importlib.util, math
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location('capture',ROOT/'scripts/decode_trng_capture.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
log='TRNGRAW_V1 BEGIN 32\n80000001\nTRNGRAW_V1 END PASS STATUS 00000013\n'
assert m.decode(log)==bytes([1]+[0]*30+[1])
for bad in [log.replace('PASS','FAIL'),log.replace('00000013','0000001b'),log.replace('32\n','64\n'),log.replace('80000001','ZZ000001')]:
    try: m.decode(bad)
    except ValueError: pass
    else: raise AssertionError('Bad capture accepted')
# APT reference sample is included; remaining W-1 observations are binomial.
W=1024;p=2**-.5
def tail(c):
    return sum(math.exp(math.lgamma(W)-math.lgamma(k+1)-math.lgamma(W-k)+k*math.log(p)+(W-1-k)*math.log1p(-p)) for k in range(c-1,W))
assert tail(793)<=2**-20<tail(792)
assert 1+math.ceil(20/.5)==41
print('TRNG_CAPTURE_PASS; RCT=41, APT=793/W1024. Assumption H>=0.5 still requires board evidence.')
