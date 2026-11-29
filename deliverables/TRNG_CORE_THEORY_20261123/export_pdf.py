"""Render the DOCX content to a standalone PDF without requiring Word."""
from pathlib import Path
from html import escape
from zipfile import ZipFile
import xml.etree.ElementTree as ET
import unicodedata
import json
import pymupdf as fitz

root = Path(__file__).resolve().parent
ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
      'a': 'http://schemas.openxmlformats.org/drawingml/2006/main',
      'r': 'http://schemas.openxmlformats.org/officeDocument/2006/relationships'}
with ZipFile(root/'TRNG_LY_THUYET_COT_LOI.docx') as z:
    body = ET.fromstring(z.read('word/document.xml')).find('w:body', ns)
    rels = {r.get('Id'):r.get('Target') for r in ET.fromstring(z.read('word/_rels/document.xml.rels'))}
    images={}
    for rid,target in rels.items():
        if target.startswith('media/'):
            name='pdf_'+Path(target).name
            (root/name).write_bytes(z.read('word/'+target))
            images[rid]=name
pages = [[]]
for item in body:
    if item.tag.endswith('}p'):
        for blip in item.findall('.//a:blip',ns):
            name=images[blip.get('{'+ns['r']+'}embed')]
            pages[-1].append(f'<p class="figure"><img src="{name}" style="width: 100%;"/></p>')
        if any(b.get('{'+ns['w']+'}type') == 'page' for b in item.findall('.//w:br', ns)):
            pages.append([])
            continue
        text = ''.join((e.text or '') if e.tag == '{'+ns['w']+'}t' else '\n'
                       for e in item.iter() if e.tag in ('{'+ns['w']+'}t','{'+ns['w']+'}br'))
        if not text:
            continue
        sty = item.find('w:pPr/w:pStyle', ns)
        style = sty.get('{'+ns['w']+'}val') if sty is not None else ''
        tag = 'h1' if style == 'Title' else 'h2' if style == 'Heading1' else 'h3' if style == 'Heading2' else 'p'
        if text.startswith('['):
            # References use compact labels and clickable destinations in HTML.
            title, url = text.split('https://',1)
            html = f'<p class="ref">{escape(title)}<br/>{escape("https://"+url).replace("/", "/&#8203;").replace("-", "-&#8203;")}</p>'
        else:
            html = f'<{tag}>{escape(text).replace(chr(10), "<br/>")}</{tag}>'
        pages[-1].append(html)
    elif item.tag.endswith('}tbl'):
        rows=[]
        for row in item.findall('w:tr',ns):
            cells=[''.join(t.text or '' for t in c.findall('.//w:t',ns)) for c in row.findall('w:tc',ns)]
            rows.append('<tr>'+''.join('<td>'+escape(v)+'</td>' for v in cells)+'</tr>')
        pages[-1].append('<table>'+''.join(rows)+'</table>')
css = '''
@font-face {font-family: Theory; src: url(times.ttf);}
@font-face {font-family: Theory; font-weight: bold; src: url(timesbd.ttf);}
body {font-family: Theory; font-size: 12pt; line-height: 1.12; margin: 0;}
h1 {font-size: 19pt; margin: 0 0 9pt;}
h2 {font-size: 15pt; margin: 0 0 9pt;}
h3 {font-size: 12pt; margin: 9pt 0 4pt;}
p {margin: 0 0 6pt;}
table {border-collapse: collapse; width: 100%; margin: 4pt 0;}
td {border: 0.5pt solid #555; padding: 4pt; font-size: 10pt;}
.ref {font-size: 9pt; margin-bottom: 4pt;}
.figure {margin: 4pt 0;}
'''
pdf = root/'TRNG_LY_THUYET_COT_LOI.pdf'
writer = fitz.DocumentWriter(str(pdf))
counts=[]
archive=fitz.Archive('C:/Windows/Fonts')
archive.add(str(root))
for html in pages:
    story = fitz.Story(html='<html><body>'+''.join(html)+'</body></html>',user_css=css,archive=archive)
    more=True;count=0
    while more:
        device=writer.begin_page(fitz.Rect(0,0,595.276,841.89))
        more,filled=story.place(fitz.Rect(52,45,543,794))
        story.draw(device)
        writer.end_page();count+=1
        if count > 5:
            raise RuntimeError('Unexpected overflow')
    counts.append(count)
writer.close()
del writer
doc=fitz.open(pdf)
for i,page in enumerate(doc):
    page.insert_text((380,818),f'QKD-1 | TRNG | {i+1}/{len(doc)}',fontsize=9)
doc.save(root/'theory_numbered.pdf')
doc.close()
# Readers in the IDE may allow writes but deny replacing an open file.
pdf.write_bytes((root/'theory_numbered.pdf').read_bytes())
with fitz.open(pdf) as result:
    for i,page in enumerate(result):
        page.get_pixmap(matrix=fitz.Matrix(1,1)).save(root/f'preview_{i+1}.png')
    print('PDF_PAGES',len(result),'SECTION_PAGE_COUNTS',counts)
    content=unicodedata.normalize('NFC',' '.join(''.join(p.get_text() for p in result).split()))
    checks={word: word in content for word in ('ngẫu nhiên','timestamp','STM32')}
    print('PDF_TEXT_CHECKS', json.dumps(checks, ensure_ascii=True))
    assert all(checks.values()), 'Missing expected text in exported PDF'
