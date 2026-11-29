"""An illustrated, beginner friendly explanation of TRNG bit generation."""
from pathlib import Path
from docx import Document
from docx.shared import Cm, Pt, RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from theory_details import add_details

ROOT=Path(__file__).resolve().parent
doc=Document();sec=doc.sections[0]
sec.page_width,sec.page_height=Cm(21),Cm(29.7)
sec.top_margin,sec.bottom_margin=Cm(1.6),Cm(1.6)
sec.left_margin,sec.right_margin=Cm(2),Cm(2)
normal=doc.styles['Normal'];normal.font.name='Times New Roman';normal.font.size=Pt(12)
normal.paragraph_format.line_spacing=1.08;normal.paragraph_format.space_after=Pt(6)
for name,size in [('Title',20),('Heading 1',15),('Heading 2',13)]:
    st=doc.styles[name];st.font.name='Times New Roman';st.font.size=Pt(size)
    st.font.color.rgb=RGBColor(0,0,0)
    st.paragraph_format.space_before=Pt(8);st.paragraph_format.space_after=Pt(5)


def p(s): return doc.add_paragraph(s)
def h(s): return doc.add_heading(s,2)
def fig(name,caption):
    para=doc.add_paragraph();para.alignment=1
    para.add_run().add_picture(str(ROOT/name),width=Cm(17))
    para=doc.add_paragraph(caption);para.alignment=1
    for r in para.runs: r.italic=True;r.font.size=Pt(10)


doc.add_heading('BIT NGẪU NHIÊN ĐƯỢC TẠO RA THẾ NÀO?',0)
p('Sơ đồ tổng thể và nguyên lý từng khối • FPGA và STM32 • QKD-1')
h('1. Ý tưởng chung')
p('TRNG đo một biến động vật lý khó đoán, rồi chuyển kết quả đo thành bit 0 hoặc 1. Với hướng jitter, biến động đó là việc cạnh xung đến sớm hoặc muộn một chút. Jitter nghĩa là độ lệch thời gian của cạnh xung. [1, 2]')
h('2. FPGA: từ dao động vòng đến bit')
fig('fpga_tao_bit.png','Hình 1. Luồng tạo bit và ví dụ lấy mẫu gần cạnh xung; các bit chỉ để minh họa.')
for title,text in [
    ('Bước 1 — Tạo dao động vòng (RO).','Các cổng đảo nối thành vòng làm tín hiệu đổi mức liên tục. Nhiễu vật lý khiến thời điểm đổi mức lệch nhẹ; bản thân xung tuần hoàn chưa đủ tạo sự ngẫu nhiên.'),
    ('Bước 2 — Kết hợp các RO.','XOR trộn tín hiệu từ nhiều RO. Việc này có thể hỗ trợ thiết kế nguồn, nhưng không bảo đảm các RO độc lập hoặc đầu ra đủ entropy.'),
    ('Bước 3 — Lấy mẫu.','Một clock khác quyết định lúc đọc tín hiệu. Mức thấp được ghi là 0, mức cao là 1. Khi cạnh xung lệch quanh thời điểm đọc, kết quả có thể thay đổi như hình.'),
    ('Bước 4 — Ghép thành chuỗi bit.','Lặp lại phép lấy mẫu để nhận các bit thô. Sau kiểm tra, hệ thống ghép các bit thành byte/word để lưu hoặc gửi lên PC.'),
]: p(title+' '+text)
p('Điểm cần nhớ: nguồn ngẫu nhiên nằm ở phần jitter khó dự đoán. Clock lấy mẫu và phép XOR giúp biến đổi, thu nhận tín hiệu đó. [2, 3]')

doc.add_page_break()
doc.add_heading('STM32: ĐO THỜI GIAN RỒI TRÍCH BIT',1)
p('Phần dưới minh họa hướng dùng timer để khảo sát jitter. Đây là nguyên lý, chưa chỉ định nguồn clock, timer hoặc chân cho board cụ thể.')
fig('stm32_tao_bit.png','Hình 2. Từ timestamp đến bit thấp; số tick và chuỗi bit là ví dụ tự dựng.')
h('3. Hiểu từng khối')
for title,text in [
    ('Nguồn sự kiện có jitter.','Cần một nguồn cạnh xung có biến động vật lý có thể đo được. Không được tự coi xung chia từ cùng clock là nguồn ngẫu nhiên.'),
    ('Chốt timer.','Timer giống chiếc đồng hồ đếm rất nhanh. Khi có cạnh xung, ghi lại số đếm hiện tại, gọi là timestamp. Nếu đường phần cứng phù hợp, input capture chốt số đếm tại cạnh.'),
    ('Tính khoảng cách.','Lấy timestamp sau trừ timestamp trước để biết số tick giữa hai sự kiện. Cần xử lý trường hợp counter quay vòng; nếu có nhiều vòng phải đếm overflow.'),
    ('Trích một bit.','Một cách khảo sát đơn giản là lấy bit thấp nhất của khoảng cách: số chẵn → 0, số lẻ → 1. Vì vậy 1000, 1001, 1000, 999 cho 0, 1, 0, 1.'),
]: p(title+' '+text)
h('4. Khi nào cách này mới có ý nghĩa?')
p('Khoảng thời gian phải chứa biến động vật lý khó dự đoán và timer phải đủ độ phân giải để nhìn thấy nó. Lấy LSB của counter chạy đều có thể chỉ tạo chuỗi lặp. Ví dụ trên giải thích phép trích bit, không chứng minh bit đó ngẫu nhiên. [2]')
p('Giữ timestamp gốc để kiểm tra nguồn biến động. Ngắt/DMA giúp nhận dữ liệu; đọc timer trong ISR còn chịu độ trễ phần mềm, không tương đương với chốt input capture.')
h('5. Nếu STM32 có ngoại vi RNG tích hợp?')
p('Khi chip có RNG phần cứng, luồng đơn giản là: nguồn nhiễu bên trong → xử lý RNG → phần mềm đọc dữ liệu và kiểm cờ lỗi. STM32F103C8 không có ngoại vi này; cần nguồn đo khả thi riêng. Phải tra đúng mã chip trước khi chọn phương án. [4, 5]')

