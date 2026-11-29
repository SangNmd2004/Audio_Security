"""Build the report from UTF-8 Markdown; no Unicode code piped via PowerShell."""
from pathlib import Path
import re
from docx import Document
from docx.shared import Cm, Pt, RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'docs/tasks/QKD1-PROGRESS-REPORT-20261101-08.md'
OUTPUT = ROOT / 'deliverables/QKD1_Progress_Report_01-08_11_2026_v3.docx'


def build():
    doc = Document()
    section = doc.sections[0]
    section.page_width, section.page_height = Cm(21), Cm(29.7)
    section.top_margin = section.bottom_margin = Cm(2)
    section.left_margin, section.right_margin = Cm(2.5), Cm(2)
    for name in ['Normal', 'List Bullet']:
        style = doc.styles[name]
        style.font.name = 'Times New Roman'
        style.font.size = Pt(12)
        style.element.get_or_add_rPr().rFonts.set(qn('w:eastAsia'), 'Times New Roman')
        style.paragraph_format.line_spacing = 1.08
        style.paragraph_format.space_after = Pt(5)

    def rich(p, text):
        for part in re.split(r'(\*\*.*?\*\*|`[^`]*`|\[[^\]]+\]\([^)]+\))', text):
            if not part:
                continue
            match = re.fullmatch(r'\[([^\]]+)\]\(([^)]+)\)', part)
            if match:
                label, target = match.groups()
                if target.startswith('https://'):
                    link = OxmlElement('w:hyperlink')
                    rid = doc.part.relate_to(target, 'http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink', is_external=True)
                    link.set(qn('r:id'), rid)
                    run = OxmlElement('w:r')
                    props = OxmlElement('w:rPr')
                    fonts = OxmlElement('w:rFonts')
                    fonts.set(qn('w:ascii'), 'Times New Roman')
                    fonts.set(qn('w:hAnsi'), 'Times New Roman')
                    props.append(fonts)
                    run.append(props)
                    t = OxmlElement('w:t')
                    t.text = label
                    run.append(t)
                    link.append(run)
                    p._p.append(link)
                else:
                    p.add_run(label)
            elif part.startswith('**'):
                p.add_run(part[2:-2]).bold = True
            elif part.startswith('`'):
                p.add_run(part[1:-1])
            else:
                p.add_run(part)

    def paragraph(text, heading=False, bullet=False):
        p = doc.add_paragraph(style='List Bullet' if bullet else 'Normal')
        rich(p, text)
        if heading:
            p.paragraph_format.keep_with_next = True
            p.paragraph_format.space_before = Pt(9)
            for run in p.runs:
                run.bold = True
        return p

    lines = SOURCE.read_text(encoding='utf-8').splitlines()
    i = 0
    while i < len(lines):
        line = lines[i].strip()
        if not line or line.startswith('>') or '[CHÈN HÌNH' in line or line.startswith('**Hình:**'):
            i += 1
            continue
        if line.startswith('|'):
            rows = []
            while i < len(lines) and lines[i].strip().startswith('|'):
                row = [x.strip() for x in lines[i].strip().strip('|').split('|')]
                if not all(re.fullmatch(r':?-+:?', x) for x in row):
                    rows.append(row)
                i += 1
            if rows[0][0] == 'Họ và tên':
                for row in rows[1:]:
                    paragraph(row[0] + ' - ' + row[1])
                continue
            table = doc.add_table(rows=0, cols=len(rows[0]))
            table.style = 'Table Grid'
            table.autofit = False
            widths = ([3.6, 7.1, 5.8] if len(rows[0]) == 3 else
                      [2.2, 4.5, 2.6, 4.1, 3.1] if len(rows[0]) == 5 else
                      [16.5 / len(rows[0])] * len(rows[0]))
            for col, width in zip(table.columns, widths):
                col.width = Cm(width)
            for index, row in enumerate(rows):
                cells = table.add_row().cells
                for col, text in enumerate(row):
                    cells[col].width = Cm(widths[col])
                    p = cells[col].paragraphs[0]
                    p.paragraph_format.line_spacing = 1.0
                    p.paragraph_format.space_after = Pt(4)
                    p.paragraph_format.keep_with_next = index < len(rows) - 1
                    rich(p, text)
                    for run in p.runs:
                        run.font.size = Pt(11)
                        if index == 0:
                            run.bold = True
                pr = table.rows[-1]._tr.get_or_add_trPr()
                pr.append(OxmlElement('w:cantSplit'))
                if index == 0:
                    pr.append(OxmlElement('w:tblHeader'))
            paragraph('')
            continue
        if line.startswith('#'):
            text = re.sub(r'^#+\s*', '', line)
            paragraph(text, heading=True)
        elif line.startswith('- '):
            paragraph(line[2:], bullet=True)
        else:
            if line.startswith('**Members'):
                line = '**Members:**'
            if not line.startswith('**'):
                while i + 1 < len(lines):
                    following = lines[i+1].strip()
                    if not following or following.startswith(('#','|','- ','>','**')):
                        break
                    line += ' ' + following
                    i += 1
            paragraph(line)
        i += 1
    doc.core_properties.title = 'QKD-1 Progress Report 01–08/11/2026'
    doc.core_properties.author = 'Nguyễn Minh Sang; Nguyễn Đức Bách'
    doc.save(OUTPUT)
    reopened = Document(OUTPUT)
    text = '\n'.join(p.text for p in reopened.paragraphs)
    text += '\n'.join(c.text for table in reopened.tables for row in table.rows for c in row.cells)
    assert '?' not in text.replace('progress?', 'progress'), 'Unexpected question-mark replacement in report'
    for required in ['Kĩ thuật vi xử lí', 'Nguyễn Minh Sang', 'Nguyễn Đức Bách', 'Tóm tắt tiến độ hiện tại', '173.955']:
        assert required in text, required
    assert '[CHÈN' not in text
    print('DOCX_UTF8_CHECK_PASS:', OUTPUT)
    print('Paragraphs:', len(reopened.paragraphs), 'Tables:', len(reopened.tables))


if __name__ == '__main__':
    build()
