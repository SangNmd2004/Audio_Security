import argparse
from pathlib import Path
p=argparse.ArgumentParser(description='Compare complete hop captures; unequal lengths fail.')
p.add_argument('capture',type=Path); p.add_argument('reference',type=Path)
a=p.parse_args()
def read(path):
 values=[int(line.strip()) for line in path.read_text().splitlines() if line.strip()]
 if not values or any(not 0<=x<64 for x in values): raise ValueError(f'Invalid capture: {path}')
 return values
x,y=read(a.capture),read(a.reference)
if len(x)!=len(y): raise SystemExit(f'FAIL: unequal lengths {len(x)} / {len(y)}')
bad=[i for i,(v,w) in enumerate(zip(x,y)) if v!=w]
if bad: raise SystemExit(f'FAIL: {len(bad)} mismatches; first indices {bad[:10]}')
print(f'PASS: all {len(x)} hops match')
