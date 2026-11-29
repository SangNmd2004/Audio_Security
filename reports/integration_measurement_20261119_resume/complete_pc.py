import datetime,json
from pathlib import Path
import serial
root=Path('D:/XilinxProjects/project_3'); out=root/'reports/integration_measurement_20261119_resume'
p=json.loads((out/'pc_wav_comparison.json').read_text())
assert p['status']=='ALL_PCM_PASS' and len(p['files'])==63
assert all(f['mismatches']==0 and f['samples']==1248533 for f in p['files'])
assert len({f['sha256'] for f in p['files']})==1
s=json.loads((out/'summary.json').read_text())
s.update(status='COMPLETE_PCM_VERIFIED',pc_wav_status=p['status'],pc_wavs_verified=63,
         pc_verified_samples=63*1248533,failed_main_attempts_across_cohorts=1)
(out/'summary.json').write_text(json.dumps(s,indent=2),encoding='utf-8')
f=out/'analyze_all.py'; text=f.read_text(encoding='utf-8-sig')
text=text.replace("assert json.loads((OUT/'summary.json').read_text())['status']=='COMPLETE_PC_WAV_COMPARISON_PENDING'", "assert json.loads((OUT/'summary.json').read_text())['status'] in ('COMPLETE_PC_WAV_COMPARISON_PENDING','COMPLETE_PCM_VERIFIED')")
f.write_text(text,encoding='utf-8')
with serial.Serial('COM3',115200,timeout=.2) as port: data=port.read(4096)
r=json.loads((out/'port_release.json').read_text())
r.update(com3_released=True,pc_verification_complete=True,sd_location='PC E:',
         final_check_at=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),received_bytes=len(data))
(out/'port_release.json').write_text(json.dumps(r,indent=2),encoding='utf-8')
f=out/'seal.py'; text=f.read_text(encoding='utf-8-sig')
text=text.replace("paths=set(p for p in OUT.rglob('*') if p.is_file())", "paths=set(p for p in OUT.rglob('*') if p.is_file())\nparent=ROOT/'reports/integration_measurement_20261119'\npaths.update(parent/name for name in ['runs.csv','summary.json','measurement_source_hashes.json','REPORT.md','pc_wav_comparison.json','sd_inspection.json','sd_root_backup_manifest.json'])")
text=text.replace("assert (OUT/'REPORT.md').exists() and (OUT/'port_release.json').exists()", "assert (OUT/'REPORT.md').exists() and (OUT/'port_release.json').exists()\nassert json.loads((OUT/'summary.json').read_text())['status']=='COMPLETE_PCM_VERIFIED'\nassert json.loads((OUT/'pc_wav_comparison.json').read_text())['status']=='ALL_PCM_PASS'")
f.write_text(text,encoding='utf-8')
print('PCM63_METADATA_HASH_AND_COM3_PASS')
