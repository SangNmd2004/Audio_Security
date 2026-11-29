from pathlib import Path
import sys,tempfile,json
sys.path.insert(0,str(Path(tempfile.gettempdir())/"zc702_report_pdfdeps"))
from docx import Document
from docx.shared import Pt,Cm
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle,PageBreak
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
import fitz

OUT=Path(__file__).resolve().parent
pdfmetrics.registerFont(TTFont('VN','C:/Windows/Fonts/times.ttf'))
pdfmetrics.registerFont(TTFont('VNB','C:/Windows/Fonts/timesbd.ttf'))
normal=ParagraphStyle('body',fontName='VN',fontSize=10.5,leading=14,spaceAfter=7)
heading=ParagraphStyle('head',parent=normal,fontName='VNB',fontSize=12,spaceBefore=8)
title=ParagraphStyle('title',parent=heading,fontSize=16,leading=20,spaceAfter=12)
doc=Document();sec=doc.sections[0];sec.top_margin=sec.bottom_margin=Cm(1.6)
sec.left_margin=sec.right_margin=Cm(1.8)
style=doc.styles['Normal'];style.font.name='Times New Roman';style.font.size=Pt(11)
style.paragraph_format.space_after=Pt(6)
story=[]
def para(text,kind='body'):
    style={'body':normal,'head':heading,'title':title}[kind]
    story.append(Paragraph(text,style))
    q=doc.add_paragraph();r=q.add_run(text);r.bold=kind!='body'
    if kind=='title':r.font.size=Pt(16)
def table(rows,widths):
    data=[[Paragraph(str(c),normal) for c in row] for row in rows]
    t=Table(data,colWidths=widths,repeatRows=1,hAlign='LEFT')
    t.setStyle(TableStyle([('GRID',(0,0),(-1,-1),.4,colors.grey),('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e9eff7')),('VALIGN',(0,0),(-1,-1),'TOP'),('TOPPADDING',(0,0),(-1,-1),4),('BOTTOMPADDING',(0,0),(-1,-1),2)]))
    story.extend([t,Spacer(1,8)])
    wt=doc.add_table(rows=1,cols=len(rows[0]));wt.style='Table Grid'
    for c,v in zip(wt.rows[0].cells,rows[0]):c.text=str(v)
    for row in rows[1:]:
        for c,v in zip(wt.add_row().cells,row):c.text=str(v)
    for row in wt.rows:
        for cell in row.cells:
            for pp in cell.paragraphs:
                for rr in pp.runs:rr.font.size=Pt(10)
    doc.add_paragraph()

for item in json.loads((OUT/'summary_content.json').read_text(encoding='utf-8')):
    kind=item.get('type','body')
    if kind=='pagebreak':story.append(PageBreak());doc.add_page_break()
    elif kind=='table':table(item['rows'],item['widths'])
    else:para(item['text'],kind)
name='TONG_HOP_KET_QUA_DOI_CHUNG_ZC702_20261126'
doc.save(OUT/(name+'.docx'))
SimpleDocTemplate(str(OUT/(name+'.pdf')),pagesize=A4,rightMargin=42,leftMargin=42,topMargin=34,bottomMargin=34).build(story)
f=fitz.open(OUT/(name+'.pdf'))
print('SUMMARY_PDF_PAGES',len(f))
for i,page in enumerate(f):
    text=page.get_text();assert text.strip() and '?'*3 not in text;print('PAGE',i+1,'characters',len(text))
assert len(f)==2,'Summary should be2pages'
