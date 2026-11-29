"""Independent key=value UART parsing; keep receipt and raw evidence separate."""
import re


def fields(line,marker):
    payload=line.split(marker,1)[1]
    return dict(token.split('=',1) for token in payload.split() if '=' in token)


def verify_text(text,r,rekeys):
    assert r['status']=='BOARD_STREAMING_PASS' and r['board_quiesced'] is True
    lines=text.splitlines()
    done=[line for line in lines if 'STREAM_V1 COMPLETE ' in line]
    assert len(done)==1 and 'STREAM_V1 FAIL' not in text
    d=fields(done[0],'STREAM_V1 COMPLETE ')
    for name in ['samples','blocks','rekeys','auth_ok','auth_err','last_seq','elapsed_us','max_gap_us']:
        assert int(d[name])==r[name],('Raw/receipt mismatch',name)
    assert int(d['rate'])==r['sample_rate'] and d['file']==r['published_file']
    assert d['input_crc32'].lower()==r['input_crc32']=='91b24bc7'
    assert d['output_crc32'].lower()==r['output_crc32']=='8c2eec53'
    assert r['samples']==1248533 and r['sample_rate']==48000 and r['blocks']==305
    assert r['auth_ok']==39040 and r['auth_err']==0 and r['last_seq']==39039 and r['rekeys']==rekeys
    sessions=[line for line in lines if 'SESSION_READY SINGLE_NODE ' in line]
    assert len(sessions)==1
    s=fields(sessions[0],'SESSION_READY SINGLE_NODE ')
    assert int(s['KEM_CALLS'])==r['kem_calls']==1 and int(s['EPOCH'])==1
    events=[]
    for line in lines:
        if 'STREAM_V1 REKEY ' in line:
            events.append({k:int(v) for k,v in fields(line,'STREAM_V1 REKEY ').items()})
    assert events==r['rekey_events'] and len(events)==rekeys
    for i,e in enumerate(events):
        assert e['epoch']==i+2 and 0<=e['observed_slot']-e['target']<=1
        assert e['arm_busy']==e['switch_busy']==3
        if i:assert e['target']-events[i-1]['target']==16
    states=re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)',text)
    assert states and tuple(map(int,states[-1]))==(1,rekeys+1,rekeys+1,rekeys+1)
    counters=re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+)',text,re.I)
    assert counters and all(int(v,16)&7==1 for v in counters[-1])
    return {'status':'INDEPENDENT_UART_REPLAY_PASS','frames':39040,'rekeys':rekeys,
            'slot_errors':[e['observed_slot']-e['target'] for e in events]}
