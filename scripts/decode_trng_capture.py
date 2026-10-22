"""Decode a saved UART menu9 log into 1 byte per RAW bit for 90B tools.
Reject partial/failed/simulated captures. Does not assess entropy itself.
Usage: python scripts/decode_trng_capture.py uart.txt raw_samples.bin
"""
import argparse, re
from pathlib import Path

def decode(text):
    match=re.search(r'TRNGRAW_V1 BEGIN (\d+)\s*\n(.*?)TRNGRAW_V1 END (PASS|FAIL) STATUS ([0-9a-fA-F]{8})',text,re.S)
    if not match: raise ValueError('Complete capture framing missing')
    expected=int(match[1]); status=int(match[4],16)
    if match[3]!='PASS' or status&12: raise ValueError('Fault/simulation/failed capture')
    words=match[2].split()
    if any(not re.fullmatch(r'[0-9a-fA-F]{8}',w) for w in words): raise ValueError('Malformed word')
    if len(words)*32!=expected: raise ValueError('Truncated or unexpected sample count')
    return bytes((int(w,16)>>i)&1 for w in words for i in range(31,-1,-1))

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('log',type=Path);p.add_argument('output',type=Path)
    args=p.parse_args(); data=decode(args.log.read_text());args.output.write_bytes(data)
    print(f'{len(data)} raw binary samples written to {args.output}')
