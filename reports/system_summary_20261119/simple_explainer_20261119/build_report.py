from pathlib import Path
import json,re
from docx import Document
from docx.shared import Cm,Pt,RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.opc.constants import RELATIONSHIP_TYPE as RT
from docx.enum.text import WD_ALIGN_PARAGRAPH
from drawings import overview,flows
ROOT=Path('D:/XilinxProjects/project_3');HERE=Path(__file__).parent;OUT=HERE.parent
refs=json.loads((OUT/'rewrite_literature_20261119/content.json').read_text())['references']
s=json.loads((OUT/'summary.json').read_text());assert s['successful_rekey_events_today']==93 and s['sample_comparisons']==88682487
DOCX=OUT/'BAO_CAO_ZC702_DE_HIEU_LO_TRINH_HOAN_THANH.docx'
doc=Document();sec=doc.sections[0];sec.page_width=Cm(21);sec.page_height=Cm(29.7)
sec.top_margin=Cm(1.5);sec.bottom_margin=Cm(1.5);sec.left_margin=Cm(1.65);sec.right_margin=Cm(1.65);sec.header_distance=Cm(.65);sec.footer_distance=Cm(.65)
normal=doc.styles['Normal'];normal.font.name='Times New Roman';normal.font.size=Pt(11)
normal.paragraph_format.space_after=Pt(5);normal.paragraph_format.line_spacing=1.08
for name,size in [('Title',16),('Heading 1',13),('Heading 2',11.5)]:
 st=doc.styles[name];st.font.name='Times New Roman';st.font.size=Pt(size);st.font.color.rgb=RGBColor.from_string('245B8A');st.paragraph_format.space_before=Pt(7);st.paragraph_format.space_after=Pt(5);st.paragraph_format.keep_with_next=True
h=sec.header.paragraphs[0];h.text='ZC702 — MỤC TIÊU, BẰNG CHỨNG VÀ LUỒNG HOẠT ĐỘNG'
for r in h.runs:r.font.size=Pt(8);r.font.color.rgb=RGBColor.from_string('666666')
f=sec.footer.paragraphs[0];f.alignment=WD_ALIGN_PARAGRAPH.RIGHT;f.add_run('19/11/2026  |  ')
for field in ['PAGE','NUMPAGES']:
 if field=='NUMPAGES':f.add_run(' / ')
 n=OxmlElement('w:fldSimple');n.set(qn('w:instr'),field);f._p.append(n)
for r in f.runs:r.font.size=Pt(8)
def p(text,size=11,boldlead=None):
 par=doc.add_paragraph()
 if boldlead and text.startswith(boldlead):par.add_run(boldlead).bold=True;par.add_run(text[len(boldlead):])
 else:par.add_run(text)
 for r in par.runs:r.font.size=Pt(size)
 return par
def link(par,label,url,size=9.5):
 h=OxmlElement('w:hyperlink');h.set(qn('r:id'),par.part.relate_to(url,RT.HYPERLINK,is_external=True))
 r=OxmlElement('w:r');pr=OxmlElement('w:rPr');c=OxmlElement('w:color');c.set(qn('w:val'),'245B8A');pr.append(c);z=OxmlElement('w:sz');z.set(qn('w:val'),str(round(size*2)));pr.append(z);r.append(pr);t=OxmlElement('w:t');t.text=label;r.append(t);h.append(r);par._p.append(h)
def table(headers,rows,widths=(7,10.7),font=10.5):
 t=doc.add_table(rows=1,cols=len(headers));t.style='Table Grid';t.autofit=False
 for c,w in zip(t.columns,widths):c.width=Cm(w)
 for i,v in enumerate(headers):t.rows[0].cells[i].text=v
 for values in rows:
  cells=t.add_row().cells
  for i,v in enumerate(values):cells[i].text=v
 for ri,row in enumerate(t.rows):
  row._tr.get_or_add_trPr().append(OxmlElement('w:cantSplit'))
  for i,cell in enumerate(row.cells):
   cell.width=Cm(widths[i]);pr=cell._tc.get_or_add_tcPr();mar=OxmlElement('w:tcMar')
   for side in ['top','bottom','left','right']:
    z=OxmlElement('w:'+side);z.set(qn('w:w'),'60');z.set(qn('w:type'),'dxa');mar.append(z)
   pr.append(mar)
   for par in cell.paragraphs:
    par.paragraph_format.space_after=Pt(1);par.paragraph_format.line_spacing=1.02
    for run in par.runs:run.font.size=Pt(font);run.bold=(ri==0)
   if ri==0:
    z=OxmlElement('w:shd');z.set(qn('w:fill'),'EAF1F7');pr.append(z)
 t.rows[0]._tr.get_or_add_trPr().append(OxmlElement('w:tblHeader'))
 return t
