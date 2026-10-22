"""Check the internal DDS samples against the FTW; no analog output required."""
from pathlib import Path
import argparse,csv,json,re
import numpy as np
from ila_csv import read_number
def verify(path):
    with path.open(encoding='utf-8-sig',newline='') as source:
        rows=list(csv.reader(source))
    header=rows[0]
    def column(names):
        found=[i for i,v in enumerate(header) if any(re.search(n,v,re.I) for n in names)]
        if len(found)!=1: raise ValueError('Ambiguous DDS/FTW CSV columns: '+str(header))
        return found[0]
    # Match only complete local probe names; Vivado can append a numeric suffix.
    def probe(number):
        return rf'(?:^|/)probe{number}(?:_[0-9]+)?(?:\[[0-9]+(?::[0-9]+)?\])?$'
    data_col=column([r'dds_compiler.*m_axis_data_tdata',probe(0)])
    ftw_col=column([r'center_bw',probe(1)])
    data=[];ftws=[];radices=[]
    for row in rows[1:]:
        if not row or not any(v.strip() for v in row): continue
        if row[0].lower().startswith('radix'):radices=row;continue
        data.append(read_number(row[data_col],data_col,radices));ftws.append(read_number(row[ftw_col],ftw_col,radices))
    if len(data)!=1024: raise ValueError(f'Expected 1024 DDS samples, got {len(data)}')
    if len(set(ftws))!=1: raise ValueError('Capture crosses a hop; recapture in mode1')
    ftw=ftws[0]
    if not 0<ftw<(1<<27): raise ValueError('Invalid positive IF FTW')
    y=np.array([x&65535 for x in data],dtype=np.int64)
    y=np.where(y>=32768,y-65536,y)[64:].astype(float)
    # Ignore 64 initial samples in case DDS pipeline follows a just-seen hop.
    n=np.arange(len(y));phase=2*np.pi*ftw/(1<<28)*n
    basis=np.column_stack([np.sin(phase),np.cos(phase),np.ones(len(y))])
    fitted=basis@np.linalg.lstsq(basis,y,rcond=None)[0]
    rms=np.sqrt(np.mean((y-y.mean())**2));error=np.sqrt(np.mean((y-fitted)**2))
    if rms<100 or error/rms>0.03: raise ValueError(f'DDS does not follow FTW: RMS={rms:.2f}, relative fit error={error/max(rms,1):.6f}')
    return {'status':'PASS','samples':1024,'ftw':ftw,'expected_IF_Hz':ftw*200000000/(1<<28),
        'relative_sine_fit_error':error/rms,'scope':'Internal DDS waveform; clock scale assumes FCLK1=200MHz, no analog/DAC/LO measurement'}
def main():
    p=argparse.ArgumentParser();p.add_argument('--capture',required=True,type=Path)
    p.add_argument('--report',type=Path,default=Path('build/security/dds_board_verification.json'))
    args=p.parse_args();result=verify(args.capture)
    args.report.parent.mkdir(parents=True,exist_ok=True);args.report.write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2))
if __name__=='__main__':main()
