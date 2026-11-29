import json,csv,hashlib
from pathlib import Path
from docx import Document
from docx.shared import Cm,Pt,RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.opc.constants import RELATIONSHIP_TYPE as RT
from docx.enum.text import WD_ALIGN_PARAGRAPH
HERE=Path(__file__).parent;ROOT=HERE.parent.parent
DATA=HERE/'research_data.json';data=json.loads(DATA.read_text(encoding='utf-8'))
DOCX=HERE/'KE_HOACH_NGHIEN_CUU_DOI_CHUNG_ZC702_20261125.docx'
rows=[]
for metric,value,unit,loc,note in data['paper1_metrics']:
 rows.append({'status':'PUBLISHED' if value is not None else 'NOT_REPORTED','source_id':'P1','object':'paper_BPSK_DDS_core','metric':metric,'value':value if value is not None else '', 'unit':unit,'method':'paper tool/simulation report; see note','date':'2022-04-11','scope':'component, not complete secure audio system','source_location':loc,'source_url':data['references'][0]['url'],'note':note})
base_path=ROOT/'reports/priority_validation_20261119/baseline_resources.json';base=json.loads(base_path.read_text())
for name,v in base['resources'].items():
 rows.append({'status':'PRIOR_TOOL','source_id':'LOCAL_20261119','object':'full_SG_baseline','metric':name,'value':v['used'],'unit':'BRAM tile' if name=='Block RAM Tile' else 'resource','method':'Vivado prior baseline report','date':'2026-11-19','scope':'full design incl. existing debug','source_location':str(base_path),'source_url':'','note':'Not directly rankable against paper component'})
summary_path=ROOT/'reports/system_summary_20261119/summary.json';s=json.loads(summary_path.read_text())
for key in ['successful_new_runs','controlled_negative_tests','unplanned_mount_failures','successful_rekey_events_today','unique_verified_wavs','sample_comparisons']:
 rows.append({'status':'PRIOR_BOARD','source_id':'LOCAL_20261119','object':'existing_integration_campaign','metric':key,'value':s[key],'unit':'count','method':'receipt/PC verification aggregation','date':'2026-11-19','scope':'one-board digital loopback; repeated input data','source_location':str(summary_path),'source_url':'','note':'Not a measurement against paper baseline'})
for p in [10,28]:
 rows.append({'status':'DERIVED_DESIGN','source_id':'PROPOSAL','object':'DDS_at_200MHz','metric':'frequency_step_P'+str(p),'value':200000000/(2**p),'unit':'Hz','method':'fclk/2^P','date':'2026-11-25','scope':'nominal digital step, not measured RF accuracy','source_location':'Plan p.5/9','source_url':data['references'][10]['url'],'note':'Same ROM-address width does not imply same SFDR'})
for name in ['B0','B1','B0x','B1x','S0','S1','S2']:
 rows.append({'status':'PLANNED_NO_NEW_MEASUREMENT','source_id':'PROPOSAL','object':name,'metric':'comparison_result','value':'','unit':'','method':'Pending gates G0-G6','date':'2026-11-25','scope':'See controlled profile definitions','source_location':'Plan p.4-8','source_url':'','note':'Blank means not measured, not zero'})
