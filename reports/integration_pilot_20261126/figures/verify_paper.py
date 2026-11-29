"""Check paper numbers against sealed data and distinguish simulation from board."""
from pathlib import Path
import csv,hashlib,json,re,xml.etree.ElementTree as ET

OUT=Path(__file__).resolve().parents[1]
ROOT=OUT.parents[1]
paper=OUT/'TONG_HOP_KET_QUA_DOI_CHUNG_ZC702_20261126.md'
text=paper.read_text(encoding='utf-8')
assert len(text.splitlines())<=120
assert not re.search(r'\?{3,}|\ufffd',text)
paired=json.loads((ROOT/'reports/dds_paired_board_20261126/result.json').read_text())
pilot=json.loads((OUT/'analysis.json').read_text())
pc=json.loads((OUT/'pc_wav_comparison.json').read_text())
earlier=json.loads((OUT/'earlier_pc_wav_comparison.json').read_text())
simulation=json.loads((ROOT/'reports/dds_matched_20261126/simulation_result.json').read_text())
matched=json.loads((ROOT/'reports/dds_matched_board_20261126/result.json').read_text())
assert paired['status']=='BOARD_PAIRED_DDS_DIGITAL_PASS' and paired['board'] is True
assert sum(r['data_pairs'] for r in paired['captures'].values())==16384
assert round(paired['captures']['dense_a']['paper_digital_SFDR_dBc'],3)==76.642
assert round(paired['captures']['dense_a']['DDS_digital_SFDR_dBc'],3)==90.217
assert pilot['pilot_pairs']==3 and pilot['rekeys']==9 and pilot['all_slot_errors']==[0]*9
assert [r['delta_us'] for r in pilot['pairs']]==[-8179,-5644,6]
assert pilot['groups']['baseline']['metrics']['elapsed_us']['median']==2845543
assert pilot['groups']['rekey']['metrics']['elapsed_us']['median']==2839781
files=pc['files']+earlier['files']
assert len(files)==16 and all(r['samples']==1248533 and r['mismatches']==0 for r in files)
assert pc['status']=='ALL_PCM_PASS' and simulation['board'] is False
assert simulation['samples']==599934 and '599.934' in text and '**mô phỏng IP thật**' in text
assert matched['status']=='BOARD_MATCHED_DDS_DIGITAL_PASS' and matched['board'] is True
assert sum(c['data_pairs'] for c in matched['captures'].values())==32768 and '32.768' in text
assert all(c['IP_vendor_model_bit_mismatches']==0 and c['paper_model_bit_mismatches']==0 for c in matched['captures'].values())
with (ROOT/'reports/dds_paired_board_20261126/resource_counts.tsv').open() as f:
    resources={r['scope']:r for r in csv.DictReader(f,delimiter='\t')}
assert (resources['paper']['LUT'],resources['paper']['FF'])==('11','10')
assert (resources['production_dds']['LUT'],resources['production_dds']['FF'])==('66','202')
with (OUT/'prf_resource_counts.tsv').open() as f:prf=dict(csv.reader(f,delimiter='\t'))
assert prf['bit_match']=='true' and (prf['LUT'],prf['FF'])==('2227','1693')
for label,target in re.findall(r'!?\[([^\]]*)\]\(([^)]+)\)',text):
    if not target.startswith(('http://','https://')):assert (OUT/target).exists(),target
svg=[]
for i in range(1,4):
    p=next((OUT/'figures').glob(f'fig0{i}_*.svg'))
    assert ET.parse(p).getroot().tag.endswith('svg') and p.stat().st_size>10000
    svg.append(p.name)
sealed=json.loads((OUT/'sealed_file_hashes.json').read_text())
assert all(hashlib.sha256((OUT/n).read_bytes()).hexdigest()==h for n,h in sealed.items()),'Raw evidence changed'
files_to_hash=[paper,*[(OUT/'figures'/name) for name in svg],Path(__file__),OUT/'figures/render_figures.py']
manifest={'status':'PAPER_NUMBERS_FIGURES_AND_RAW_EVIDENCE_PASS',
          'scope':'Automated numeric/link/XML checks and manual visual/source review; not external peer review',
          'raw_sealed_files_unchanged':len(sealed),'vector_figures':svg,'matched_width_is_simulation_only':False,
          'files':{p.relative_to(OUT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in files_to_hash}}
(OUT/'paper_revision_validation.json').write_text(json.dumps(manifest,indent=2))
print(manifest['status'],'raw_files=',len(sealed),'figures=',len(svg))
