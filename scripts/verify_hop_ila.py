"""Check passive ILA event records from the public-key diagnostic ELF."""
from pathlib import Path
import argparse,csv,hashlib,json,re
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
from ila_csv import read_number
MODES={1:(10000000,30000000,2000000),2:(30000000,60000000,125000),
       3:(60000000,90000000,1000000),4:(10000000,90000000,20000),
       7:(10000000,90000000,2600),8:(20000000,80000000,125000)}
KEY=bytes.fromhex('000102030405060708090a0b0c0d0e0f')
SESSION=bytes.fromhex('0123456789abcdef')
def load_csv(path,magic,count):
    with path.open(encoding='utf-8-sig',newline='') as f: rows=list(csv.reader(f))
    header_index=None; column=None; event_column=None
    for i,row in enumerate(rows):
        candidates=[j for j,v in enumerate(row) if re.search(r'(?:src_record|dst_record|probe0)(?:\[|$)',v,re.I)]
        if len(candidates)==1:
            header_index=i;column=candidates[0]
            events=[j for j,v in enumerate(row) if re.search(r'(?:src_event|dst_event|probe1)(?:\[|$)',v,re.I)]
            if len(events)==1: event_column=events[0]
            break
    if header_index is None: raise ValueError(f'{path}: cannot locate the 128-bit record probe in CSV header')
    records=[];radices=[]
    for row in rows[header_index+1:]:
        if not row or not any(v.strip() for v in row): continue
        if row[0].strip().lower().startswith('radix'): radices=row;continue
        if len(row)<=column: raise ValueError(f'{path}: incomplete CSV row')
        value=row[column].strip().replace('_','')
        try: word=read_number(value,column,radices)
        except ValueError: raise ValueError(f'{path}: non-hex/unknown record {value!r}; export probe as HEX') from None
        if word>>96!=magic: raise ValueError(f'{path}: record magic {word>>96:08x}; wrong probe or DDS did not accept FTW')
        if event_column is not None and read_number(row[event_column],event_column,radices)!=1:
            raise ValueError(f'{path}: non-event sample; enable BASIC capture qualification')
        records.append(((word>>64)&0xffffffff,(word>>32)&0xffffffff,word&0xffffffff))
    if len(records)!=count: raise ValueError(f'{path}: expected {count} complete events, got {len(records)}')
    if [v[0] for v in records]!=list(range(count)):
        raise ValueError(f'{path}: skipped/duplicated events or capture did not start at event0; reprogram PL and arm before G')
    return records
def verify(src,dst,mode,count=1024):
    a=load_csv(src,0x48535231,count);b=load_csv(dst,0x48445231,count)
    lo,hi,dwell=MODES[mode];start=lo*(1<<28)//200000000;stop=hi*(1<<28)//200000000
    step=(stop-start)//63;period=(dwell+9)//10
    enc=Cipher(algorithms.AES(KEY),modes.ECB()).encryptor()
    reference=[]
    for slot in range(count):
        reference.append(enc.update(b'\x80'+SESSION+(1).to_bytes(3,'big')+slot.to_bytes(4,'big'))[-1]&63)
    if [r[2] for r in a]!=reference: raise ValueError('PRF differs from independent AES reference')
    if [r[2] for r in b]!=[start+step*h for h in reference]: raise ValueError('CDC/FTW mismatch at DDS phase input')
    src_ticks=[(a[i][1]-a[i-1][1])&0xffffffff for i in range(1,count)]
    dst_ticks=[(b[i][1]-b[i-1][1])&0xffffffff for i in range(1,count)]
    if any(t!=period+1 for t in src_ticks): raise ValueError(f'PRF period differs: expected {period+1} source clocks; range {min(src_ticks)}..{max(src_ticks)}')
    if any(abs(t-10*(period+1))>2 for t in dst_ticks): raise ValueError('DDS update dwell outside expected CDC +/-2 destination clocks')
    skew=[((d[1]-b[0][1])&0xffffffff)-10*((s[1]-a[0][1])&0xffffffff) for s,d in zip(a,b)]
    if any(abs(v)>2 for v in skew): raise ValueError('Source/destination events drift; wrong clock ratio, event loss or mismatched captures')
    channels=len(set(reference))
    if count>=1024 and channels!=64: raise ValueError('Capture did not cover all 64 expected channels')
    return {'status':'PASS','mode':mode,'events':count,'channels_seen':channels,
        'PRF_reference':'AES-128 ECB, public diagnostic key, epoch1, session0123456789abcdef',
        'ftw_start':start,'ftw_step':step,'ftw_last_channel':start+63*step,
        'nominal_IF_Hz':[lo,hi],'source_period_cycles':period+1,
        'measured_DDS_period_cycles_range':[min(dst_ticks),max(dst_ticks)],
        'cycle_derived_hops_per_second':20000000/(period+1),
        'max_relative_CDC_skew_cycles':max(map(abs,skew)),
        'scope':'PRF, CDC and FTW accepted at DDS phase input; no DAC/LO/RF measurement'}
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--src',type=Path);p.add_argument('--dst',type=Path)
    p.add_argument('--capture-dir',type=Path,help='Folder containing src.csv and dst.csv')
    p.add_argument('--mode',required=True,type=int,choices=MODES)
    p.add_argument('--expected',type=int,default=1024)
    p.add_argument('--report',type=Path)
    args=p.parse_args()
    if not 32<=args.expected<=1024: p.error('Expected count must be 32..1024')
    if args.capture_dir:
        if args.src or args.dst:p.error('Use --capture-dir OR --src/--dst')
        args.src=args.capture_dir/'src.csv';args.dst=args.capture_dir/'dst.csv'
    elif not args.src or not args.dst:p.error('Provide --capture-dir or both --src and --dst')
    if args.report is None:args.report=args.src.parent/'hop_verification.json'
    report=verify(args.src,args.dst,args.mode,args.expected)
    report['capture_sha256']={str(f):hashlib.sha256(f.read_bytes()).hexdigest() for f in [args.src,args.dst]}
    args.report.parent.mkdir(parents=True,exist_ok=True)
    args.report.write_text(json.dumps(report,indent=2),encoding='utf-8');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
