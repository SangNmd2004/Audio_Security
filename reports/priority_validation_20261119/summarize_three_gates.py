import csv,hashlib,json,re,subprocess
from pathlib import Path
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119'
text=(out/'implementation_summary.txt').read_text();resources={}
for line in text.splitlines():
    m=re.match(r'PV_UTIL\s+\|\s*(.*?)\s*\|\s*([0-9.]+)\s*\|\s*([0-9.]+)\s*\|\s*([0-9.]+)\s*\|\s*([0-9.]+)',line)
    if m:resources[m[1]]={'used':float(m[2]),'available':float(m[4]),'percent':float(m[5])}
rows=[{'resource':k,**v} for k,v in resources.items()]
with (out/'baseline_resources.csv').open('w',newline='',encoding='utf-8') as f:
    w=csv.DictWriter(f,fieldnames=['resource','used','available','percent']);w.writeheader();w.writerows(rows)
profile={'status':'IMPLEMENTATION_API_MEASURED','part':'xc7z020clg484-1','resources':resources,
         'setup_wns_ns':float(re.search(r'PV_TIMING STATS.WNS=([^\r\n]+)',text)[1]),
         'hold_whs_ns':float(re.search(r'PV_TIMING STATS.WHS=([^\r\n]+)',text)[1]),
         'clock_mhz':[20,200],'coverage':{'no_clock':96,'unconstrained_internal_endpoints':192,'no_input_delay':1,'no_output_delay':17,
         'all_listed_no_clock_and_internal_unconstrained_paths':'RO-TRNG hierarchy; classification only, no false paths added'},
         'scope':'existing baseline SG implementation, not the new observed build'}
size=Path('D:/Xilinx/Vitis/2020.2/gnu/aarch32/nt/gcc-arm-none-eabi/bin/arm-none-eabi-size.exe')
elf=root/'build/security/streaming_hardened_deploy_20261118_171742/rekey_v3.elf'
profile['elf_size_output']=subprocess.check_output([str(size),str(elf)],text=True)
(out/'baseline_resources.json').write_text(json.dumps(profile,indent=2),encoding='utf-8')
verified=[]
for report in ['large_runs_pc.json','eof_runs_pc.json','control_recovery_runs_pc.json']:
    r=json.loads((out/report).read_text());assert r['status']=='EXACT_PCM_PASS';verified+=r['files']
assert len(verified)==13 and all(f['mismatches']==0 for f in verified)
summary={'file_large_and_eof':'BOARD_AND_EXACT_PCM_PASS','verified_wavs':len(verified),'verified_samples':sum(f['samples'] for f in verified),
         'large_pair_equal':verified[0]['sha256']==verified[1]['sha256'],'eof_samples':[4031,4032,4033,4068,4095,4096,4097,8192],
         'memory_evidence':'same logged N=8 TX/RX pools,128KiB per lane,fixed DDR bases; configuration/code evidence,not measured whole-DDR high-water',
         'driver_fault_cases':5,'actual_dma_halt':json.loads((out/'dma_halt/result.json').read_text())['status'],
         'file_publication':json.loads((out/'failure_publication_check.json').read_text())['status'],
         'hopping':'OBSERVER_BUILD_RUNNING','sd_read_issue':'reader unplug/replug recovered; root cause undetermined; original input hash verified restored'}
(out/'PRIORITY_STATUS.json').write_text(json.dumps(summary,indent=2),encoding='utf-8')
print(json.dumps(summary,indent=2))
