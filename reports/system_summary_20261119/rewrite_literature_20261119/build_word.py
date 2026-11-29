import json,re,hashlib,shutil,tempfile
from pathlib import Path
from datetime import datetime,timezone,timedelta
from docx import Document
from docx.shared import Cm,Pt,RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.opc.constants import RELATIONSHIP_TYPE as RT
ROOT=Path('D:/XilinxProjects/project_3'); HERE=Path(__file__).parent; OUT=HERE.parent
DATA=HERE/'content.json'; d=json.loads(DATA.read_text(encoding='utf-8'))
DOCX=OUT/'BAO_CAO_ZC702_NGAN_GON_CO_TRICH_DAN.docx'
features=sorted((ROOT/'docs/features').glob('*.md'))
for page in d['pages']:
 for b in page['blocks']:
  if 'text' in b:b['text']=b['text'].replace('toàn bộ 12 tài liệu tính năng',f'toàn bộ {len(features)} tài liệu tính năng').replace('BRAM 14,28 điểm %','BRAM 14,29 điểm %').replace('; chưa xuất XSA mới','')
  if b.get('type')=='table':
   for row in b['rows']:
    if row[0]=='BUFG / 32; MMCM / 4':row[1]='3 BUFG; MMCM chưa thống kê'
# Audit scope: all feature/diagram documents, project architecture, proposal and current evidence.
audited=features+sorted((ROOT/'docs/diagrams').glob('*.md'))
audited += [ROOT/p for p in ['AGENTS.md','DATN/De_cuong_do_an_tot_nghiep_v3.pdf','docs/00_overview.md','docs/BAO_CAO_KIEN_TRUC_HE_THONG.md','docs/BAO_CAO_DANH_GIA_HE_THONG_20261020.md','docs/status/STATUS.md','docs/status/NEXT_ACTIONS.md','docs/TRNG_NIST_RESULTS.md','rekey_v3_session.c','sd_stream_worker.c','rtl/aes_ccm_stream_wrapper_v3.v','reports/system_summary_20261119/summary.json','reports/integration_measurement_20261119_resume/analysis_all.json','reports/priority_validation_20261119/baseline_resources.json','reports/timing_diagnosis_20261119/observer_result.json']]
d['review']={'created_at':datetime.now(timezone(timedelta(hours=7))).isoformat(),'feature_document_count':len(features),'scope':'FHSS/audio project_3; no QKD or game results mixed in','selection':'six research works, including one arXiv preprint; four normative/technical references','audit':[{'path':str(p.relative_to(ROOT)),'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in dict.fromkeys(audited) if p.exists()]}
DATA.write_text(json.dumps(d,ensure_ascii=False,indent=2),encoding='utf-8')
summary=json.loads((OUT/'summary.json').read_text()); assert summary['sample_comparisons']==88682487 and summary['successful_rekey_events_today']==93
fix=json.loads((ROOT/'reports/timing_diagnosis_20261119/observer_result.json').read_text()); assert fix['timing']['wns_ns']==.048 and not fix['board_verified']
if DOCX.exists() and 'previous_word_backup' not in d['review']:
 backup=Path(tempfile.gettempdir())/'zc702_word_rewrite_20261119';backup.mkdir(exist_ok=True)
 previous=backup/'original_detailed_report.docx'
 if not previous.exists():shutil.copy2(DOCX,previous)
 d['review']['previous_word_backup']=str(previous)
 DATA.write_text(json.dumps(d,ensure_ascii=False,indent=2),encoding='utf-8')
doc=Document();sec=doc.sections[0];sec.page_width=Cm(21);sec.page_height=Cm(29.7)
sec.top_margin=Cm(1.55);sec.bottom_margin=Cm(1.55);sec.left_margin=Cm(1.65);sec.right_margin=Cm(1.65)
sec.header_distance=Cm(.65);sec.footer_distance=Cm(.65)
normal=doc.styles['Normal'];normal.font.name='Times New Roman';normal.font.size=Pt(11)
normal.paragraph_format.space_after=Pt(4);normal.paragraph_format.line_spacing=1.06
for name,size in [('Title',15),('Heading 1',12.5),('Heading 2',11.3)]:
 st=doc.styles[name];st.font.name='Times New Roman';st.font.size=Pt(size);st.font.color.rgb=RGBColor.from_string('17365D');st.paragraph_format.space_before=Pt(7);st.paragraph_format.space_after=Pt(4)
 st.paragraph_format.keep_with_next=True
header=sec.header.paragraphs[0];header.text='ZC702  |  ML-KEM • AUDIO • FHSS';header.style=doc.styles['Normal']
for r in header.runs:r.font.size=Pt(8);r.font.color.rgb=RGBColor.from_string('666666')
footer=sec.footer.paragraphs[0];footer.alignment=WD_ALIGN_PARAGRAPH.RIGHT
footer.add_run('19/11/2026  |  ')
for instruction in ['PAGE','NUMPAGES']:
 if instruction=='NUMPAGES':footer.add_run(' / ')
 fld=OxmlElement('w:fldSimple');fld.set(qn('w:instr'),instruction);footer._p.append(fld)
for r in footer.runs:r.font.size=Pt(8)
# Internal reference links point to numbered bibliography bookmarks.
def link(par,text,target=None,anchor=None,size=10.5):
 h=OxmlElement('w:hyperlink')
 if target:h.set(qn('r:id'),par.part.relate_to(target,RT.HYPERLINK,is_external=True))
 if anchor:h.set(qn('w:anchor'),anchor)
 r=OxmlElement('w:r');pr=OxmlElement('w:rPr')
 color=OxmlElement('w:color');color.set(qn('w:val'),'1F4E79');pr.append(color)
 sz=OxmlElement('w:sz');sz.set(qn('w:val'),str(round(size*2)));pr.append(sz);r.append(pr)
 t=OxmlElement('w:t');t.text=text;r.append(t);h.append(r);par._p.append(h)
def put(par,text,size=10.5):
 pos=0
 for m in re.finditer(r'\[(\d+)\]',text):
  par.add_run(text[pos:m.start()]);link(par,m.group(),anchor='ref'+m.group(1),size=size);pos=m.end()
 par.add_run(text[pos:])
 for r in par.runs:r.font.size=Pt(size)
def paragraph(text,size=11,note=False):
 p=doc.add_paragraph();put(p,text,size)
 if note:p.paragraph_format.space_after=Pt(4)
 return p

def table(b,page_index):
 t=doc.add_table(rows=1,cols=len(b['headers']));t.style='Table Grid';t.autofit=False
 sizes=b['widths']
 for col,w in zip(t.columns,sizes):col.width=Cm(w)
 for cell,w in zip(t.rows[0].cells,sizes):cell.width=Cm(w)
 for j,text in enumerate(b['headers']):
  cell=t.rows[0].cells[j];put(cell.paragraphs[0],text,10.3)
  shade=OxmlElement('w:shd');shade.set(qn('w:fill'),'EAF0F6');cell._tc.get_or_add_tcPr().append(shade)
  for r in cell.paragraphs[0].runs:r.bold=True
 repeat=OxmlElement('w:tblHeader');t.rows[0]._tr.get_or_add_trPr().append(repeat)
 for values in b['rows']:
  cells=t.add_row().cells
  for j,text in enumerate(values):
   cells[j].width=Cm(sizes[j]);put(cells[j].paragraphs[0],text,10.2 if page_index==3 else 10.5)
 for row in t.rows:
  row._tr.get_or_add_trPr().append(OxmlElement('w:cantSplit'))
  for c in row.cells:
   margins=OxmlElement('w:tcMar')
   for side,v in [('top','45'),('bottom','45'),('left','65'),('right','65')]:
    n=OxmlElement('w:'+side);n.set(qn('w:w'),v);n.set(qn('w:type'),'dxa');margins.append(n)
   c._tc.get_or_add_tcPr().append(margins)
   for p in c.paragraphs:p.paragraph_format.space_after=Pt(0);p.paragraph_format.space_before=Pt(0);p.paragraph_format.line_spacing=1.02
 p=doc.add_paragraph();p.paragraph_format.space_after=Pt(0);p.paragraph_format.space_before=Pt(0);p.paragraph_format.line_spacing=Pt(3);p.add_run(' ').font.size=Pt(3)
 return t
# Native OMML fractions, subscripts and superscripts remain editable in Word.
def mr(text):
 r=OxmlElement('m:r');pr=OxmlElement('m:rPr');sty=OxmlElement('m:sty');sty.set(qn('m:val'),'p');pr.append(sty);r.append(pr)
 wpr=OxmlElement('w:rPr');font=OxmlElement('w:rFonts');font.set(qn('w:ascii'),'Cambria Math');font.set(qn('w:hAnsi'),'Cambria Math');wpr.append(font)
 size=OxmlElement('w:sz');size.set(qn('w:val'),'22');wpr.append(size);r.append(wpr)
 t=OxmlElement('m:t');t.text=text;r.append(t);return r
def subs(base,idx):
 n=OxmlElement('m:sSub');a=OxmlElement('m:e');a.append(mr(base));b=OxmlElement('m:sub');b.append(mr(idx));n.extend([a,b]);return n
def sup(base,power):
 n=OxmlElement('m:sSup');a=OxmlElement('m:e');a.append(mr(base));b=OxmlElement('m:sup');b.append(mr(power));n.extend([a,b]);return n
def frac(num,den):
 n=OxmlElement('m:f');a=OxmlElement('m:num');a.append(mr(num));b=OxmlElement('m:den');b.append(mr(den));n.extend([a,b]);return n
def formula(key):
 eqs={
 'kdf1':['PRK = ',subs('HKDF.Extract','SHA256'),'(S, SS)'],
 'kdf2':[subs('K','r,e'),' = ',subs('HKDF.Expand','SHA256'),'(PRK, ',subs('L','r'),' ∥ d ∥ sid ∥ e, 16 byte)'],
 'frame':['A = ',subs('e','32'),' ∥ ',subs('q','32'),' ∥ ',subs('s','32'),' ;  nonce = ',subs('sid','64'),' ∥ ',subs('q','32')],
 'ccm':['(C, τ) = CCM.Enc(',subs('K','enc,e'),', nonce, A, P) ;  |P| = 16 B, |τ| = 16 B'],
 'prf':[subs('h','e,s'),' = ',subs('LSB','6'),'(',subs('AES','128'),'(',subs('K','hop,e'),', 0x80 ∥ ',sup('0','24'),' ∥ ',subs('e','32'),' ∥ ',subs('s','32'),' ∥ ',sup('0','32'),'))'],
 'dds':['FTW(f) = ⌊',frac('f × 2²⁸','fDDS'),'⌋'],
 'rate':[subs('R','PCM'),' = 16',subs('f','s'),' ; ',subs('R','ADPCM'),' = 4',subs('f','s'),' ; ',subs('R','frame'),' = ',frac('44 × 8','32'),subs('f','s')],
 'memory':['B = ⌈',frac('N + 64','4096'),'⌉ ; ',subs('M','pool'),' = 2 × 8 × 4096 × 4 = 256 KiB'],
 'verification':['E = ',subs('Σ','n'),'1[',subs('y','board'),'(n) ≠ ',subs('y','model'),'(n)] ; ',subs('Δ','i'),' = ',subs('T','rekey,i'),' − ',subs('T','baseline,i')]
 }
 p=doc.add_paragraph();p.alignment=WD_ALIGN_PARAGRAPH.CENTER;p.paragraph_format.space_before=Pt(0);p.paragraph_format.space_after=Pt(2)
 om=OxmlElement('m:oMathPara');m=OxmlElement('m:oMath')
 for v in eqs[key]:m.append(mr(v) if isinstance(v,str) else v)
 om.append(m);p._p.append(om)
for index,page in enumerate(d['pages']):
 if index:doc.add_page_break()
 if index==0:
  title=doc.add_paragraph(d['title'],'Title');title.alignment=WD_ALIGN_PARAGRAPH.CENTER
  p=paragraph('Báo cáo số liệu và mô hình — chốt ngày '+d['date'],9.5);p.alignment=WD_ALIGN_PARAGRAPH.CENTER
 doc.add_heading(page['heading'],level=1)
 for b in page['blocks']:
  kind=b['type']
  if kind=='p':paragraph(b['text'],10.4 if index==4 else 11)
  elif kind=='note':paragraph(b['text'],10.2,note=True)
  elif kind=='h':doc.add_heading(b['text'],level=2)
  elif kind=='table':table(b,index)
  elif kind=='eq':formula(b['id'])
  elif kind=='references':
   for ref in d['references']:
    p=doc.add_paragraph();p.paragraph_format.space_after=Pt(5);p.paragraph_format.left_indent=Cm(.65);p.paragraph_format.first_line_indent=Cm(-.65)
    mark=OxmlElement('w:bookmarkStart');mark.set(qn('w:id'),str(ref['id']));mark.set(qn('w:name'),'ref'+str(ref['id']));p._p.append(mark)
    put(p,'['+str(ref['id'])+'] '+ref['text']+' ',10.2);link(p,ref.get('link_label','Nguồn'),target=ref['url'],size=10.2)
    end=OxmlElement('w:bookmarkEnd');end.set(qn('w:id'),str(ref['id']));p._p.append(end)
doc.core_properties.title=d['title'];doc.core_properties.subject='Bài toán, nghiên cứu liên quan, đóng góp, mô hình và số liệu ZC702'
doc.core_properties.author='Dự án ZC702';doc.save(DOCX)
readback=Document(DOCX);xml=readback._element.xml
assert xml.count('<m:oMath>')==9
assert len(readback.tables)==7,len(readback.tables)
assert len(d['references'])==10
print(json.dumps({'docx':str(DOCX),'pages_intended':5,'native_equations':9,'tables':len(readback.tables),'references':10,'audited_files':len(d['review']['audit']),'feature_docs':len(features)},ensure_ascii=True))