# Page 1 — studies and purpose, with a short, explicitly scoped contribution.
doc.add_heading('TỔNG QUAN DỰ ÁN ZC702',0)
doc.add_heading('1. Các công trình nghiên cứu liên quan',1)
works=[
 ('Beritelli và cs. (2021)','FPGA Implementation of a BPSK Modulator with Frequency Hopping','Đã triển khai điều chế BPSK và nhảy tần dùng DDS trên FPGA.'),
 ('Song và cs. (2024)','Construction of secure adaptive frequency hopping sequence sets based on AES algorithm','Dùng AES để tạo chuỗi nhảy tần có khóa; hỗ trợ tập kênh thay đổi.'),
 ('Strasser và cs. (2008)','Jamming-resistant Key Establishment using Uncoordinated Frequency Hopping','Nghiên cứu cách thiết lập khóa trên kênh vô tuyến khi hai nút chưa có bí mật chung và có tác nhân gây nhiễu.'),
 ('Sattel và cs. (2023, preprint)','PQC-HA: A Framework for Prototyping and In-Hardware Evaluation of Post-Quantum Cryptography Hardware Accelerators','Kiểm tra PQC trên FPGA và đo cả chi phí giao tiếp, thay vì chỉ đo riêng lõi mật mã.'),
 ('Zhang và cs. (2025)','HySecure: FPGA-Based Hybrid Post-Quantum and Classical Cryptography Platform for End-to-End IoT Security','Tích hợp khóa cổ điển/PQC, HKDF và xác thực; kiểm lõi FPGA, mô phỏng mạng NB-IoT.'),
 ('Sunar và cs. (2007)','A Provably Secure True Random Number Generator with Built-In Tolerance to Active Attacks','Nghiên cứu nguồn ngẫu nhiên từ vòng dao động và các điều kiện để đánh giá độ an toàn.')]
t=table(['Công trình / bài báo','Nội dung chính'],[(f'[{i+1}] {a}\n{title}',what) for i,(a,title,what) in enumerate(works)],(9.1,8.6),10)
for i,row in enumerate(t.rows[1:]):
 par=row.cells[0].paragraphs[0];par.add_run('\n');link(par,refs[i].get('link_label','Xem bài báo'),refs[i]['url'],9)
