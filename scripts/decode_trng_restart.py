"""Decode first 1000 samples from each of 1000 independent source restarts.
Wire rows contain1024 bits; discard trailing24 bits separately for EVERY row.
Never split a continuous million-sample capture to simulate source restarts.
"""
import argparse,re
from pathlib import Path

def decode_restart(text):
    frame=re.search(r'TRNGRESTART_V1 BEGIN 1000 1000 CAPTURE_BITS 1024\s*\n(.*?)TRNGRESTART_V1 END (PASS|FAIL) ROWS (\d+)',text,re.S)
    if not frame or frame[2]!='PASS' or int(frame[3])!=1000:
        raise ValueError('Complete successful 1000-restart frame required')
    lines=[s.strip() for s in frame[1].splitlines() if s.strip()]
    output=bytearray();position=0
    for row in range(1000):
        if position>=len(lines) or lines[position]!=f'TRNGRESTART_V1 ROW {row}':
            raise ValueError(f'Missing/reordered row {row}')
        position+=1;words=lines[position:position+32]
        if len(words)!=32 or any(not re.fullmatch(r'[0-9a-fA-F]{8}',w) for w in words):
            raise ValueError(f'Malformed/incomplete row {row}')
        position+=32
        if position>=len(lines):raise ValueError('Missing row status')
        status=re.fullmatch(r'TRNGRESTART_V1 ROW_STATUS (\d+) ([0-9a-fA-F]{8})',lines[position])
        if not status or int(status[1])!=row:raise ValueError('Wrong row status index')
        value=int(status[2],16)
        if value&12 or not value&1:raise ValueError(f'Fault/simulation/startup failure at row {row}')
        bits=bytes((int(w,16)>>i)&1 for w in words for i in range(31,-1,-1))
        output.extend(bits[:1000]);position+=1
    if position!=len(lines):raise ValueError('Unexpected extra data in restart frame')
    return bytes(output)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('log',type=Path);p.add_argument('output',type=Path)
    a=p.parse_args()
    if a.output.exists():p.error('Output exists; choose another path')
    data=decode_restart(a.log.read_text());a.output.write_bytes(data)
    print(f'{len(data)} samples: 1000x1000 row-major source-restart matrix')
