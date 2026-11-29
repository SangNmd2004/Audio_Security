"""Validate same-width physical samples against analytic phase and real-IP golden."""
import csv,math
from pathlib import Path
import numpy as np
from test_equal import phase,words


def verify(path,name_a,name_b,mode,golden,count=4096):
    assert mode in ['sweep','tone53','tone73','tone151'] and len(golden)==1024
    with Path(path).open(encoding='utf-8-sig',newline='') as f:rows=list(csv.reader(f))
    def col(row,name):return next((row.index(s) for s in [name,name+'[63:0]'] if s in row),None)
    h=next((i for i,r in enumerate(rows) if col(r,name_a) is not None and col(r,name_b) is not None),None)
    if h is None:raise ValueError('Actual paired probes absent')
    ca,cb=col(rows[h],name_a),col(rows[h],name_b);ba=bb=16;data=[]
    for row in rows[h+1:]:
        if not row or not any(s.strip() for s in row):continue
        if row[0].lower().startswith('radix'):
            bases={'HEX':16,'UNSIGNED':10,'SIGNED':10,'BINARY':2,'BIN':2}
            ba=bases[row[ca].strip().upper()];bb=bases[row[cb].strip().upper()];continue
        data.append((int(row[ca].replace('_',''),ba),int(row[cb].replace('_',''),bb)))
    assert len(data)==count,'Incomplete acquisition'
    data=np.array(data,dtype=np.uint64);a,b=data[:,0],data[:,1]
    n=((a>>np.uint64(21))&np.uint64(0xffffffff)).astype(np.int64);w=words(n)
    assert np.all((a>>np.uint64(53))==1) and np.all(((a>>np.uint64(10))&1)==0)
    assert np.all(((a>>np.uint64(11))&1023)==w),'Wrong input metadata'
    assert np.all((b>>np.uint64(46))==0) and np.all(((b>>np.uint64(44))&3)==3)
    assert np.all(((b>>np.uint64(26))&np.uint64((1<<18)-1))==0),'Reserved phase bits nonzero'
    expected=n[:-1]+(32 if mode=='sweep' else 1)
    if mode=='sweep':
        assert np.all(((n>>17)&7)==3) and np.all(n%32==15)
        expected=np.where(((expected>>17)&7)==3,expected,expected+7*131072)
        assert len(set(w.tolist()))==1024,'Incomplete TW coverage'
    else:
        segment={'tone53':0,'tone73':1,'tone151':2}[mode]
        assert np.all(((n>>17)&7)==segment) and (int(n[0])&((1<<20)-1))==segment*131072+1024
    assert np.all(n[1:]==(expected&0xffffffff)),'Missing/repeated/unexpected cycle'
    table=np.array([min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*i/1024))+.5))) for i in range(1024)])
    paper=(a&1023).astype(float);assert np.all(paper==table[phase(n)]),'Paper model mismatch'
    p=phase(n-1);assert np.all(((b>>np.uint64(16))&1023)==p),'IP phase mismatch at locked lag1'
    raw=(b&1023).astype(np.int64);assert np.all(raw==np.asarray(golden)[p]),'IP hardware/real-model bit mismatch'
    y=np.where(raw>=512,raw-1024,raw).astype(float)
    basis=np.column_stack([np.sin(math.tau*p/1024),np.ones(len(n))]);coef=np.linalg.lstsq(basis,y,rcond=None)[0]
    error=float(np.sqrt(np.mean((y-basis@coef)**2))/coef[0])
    assert 507<coef[0]<513 and abs(coef[1])<2 and error<.006,'Waveform quality outside predeclared tolerance'
    r={'status':'MATCHED_PHYSICAL_CAPTURE_PASS','mode':mode,'data_pairs':len(data),'TW_covered':len(set(w.tolist())),
       'paper_model_bit_mismatches':0,'IP_phase_mismatches':0,'IP_vendor_model_bit_mismatches':0,
       'IP_lag_tags':1,'IP_gain':float(coef[0]),'IP_DC':float(coef[1]),'IP_normalized_RMS_error':error,
       'first_cycle':int(n[0]),'last_cycle':int(n[-1])}
    if mode!='sweep':
        tw=int(w[0]);assert np.all(w==tw)
        def sfdr(v):
            spectrum=np.abs(np.fft.rfft(v-v.mean()));carrier=count*tw//1024
            assert np.argmax(spectrum[1:])+1==carrier
            signal=spectrum[carrier];spectrum[[0,carrier]]=0
            return float(20*np.log10(signal/max(spectrum)))
        r.update(TW=tw,nominal_Hz=tw*200000000/1024,FFT_samples=count,paper_SFDR_dBc=sfdr(paper),IP_SFDR_dBc=sfdr(y))
    return r
