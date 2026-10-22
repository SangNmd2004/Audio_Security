"""Transport and descriptive raw-sample checks, NOT a 90B entropy assessment."""
from pathlib import Path
import argparse,collections,hashlib,json,math
from decode_trng_capture import decode

def inspect(log,raw):
    text=log.read_text(encoding='ascii');data=raw.read_bytes()
    assert decode(text)==data, 'UART decoded data differs from binary samples'
    assert len(data)==1000000 and set(data)<={0,1}, 'Invalid sample count/alphabet'
    ones=sum(data);n=len(data);max_run=1;run=1
    for i in range(1,n):
        run=run+1 if data[i]==data[i-1] else 1
        max_run=max(max_run,run)
    apt=[]
    for offset in range(0,n-1023,1024):
        block=data[offset:offset+1024];apt.append(block.count(block[0]))
    counts=[sum(data[i:i+10000]) for i in range(0,n,10000)]
    correlations={}
    for lag in [1,2,8,32,64,256]:
        m=n-lag;a=data[:-lag];b=data[lag:]
        ma=sum(a)/m;mb=sum(b)/m
        cov=sum(x*y for x,y in zip(a,b))/m-ma*mb
        denom=math.sqrt(ma*(1-ma)*mb*(1-mb))
        correlations[str(lag)]=cov/denom if denom else None
    words=collections.Counter(bytes(data[i:i+32]) for i in range(0,n,32))
    return {'samples':n,'words':n//32,'transport_matches':True,
            'raw_sha256':hashlib.sha256(data).hexdigest(),
            'uart_sha256':hashlib.sha256(log.read_bytes()).hexdigest(),
            'zeros':n-ones,'ones':ones,'fraction_ones':ones/n,
            'max_run':max_run,'rct_cutoff':41,
            'apt_full_windows':len(apt),'apt_max_reference_matches':max(apt),'apt_cutoff':793,
            'block_10000_ones_min':min(counts),'block_10000_ones_max':max(counts),
            'pearson_bit_lag_correlations':correlations,
            'distinct_32bit_words':len(words),'duplicate_32bit_word_occurrences':sum(c-1 for c in words.values()),
            'assessment_status':'DESCRIPTIVE_ONLY_NOT_SP800_90B_VALIDATED',
            'limits':['Startup/discarded samples are absent from capture.',
                      'No official non-IID min-entropy estimator or restart assessment run.',
                      'RCT/APT recomputation is on captured samples only; no source entropy credit established.']}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--log',type=Path,default=Path('uart_com3.txt'))
    p.add_argument('--raw',type=Path,default=Path('raw_samples.bin'))
    p.add_argument('--output',type=Path,default=Path('docs/TRNG_CAPTURE_INITIAL_RESULTS.json'))
    args=p.parse_args();report=inspect(args.log,args.raw)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