doc.add_page_break()
doc.add_heading('TỪ BIT THÔ ĐẾN DỮ LIỆU SỬ DỤNG',1)
fig('kiem_tra_bit.png','Hình 3. Luồng nguyên lý sau lấy mẫu; hậu xử lý chỉ xuất hiện khi thiết kế thực sự có.')
h('6. Vì sao cần kiểm tra nguồn?')
p('Nguồn có thể bị đứng ở 0/1 hoặc lệch mạnh. RCT theo dõi một giá trị lặp quá lâu; APT theo dõi một giá trị chiếm tỷ lệ quá cao trong cửa sổ. Ngưỡng phải được chọn theo đánh giá nguồn. Khi có lỗi, chặn công bố dữ liệu và lưu trạng thái lỗi. [1]')
h('7. Hậu xử lý làm gì?')
p('Hậu xử lý/conditioning xử lý các mẫu thô theo thiết kế để có đầu ra phù hợp. Nó không biến dữ liệu hoàn toàn dự đoán được thành entropy thật. Không mặc định rằng hệ thống đã có hash hoặc bộ trích xuất nếu chưa triển khai. [1]')
h('8. So sánh để dễ nhớ')
t=doc.add_table(rows=1,cols=3);t.style='Table Grid'
for c,s in zip(t.rows[0].cells,['Câu hỏi','FPGA / RO','STM32 / timer']): c.text=s
for row in [
    ('Đo cái gì?','Mức tín hiệu RO tại lúc lấy mẫu','Thời gian giữa các sự kiện'),
    ('Tạo bit thế nào?','Đọc thấp → 0; cao → 1','Ví dụ: khoảng cách chẵn → 0; lẻ → 1'),
    ('Nguồn khó đoán ở đâu?','Phần jitter vật lý của RO','Phần biến động vật lý trong thời gian đo'),
]:
    for c,s in zip(t.add_row().cells,row): c.text=s
h('9. Ba điều cần nhớ khi báo cáo')
p('• Có 50% số bit 1 chưa đủ: chuỗi 010101… vẫn đoán được.\n• PASS kiểm thử không tự chứng minh an toàn mật mã; cần đánh giá nguồn và entropy. [6]\n• FIFO, RAM, UART và DMA lưu/chuyển dữ liệu; chúng không tự tạo entropy.')
add_details(doc)
doc.add_page_break()
doc.add_heading('TÀI LIỆU THAM KHẢO',1)
sources=[
    ('[1] NIST SP 800-90B — Entropy sources','https://csrc.nist.gov/pubs/sp/800/90/b/final'),
    ('[2] Baudet và cộng sự — Oscillator-based RNGs','https://eprint.iacr.org/2009/299'),
    ('[3] neoTRNG — Nguyên lý RO và lấy mẫu','https://github.com/stnolting/neoTRNG'),
    ('[4] ST AN4230 — Tổng quan RNG','https://www.st.com/resource/en/application_note/an4230-random-number-generation-validation-using-nist-statistical-test-suite-for-stm32-microcontrollers-stmicroelectronics.pdf'),
    ('[5] ST DS5319 — STM32F103x8/xB','https://www.st.com/resource/en/datasheet/stm32f103c8.pdf'),
    ('[6] NIST SP 800-22 — Giới hạn kiểm thử','https://csrc.nist.gov/pubs/sp/800/22/r1/upd1/final'),
    ('[7] Analog Devices AN-1120 — Nguồn nhiễu nội tại và bên ngoài','https://www.analog.com/en/resources/app-notes/an-1120.html'),
    ('[8] Toshiba — Metastability và đồng bộ tín hiệu','https://toshiba.semicon-storage.com/eu/semiconductor/knowledge/e-learning/cmos-logic-usage-considerations/usage-11.html'),
    ('[9] ST AN4776 — Timer và input capture','https://www.st.com/resource/en/application_note/an4776-generalpurpose-timer-cookbook-stmicroelectronics.pdf'),
]
for title,url in sources:
    para=p(title+'\n'+url);para.paragraph_format.space_after=Pt(3)
    for r in para.runs: r.font.size=Pt(9)
footer=sec.footer.paragraphs[0];footer.alignment=2
footer.add_run('QKD-1 • TRNG qua sơ đồ khối | ')
field=OxmlElement('w:fldSimple');field.set(qn('w:instr'),'PAGE');footer._p.append(field)
doc.save(ROOT/'TRNG_LY_THUYET_COT_LOI.docx')
print('ILLUSTRATED_DOCX_CREATED')
