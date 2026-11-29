"""Independent sample/phase validation of simultaneous physical ILA records."""
import csv,math
from pathlib import Path
import numpy as np
from test_paired import phase


def verify(path,name_a,name_b,mode,count=4096):
    assert mode in ['sweep','dense']
    with Path(path).open(encoding='utf-8-sig',newline='') as f:rows=list(csv.reader(f))
    def col(row,name):
        return next((row.index(n) for n in [name,name+'[63:0]'] if n in row),None)
    h=next((i for i,r in enumerate(rows) if col(r,name_a) is not None and col(r,name_b) is not None),None)
    if h is None:raise ValueError('Actual paired probes missing from CSV')
    ca,cb=col(rows[h],name_a),col(rows[h],name_b);base_a=base_b=16;pairs=[]
    for row in rows[h+1:]:
        if not row or not any(v.strip() for v in row):continue
        if row[0].lower().startswith('radix'):
            bases={'HEX':16,'UNSIGNED':10,'SIGNED':10,'BINARY':2,'BIN':2}
            base_a=bases[row[ca].strip().upper()];base_b=bases[row[cb].strip().upper()];continue
        pairs.append((int(row[ca].replace('_',''),base_a),int(row[cb].replace('_',''),base_b)))
    assert len(pairs)==count,'Incomplete paired capture'
    data=np.array(pairs,dtype=np.uint64);a,b=data[:,0],data[:,1]
    n=((a>>np.uint64(21))&np.uint64(0xffffffff)).astype(np.int64)
    w=((a>>np.uint64(11))&1023).astype(np.int64)
    assert np.all((a>>np.uint64(53))==1) and np.all(((a>>np.uint64(10))&1)==0)
    assert np.all((b>>np.uint64(46))==0) and np.all(((b>>np.uint64(44))&3)==3)
    assert np.all(w==np.where((n>>17)&1,(n>>6)&1023,73)),'TW metadata mismatch'
    expected_next=(n[:-1]+(32 if mode=='sweep' else 1))&0xffffffff
    if mode=='sweep':
        assert np.all(((n>>17)&1)==1) and np.all(n%32==15)
        expected_next=np.where((expected_next>>17)&1,expected_next,(expected_next+131072)&0xffffffff)
        assert len(set(w.tolist()))==1024,'Incomplete TW coverage'
    else:assert np.all(((n>>17)&1)==0) and np.all(w==73)
    assert np.all(n[1:]==expected_next),'Missing/repeated/unexpected cycle'
    p=phase(n);paper=(a&1023).astype(float)
    table=np.array([min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*i/1024))+.5))) for i in range(1024)])
    assert np.all(paper==table[p]),'Paper sample mismatch'
    actual=((b>>np.uint64(16))&np.uint64((1<<28)-1)).astype(np.int64)
    assert np.all(actual==(phase(n-7)<<18)),'DDS phase mismatch at simulation-defined lag7'
    y=(b&4095).astype(np.int64);y=np.where(y>=2048,y-4096,y).astype(float)
    model=np.column_stack([np.sin(math.tau*phase(n-7)/1024),np.ones(len(n))])
    coef=np.linalg.lstsq(model,y,rcond=None)[0];error=float(np.sqrt(np.mean((y-model@coef)**2))/coef[0])
    assert 2040<coef[0]<2050 and abs(coef[1])<2 and error<.002,'DDS sine/gain mismatch'
    r={'status':'PAIRED_PHYSICAL_SAMPLES_PASS','mode':mode,'data_pairs':len(pairs),
       'TW_covered':len(set(w.tolist())),'paper_sample_mismatches':0,'DDS_phase_mismatches':0,
       'DDS_phase_lag_tags':7,'DDS_gain':float(coef[0]),'DDS_DC':float(coef[1]),
       'DDS_normalized_RMS_error':error,'first_cycle':int(n[0]),'last_cycle':int(n[-1])}
    if mode=='dense':
        def sfdr(v):
            s=np.abs(np.fft.rfft(v-v.mean()));carrier=count*73//1024
            assert np.argmax(s[1:])+1==carrier,'Wrong FFT tone'
            peak=s[carrier];s[[0,carrier]]=0
            return float(20*np.log10(peak/max(s)))
        r.update(FFT_samples=count,paper_digital_SFDR_dBc=sfdr(paper),DDS_digital_SFDR_dBc=sfdr(y))
    return r