doc.add_heading('2. Vì sao dự án ra đời và đề xuất đóng góp',1)
p('Mục đích. Xây dựng nền tảng audio có mã hóa, xác thực và điều khiển nhảy tần từ khóa phiên; kiểm tra các phần này phối hợp đúng khi hoạt động cùng nhau.',boldlead='Mục đích.')
p('Vì sao tích hợp và triển khai trên phần cứng? ARM quản lý khóa và tệp; FPGA xử lý luồng audio, mã hóa và chọn kênh. Ghép trên ZC702 cho phép kiểm tra ảnh hưởng thực của DMA, bộ đệm, thời điểm đổi khóa và lỗi I/O.',boldlead='Vì sao tích hợp và triển khai trên phần cứng?')
p('Đóng góp đề xuất của đồ án: ghép quản lý khóa với đường audio và nhảy tần; điều phối đổi khóa khi DMA đang chạy; xử lý tệp bằng bộ đệm cố định; xây dựng phép đo và kiểm lỗi có thể lặp lại.',boldlead='Đóng góp đề xuất của đồ án:')
p('Các thuật toán nền tảng đã có trong nghiên cứu trước. Giá trị của đồ án nằm ở cách tích hợp, điều phối và bằng chứng trên ZC702; chưa có phép so sánh để kết luận nhanh hơn CPU hoặc các công trình khác.',10)
# Page 2 — each number answers what it means.
doc.add_page_break();doc.add_heading('3. Số liệu đã thu thập và ý nghĩa',1)
p('Bộ số liệu chính được thu trên một kit ZC702, chạy tệp âm thanh và vòng kiểm nội bộ. Đối chứng là lượt chạy không đổi khóa.')
table(['Bằng chứng đã có','Ý nghĩa có thể rút ra'],[
 ('74 lượt thành công; 7 thử lỗi chủ động; 1 lỗi mount SD ngoài dự kiến.','Đã kiểm cả đường bình thường và đường lỗi; vẫn giữ lại sự cố ngoài dự kiến trong thống kê.'),
 ('93 lần đổi khóa trong các lượt thành công. Ma trận chính: 30 cặp đối chứng/đổi khóa, 90 lần đổi khóa.','Đã thử đổi khóa khi DMA đang hoạt động và kiểm kết quả đầu ra của các lượt đó.'),
 ('76 WAV; 88.682.487 phép so mẫu; 0 sai khác mô hình.','Đầu ra khớp chuỗi ADPCM/FIR dự kiến. ADPCM là nén tổn hao nên không yêu cầu đầu ra bằng PCM gốc.'),
 ('Tệp lớn: 2.497.066 mẫu. Pool TX/RX vẫn 256 KiB; 8 ca độ dài sát biên tệp đều đúng.','Có thể xử lý tệp lớn bằng luồng và bộ đệm hữu hạn, không cần nạp toàn bộ tệp vào RAM.'),
 ('1 ca MAC sai, 5 ca lỗi driver, 1 ca dừng DMA: không có WAV hoàn tất.','Trong các ca đã thử, hệ thống không công bố kết quả lỗi thành tệp hoàn chỉnh.'),
 ('Trong 30 cặp chính: worker trung vị khoảng 2,84 s ở cả hai nhóm; có lượt đổi khóa tới 3,44 s.','Có số đo xử lý theo tệp. Đây chưa phải độ trễ thoại trực tiếp; thời gian chưa gồm khởi tạo khóa và công bố tệp cuối.'),
 ('Baseline: LUT 35,15%; FF 22,53%; BRAM 6,79%; DSP 14,09%.','Thiết kế đã triển khai được trên Zynq-7020. Các số này là tài nguyên toàn thiết kế, không riêng một thuật toán.'),
 ('Bản có khối quan sát mới: setup +0,048 ns; hold +0,012 ns; DRC không có lỗi.','Kiểm thời gian của công cụ đạt trên các đường có ràng buộc. Bản quan sát này chưa được kiểm lại trên board.'),
 ('TRNG lịch sử: 2 bộ, mỗi bộ 1 triệu mẫu; ước lượng min-entropy 0,8533 và 0,8797 bit/mẫu.','Đã có dữ liệu đánh giá nguồn ngẫu nhiên; còn kiểm điều kiện môi trường và độ ổn định, chưa phải chứng nhận an toàn.'),
 ('Hopping V2 lịch sử: 3 chế độ, mỗi chế độ 1.024 hop.','Đã kiểm nhảy tần số của bản cũ. Chưa thay thế cho phép đo hopping V3/SG quanh lần đổi khóa mới.')
 ],(7.5,10.2),10.5)
