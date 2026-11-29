import hashlib,json,zipfile
from pathlib import Path
root=Path('D:/XilinxProjects/project_3');out=root/'reports/priority_validation_20261119';exp=out/'observed_export';dest=out/'observed_bundle'
assert (exp/'observed_sg.xsa').is_file() and (exp/'observed_sg.ltx').is_file()
timing=dict(line.split('=',1) for line in (exp/'timing_summary.txt').read_text().splitlines())
assert float(timing['STATS.WNS'])>=0 and float(timing['STATS.WHS'])>=0 and timing['NEEDS_REFRESH'] in ('0','false')
dest.mkdir(exist_ok=False);sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=json.loads((root/'build/security/streaming_hardened_deploy_20261118_171742/manifest.json').read_text())
with zipfile.ZipFile(exp/'observed_sg.xsa') as z:
    bits=[n for n in z.namelist() if n.endswith('.bit')];inits=[n for n in z.namelist() if n.endswith('ps7_init.tcl')]
    assert len(bits)==len(inits)==1
    (dest/'rekey_v3.bit').write_bytes(z.read(bits[0]));(dest/'ps7_init.tcl').write_bytes(z.read(inits[0]))
base['xsa']=str(exp/'observed_sg.xsa');base['xsa_sha256']=sha(exp/'observed_sg.xsa')
for name in ['rekey_v3.bit','ps7_init.tcl']:base['artifacts'][name]={'path':str(dest/name),'sha256':sha(dest/name)}
elf=out/'public_hop_firmware/public_hop.elf';base['artifacts']['rekey_v3.elf']={'path':str(elf),'sha256':sha(elf)}
base.update(status='OBSERVED_PUBLIC_HOP_READY',public_fixture=True,KEM_calls=0,ltx=str(exp/'observed_sg.ltx'),ltx_sha256=sha(exp/'observed_sg.ltx'))
base['timing']={'source':'new observed clone, 19/11/2026','status':timing['STATUS'],'needs_refresh':False,'setup_wns_ns':float(timing['STATS.WNS']),'setup_tns_ns':float(timing['STATS.TNS']),'hold_whs_ns':float(timing['STATS.WHS']),'hold_ths_ns':float(timing['STATS.THS']),'tpws_ns':float(timing['STATS.TPWS'])}
base['bsp_pairing']='unchanged PS addresses/SG/IRQ/clock; additional passive ILA cores only'
(dest/'manifest.json').write_text(json.dumps(base,indent=2),encoding='utf-8')
import sys
sys.path.insert(0,str(root/'scripts'));from run_rekey_v3_board import verify_artifacts
verify_artifacts(dest/'manifest.json')
print('OBSERVED_BUNDLE_HASH_XSA_SG_CHECK_PASS')
