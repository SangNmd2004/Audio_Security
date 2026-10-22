"""Synthetic DDS fixtures; not evidence from the board."""
from pathlib import Path
import csv,json,sys,tempfile,warnings
import numpy as np
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'scripts'))
from verify_dds_ila import verify
OUT=ROOT/'build/security/dds_checker_tests';OUT.mkdir(parents=True,exist_ok=True)
def write(path,frequency,ftw,vary=False,zero=False,headers=None):
    samples=np.rint(1800*np.sin(2*np.pi*frequency/(1<<28)*np.arange(1024)+0.8)).astype(int)
    with path.open('w',newline='') as f:
        w=csv.writer(f);w.writerow(headers or ['Sample in Buffer','dds_compiler_0_m_axis_data_tdata[31:0]','prf_hopper_top_0_center_bw[31:0]'])
        w.writerow(['Radix - UNSIGNED','HEX','HEX'])
        for i,x in enumerate(samples):w.writerow([i,f'{(0 if zero else int(x))&0xffff:08x}',f'{ftw+(i>512 if vary else 0):08x}'])
cases=0
def checked(path):
    with warnings.catch_warnings(record=True) as seen:
        warnings.simplefilter('always', ResourceWarning)
        try: return verify(path)
        finally:
            assert not any(issubclass(w.category,ResourceWarning) for w in seen), 'DDS input not explicitly closed'
with tempfile.TemporaryDirectory(dir=OUT) as d:
    path=Path(d)/'dds.csv'
    for hz in [10000000,30000000,56000000,90000000]:
        ftw=hz*(1<<28)//200000000;write(path,ftw,ftw);assert checked(path)['status']=='PASS';cases+=1
    for wrong,vary,zero in [(10000,False,False),(0,True,False),(0,False,True)]:
        write(path,ftw+wrong,ftw,vary,zero)
        try: checked(path)
        except ValueError: cases+=1;continue
        raise AssertionError('Bad waveform accepted')
    # Vivado may suffix the local probe name when exporting this real ILA.
    for data_name,ftw_name in [
        ('design_1_i/system_ila_1/inst/probe0_1[15:0]',
         'design_1_i/system_ila_1/inst/probe1_1[31:0]'),
        ('probe0[15:0]','probe1[31:0]'),
        ('top/ila/probe0_12[15:0]','top/ila/probe1_2[31:0]')]:
        write(path,ftw,ftw,headers=['Sample in Buffer',data_name,ftw_name])
        assert checked(path)['status']=='PASS';cases+=1
    for position in [1,2]:
        probe=f'probe{position-1}'
        for malformed in [f'other{probe}_1[15:0]',f'{probe}0[15:0]',
                          f'{probe}_x[15:0]',f'{probe}_1_extra[15:0]',
                          f'{probe}_1[15:0]tail',f'{probe}_1[15:0]/child']:
            headers=['Sample in Buffer','top/probe0_1[15:0]','top/probe1_1[31:0]']
            headers[position]='top/'+malformed
            write(path,ftw,ftw,headers=headers)
            try: checked(path)
            except ValueError: cases+=1;continue
            raise AssertionError('Near-match DDS/FTW column accepted: '+malformed)
    for duplicate in ['top/other/probe0_2[15:0]','top/other/probe1_2[31:0]']:
        headers=['Sample in Buffer','top/probe0_1[15:0]','top/probe1_1[31:0]',duplicate]
        write(path,ftw,ftw,headers=headers)
        try: checked(path)
        except ValueError: cases+=1;continue
        raise AssertionError('Ambiguous DDS/FTW columns accepted')
(OUT/'results.json').write_text(json.dumps({'status':'PASS','cases':cases,'scope':'Synthetic fixtures only'},indent=2))
print(f'DDS_CHECKER_PASS {cases} cases')