doc.add_heading('Cách hiểu chung',2)
p('76 WAV gồm 74 tệp mới và 2 tệp từ ngày trước; audio được lặp lại qua nhiều lượt. Số phép so mẫu không phải số mẫu độc lập dùng để suy độ tin cậy hay độ an toàn.',10.5)
p('Đã có bằng chứng cho xử lý audio theo tệp và đổi khóa trên một kit. Còn thiếu đo thoại đúng nhịp thời gian thực, liên kết hai thiết bị và đường DAC/IF/RF. Một lỗi mount và một lần PC đọc SD lỗi chưa rõ nguyên nhân.',10.5)
# Page 3 — overview before the roles of blocks.
doc.add_page_break();doc.add_heading('4. Sơ đồ tổng quan và chức năng các khối',1)
p('Trên ZC702: ARM là phần xử lý bằng phần mềm; FPGA là phần logic xử lý theo luồng. Nhánh thu/phát trong các phép đo hiện tại nằm trên cùng một kit.')
doc.add_picture(str(overview()),width=Cm(17.7))
p('Xanh dương: đường cấp khóa. Hàng giữa: vòng xử lý audio đã đo. Nhánh xám: phần cần tiếp tục kiểm chứng, chưa phải kết quả truyền RF.',9.8)
table(['Khối','Chức năng dễ hiểu'],[
 ('RO-TRNG','Tạo nguồn ngẫu nhiên để phần mềm dùng khi tạo khóa/phiên.'),
 ('ML-KEM-768 trên ARM','Tạo bí mật phiên. Hiện KeyGen/Encaps/Decaps được tự kiểm trên một ARM, chưa bắt tay với thiết bị từ xa.'),
 ('HKDF và điều khiển ARM','Từ bí mật phiên tạo riêng khóa audio và khóa nhảy tần; chuẩn bị khóa cho lần đổi tiếp theo.'),
 ('SD, DDR và SG DMA','Đọc/ghi tệp và chuyển các khối dữ liệu giữa bộ nhớ với FPGA; quản lý bộ đệm cố định.'),
 ('ADPCM và bộ lọc FIR','Nén audio trước khi mã hóa; giải nén và lọc khi khôi phục đầu ra.'),
 ('AES-CCM','Mã hóa nội dung và tạo thẻ xác thực để phía thu phát hiện dữ liệu sai.'),
 ('Khối RX xác thực','Kiểm tra khung và thẻ xác thực; chỉ cho dữ liệu hợp lệ đi tiếp ra bộ giải nén/DMA.'),
 ('AES-PRF, CDC và DDS','Dùng khóa nhảy tần để chọn kênh; chuyển thông tin giữa hai miền clock; tạo tín hiệu số theo tần số được chọn.')
 ],(5,12.7),10.5)
p('TX = phía phát; RX = phía thu. Hai khóa có hai nhiệm vụ khác nhau: một khóa bảo vệ nội dung, một khóa điều khiển chuỗi nhảy tần.',10.5)
# Page 4 — two actual flowcharts, followed by concrete next steps.
doc.add_page_break();doc.add_heading('5. Lưu đồ mã hóa và đổi khóa',1)
doc.add_picture(str(flows()),width=Cm(17.7))
p('Lưu đồ thể hiện luồng chính, không mô tả từng chu kỳ clock. ML-KEM chạy khi tạo phiên; các lần đổi khóa trong phiên dùng HKDF. Lỗi DMA/SD hoặc xác thực được phần mềm xử lý theo nhánh dừng.',9.7)
doc.add_page_break()
roadmap=json.loads((HERE/'roadmap.json').read_text(encoding='utf-8'))
doc.add_heading(roadmap['title'],1)
p(roadmap['intro'],10.5)
table(roadmap['headers'],roadmap['steps'],(3.0,7.35,7.35),10)
doc.add_heading(roadmap['finish_heading'],2)
for item in roadmap['finish']:p(item,10)
par=p('Chuẩn tham khảo: ',9)
for i in [6,7,8,9]:
 labels={6:'ML-KEM / FIPS 203',7:'HKDF / RFC 5869',8:'CCM / SP 800-38C',9:'Nguồn ngẫu nhiên / SP 800-90B'}
 link(par,labels[i],refs[i]['url'],8.7)
 if i!=9:par.add_run(' · ')
doc.core_properties.title='Tổng quan dự án ZC702 — luồng chính và chức năng';doc.core_properties.author='Dự án ZC702'
doc.save(DOCX)
print(json.dumps({'docx':str(DOCX),'intended_pages':5,'research_works':6,'diagrams':3,'tables':len(doc.tables),'scope':'one-board digital loopback; RF and new observer board validation pending'}))