with (HERE/'reported_metrics.csv').open('w',newline='',encoding='utf-8-sig') as fh:
 w=csv.DictWriter(fh,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
doc=Document();sec=doc.sections[0];sec.page_width=Cm(21);sec.page_height=Cm(29.7)
sec.top_margin=Cm(1.55);sec.bottom_margin=Cm(1.55);sec.left_margin=Cm(1.65);sec.right_margin=Cm(1.65);sec.header_distance=Cm(.65);sec.footer_distance=Cm(.65)
st=doc.styles['Normal'];st.font.name='Times New Roman';st.font.size=Pt(11);st.paragraph_format.space_after=Pt(5);st.paragraph_format.line_spacing=1.05
for name,size in [('Title',15),('Heading 1',13),('Heading 2',11.5)]:
 st=doc.styles[name];st.font.name='Times New Roman';st.font.size=Pt(size);st.font.color.rgb=RGBColor.from_string('17365D');st.paragraph_format.space_before=Pt(7);st.paragraph_format.space_after=Pt(5);st.paragraph_format.keep_with_next=True
h=sec.header.paragraphs[0];h.text='ZC702  |  NGHIÊN CỨU ĐỐI CHỨNG VÀ KẾ HOẠCH THÍ NGHIỆM'
for r in h.runs:r.font.size=Pt(8);r.font.color.rgb=RGBColor.from_string('666666')
f=sec.footer.paragraphs[0];f.alignment=WD_ALIGN_PARAGRAPH.RIGHT;f.add_run('25/11/2026  |  ')
for instruction in ['PAGE','NUMPAGES']:
 if instruction=='NUMPAGES':f.add_run(' / ')
 x=OxmlElement('w:fldSimple');x.set(qn('w:instr'),instruction);f._p.append(x)
for r in f.runs:r.font.size=Pt(8)
def link(par,label,url=None,anchor=None,size=10):
 h=OxmlElement('w:hyperlink')
 if url:h.set(qn('r:id'),par.part.relate_to(url,RT.HYPERLINK,is_external=True))
 if anchor:h.set(qn('w:anchor'),anchor)
 r=OxmlElement('w:r');pr=OxmlElement('w:rPr');z=OxmlElement('w:color');z.set(qn('w:val'),'245B8A');pr.append(z);z=OxmlElement('w:sz');z.set(qn('w:val'),str(round(size*2)));pr.append(z);r.append(pr);t=OxmlElement('w:t');t.text=label;r.append(t);h.append(r);par._p.append(h)
def put(par,text,size=11):
 import re
 start=0
 for m in re.finditer(r'\[(\d+)\]',text):
  par.add_run(text[start:m.start()]);link(par,m.group(),anchor='ref'+m.group(1),size=size);start=m.end()
 par.add_run(text[start:])
 for r in par.runs:r.font.size=Pt(size)
def para(text,size=11,bullet=False):
 p=doc.add_paragraph(style='List Bullet' if bullet else None);put(p,text,size);return p

def table(b,index):
 t=doc.add_table(rows=1,cols=len(b['headers']));t.style='Table Grid';t.autofit=False
 for c,width in zip(t.columns,b['widths']):c.width=Cm(width)
 for j,text in enumerate(b['headers']):put(t.rows[0].cells[j].paragraphs[0],text,10)
 for values in b['rows']:
  cells=t.add_row().cells
  for j,text in enumerate(values):put(cells[j].paragraphs[0],text,9.7 if index in [1,7] else 10)
 for ri,row in enumerate(t.rows):
  row._tr.get_or_add_trPr().append(OxmlElement('w:cantSplit'))
  for j,cell in enumerate(row.cells):
   cell.width=Cm(b['widths'][j]);prop=cell._tc.get_or_add_tcPr();m=OxmlElement('w:tcMar')
   for side in ['top','bottom','left','right']:
    x=OxmlElement('w:'+side);x.set(qn('w:w'),'60');x.set(qn('w:type'),'dxa');m.append(x)
   prop.append(m)
   for p in cell.paragraphs:
    p.paragraph_format.space_after=Pt(1);p.paragraph_format.line_spacing=1.02
    if ri==0:
     for r in p.runs:r.bold=True
   if ri==0:
    x=OxmlElement('w:shd');x.set(qn('w:fill'),'EAF0F7');prop.append(x)
 t.rows[0]._tr.get_or_add_trPr().append(OxmlElement('w:tblHeader'))
 p=doc.add_paragraph();p.paragraph_format.space_after=Pt(0);p.paragraph_format.line_spacing=Pt(3);p.add_run(' ').font.size=Pt(3)

for i,page in enumerate(data['pages']):
 if i:doc.add_page_break()
 if i==0:
  p=doc.add_paragraph(data['title'],'Title');p.alignment=WD_ALIGN_PARAGRAPH.CENTER
  para('Bản kế hoạch thực nghiệm • 25/11/2026 • Số liệu đối chứng mới chưa được đo',9.5)
 doc.add_heading(page['title'],1)
 for b in page['blocks']:
  kind=b['type']
  if kind=='p':para(b['text'])
  elif kind=='h':doc.add_heading(b['text'],2)
  elif kind=='note':para(b['text'],10)
  elif kind=='callout':
   p=para(b['text'],11)
   for r in p.runs:r.bold=True
  elif kind=='list':
   for item in b['items']:para(item,10.8,True)
  elif kind=='table':table(b,i)
  elif kind=='references':
   for ref in data['references']:
    p=doc.add_paragraph();p.paragraph_format.left_indent=Cm(.65);p.paragraph_format.first_line_indent=Cm(-.65);p.paragraph_format.space_after=Pt(4)
    mark=OxmlElement('w:bookmarkStart');mark.set(qn('w:id'),str(ref['id']));mark.set(qn('w:name'),'ref'+str(ref['id']));p._p.append(mark)
    put(p,f"[{ref['id']}] {ref['label']}. {ref['title']}. {ref['venue']}. ",9.7)
    label=ref['url'].replace('https://doi.org/','doi:') if 'doi.org/' in ref['url'] else 'Nguồn gốc'
    link(p,label,url=ref.get('primary_url',ref['url']),size=9.3)
    end=OxmlElement('w:bookmarkEnd');end.set(qn('w:id'),str(ref['id']));p._p.append(end)
doc.core_properties.title=data['title'];doc.core_properties.subject='Tái dựng bài báo và so sánh có kiểm soát trên ZC702';doc.core_properties.author='Dự án ZC702'
doc.save(DOCX)
assert len(rows)==44,len(rows)
print(json.dumps({'docx':str(DOCX),'planned_sections':len(data['pages']),'reference_sources':len(data['references']),'csv_rows':len(rows),'tables':len(doc.tables),'new_board_measurements':0},ensure_ascii=False))