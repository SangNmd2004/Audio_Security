"""Read SD files on the PC and check all samples against an independent model."""
from pathlib import Path
import argparse, json, re, wave, zlib
import numpy as np
from audio_reference import model_pcm

def load(path):
    with wave.open(str(path),'rb') as w:
        if w.getnchannels()!=1 or w.getsampwidth()!=2 or w.getcomptype()!='NONE':
            raise ValueError(f'{path}: expected PCM16 mono')
        frames=w.getnframes(); data=w.readframes(frames)
        if len(data)!=frames*2: raise ValueError(f'{path}: truncated PCM')
        return w.getframerate(),frames,data
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--input',required=True,type=Path)
    p.add_argument('--output',required=True,type=Path)
    p.add_argument('--baseline',type=Path,help='Optional SD baseline recorded after a separate fresh PL programming')
    p.add_argument('--log',type=Path,help='UART log containing SDLOOP_V1 COMPLETE')
    p.add_argument('--report',type=Path,default=Path('build/security/sd_board_verification.json'))
    args=p.parse_args()
    rate,n,source=load(args.input); out_rate,out_n,output=load(args.output)
    if (rate,n)!=(out_rate,out_n): raise ValueError('Frame count/sample rate changed')
    expected=model_pcm(np.frombuffer(source,dtype='<i2')).tobytes()
    if expected!=output:
        a=np.frombuffer(expected,dtype='<i2'); b=np.frombuffer(output,dtype='<i2')
        bad=np.flatnonzero(a!=b)
        raise ValueError(f'Audio differs from fresh-state codec/FIR reference: {len(bad)} samples; first={bad[:10].tolist()}')
    if args.baseline:
        if load(args.baseline)!=(out_rate,out_n,output): raise ValueError('Rekey output differs from SD baseline')
    rekeys=None
    if args.log:
        text=args.log.read_text(encoding='utf-8',errors='replace')
        records=re.findall(r'SDLOOP_V1 COMPLETE samples=(\d+) rate=(\d+) rekeys=(\d+) input_crc32=([0-9a-fA-F]+) output_crc32=([0-9a-fA-F]+) clips=(\d+) file=(\S+)',text)
        matches=[r for r in records if Path(r[6].replace('0:/','')).name.lower()==args.output.name.lower()]
        if not matches: raise ValueError('No matching successful SD completion in UART log')
        r=matches[-1]; rekeys=int(r[2])
        if (int(r[0]),int(r[1]))!=(n,rate) or int(r[3],16)!=zlib.crc32(source) or int(r[4],16)!=zlib.crc32(output):
            raise ValueError('UART counts/CRC do not match the actual SD files')
        if rekeys<1: raise ValueError('This run contains no rekey; use menu S on a sufficiently long input file')
    report={'status':'PASS' if rekeys is not None else 'AUDIO_MATCH_REKEY_UNCONFIRMED',
            'samples':n,'sample_rate':rate,'rekeys':rekeys,
            'model':'all PCM samples exactly match independent fresh-state codec/FIR model',
            'baseline_equal':bool(args.baseline),'output_crc32':f'{zlib.crc32(output):08x}'}
    args.report.parent.mkdir(parents=True,exist_ok=True)
    args.report.write_text(json.dumps(report,indent=2),encoding='utf-8')
    print(json.dumps(report,indent=2))
if __name__=='__main__': main()
