"""Verify exported physical samples using cycle tags, never inferred event count."""
import csv
import math
from pathlib import Path


def verify(path,probe_name,mode,count=4096,allow_first_trigger=False):
    if mode not in ['qualified','dense']:raise ValueError('Unknown acquisition mode')
    with Path(path).open(encoding='utf-8-sig',newline='') as stream:
        rows=list(csv.reader(stream))
    names=[probe_name,probe_name+'[63:0]']
    header=next((i for i,r in enumerate(rows) if any(n in r for n in names)),None)
    if header is None:raise ValueError('Live physical probe missing from CSV')
    column=next(rows[header].index(n) for n in names if n in rows[header])
    values=[];base=16;triggers=[]
    trigger_column=next((i for i,n in enumerate(rows[header]) if n.strip().upper()=='TRIGGER'),None)
    for row in rows[header+1:]:
        if not row or not any(v.strip() for v in row):continue
        if row[0].lower().startswith('radix'):
            radix=row[column].strip().upper()
            base={'HEX':16,'BINARY':2,'BIN':2,'UNSIGNED':10,'SIGNED':10}.get(radix)
            if base is None:raise ValueError('Unknown CSV radix '+radix)
            continue
        values.append(int(row[column].strip().replace('_',''),base))
        if trigger_column is not None:triggers.append(int(row[trigger_column]))
    if len(values)!=count:raise ValueError('Incomplete acquisition')
    if allow_first_trigger:
        assert mode=='qualified' and triggers==[1]+[0]*(count-1),'Missing/ambiguous trigger flag'
    seen=set();prev=None;word_changes=0;sel_changes=0;trigger_exceptions=0
    for index,record in enumerate(values):
        if not 0<=record<2**64:raise ValueError('Out of range')
        sample=record&1023;b=(record>>10)&1;w=(record>>11)&1023
        n=(record>>21)&0xffffffff
        assert (record>>53)==1,'Invalid/reserved metadata bits'
        assert w==(n>>6)&1023 and b==(n>>5)&1,'Stimulus metadata mismatch'
        r=n&63;phase=(32*w*(w-1)+r*w+512*b)%1024
        expected=min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*phase/1024))+.5)))
        assert sample==expected,('Sample mismatch',n,sample,expected)
        if mode=='qualified' and n%32!=15:
            assert allow_first_trigger and index==0,'Qualification mismatch'
            trigger_exceptions+=1
        if prev is not None:
            step=32 if mode=='qualified' else 1
            if index==1 and trigger_exceptions:step=(15-prev[0]%32)%32
            assert (n-prev[0])&0xffffffff==step,'Missing/repeated cycle'
            word_changes+=int(w!=prev[1]);sel_changes+=int(b!=prev[2])
        prev=(n,w,b);seen.add((w,b))
    if mode=='qualified':assert len(seen)==2048,'Incomplete TW/SEL coverage'
    return {'status':'PHYSICAL_RECORDS_MODEL_PASS','mode':mode,'records':len(values),
            'mismatches':0,'TW_SEL_combinations':len(seen),'word_changes':word_changes,
            'sel_changes':sel_changes,'sample_cycle_step':32 if mode=='qualified' else 1,
            'first_cycle':(values[0]>>21)&0xffffffff,'last_cycle':(values[-1]>>21)&0xffffffff,
            'qualified_records':len(values)-trigger_exceptions if mode=='qualified' else None,
            'unqualified_trigger_records':trigger_exceptions,'all_records_checked':True,
            'scope':'Digital samples only; no DAC/LO/RF/power/Fmax measurement'}
