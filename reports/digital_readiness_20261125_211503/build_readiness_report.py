"""Render the bounded research scope and physical-board readiness evidence."""
from pathlib import Path
import json
from docx import Document
from docx.shared import Cm, Pt, RGBColor
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

HERE = Path(__file__).parent
data = json.loads((HERE / 'readiness.json').read_text(encoding='utf-8'))
doc = Document()
sec = doc.sections[0]
sec.page_width, sec.page_height = Cm(21), Cm(29.7)
sec.top_margin = sec.bottom_margin = Cm(1.7)
sec.left_margin = sec.right_margin = Cm(1.8)
style = doc.styles['Normal']
style.font.name, style.font.size = 'Times New Roman', Pt(11)
style.paragraph_format.space_after = Pt(6)
for name in ['Title', 'Heading 1', 'Heading 2']:
    doc.styles[name].font.name = 'Times New Roman'
    doc.styles[name].font.color.rgb = RGBColor.from_string('17365D')
sec.header.paragraphs[0].text = 'ZC702 | PHẠM VI GỌN VÀ KIỂM TRA ĐƯỜNG SỐ | 25/11/2026'
footer = sec.footer.paragraphs[0]
footer.add_run('Trang ')
field = OxmlElement('w:fldSimple')
field.set(qn('w:instr'), 'PAGE')
footer._p.append(field)


def p(text):
    doc.add_paragraph(text)


def table(headers, rows):
    t = doc.add_table(rows=1, cols=len(headers))
    t.style = 'Table Grid'
    for c, text in zip(t.rows[0].cells, headers):
        c.text = text
    for row in rows:
        for c, text in zip(t.add_row().cells, row):
            c.text = str(text)
    for row in t.rows:
        row._tr.get_or_add_trPr().append(OxmlElement('w:cantSplit'))
        for c in row.cells:
            for par in c.paragraphs:
                par.paragraph_format.space_after = Pt(3)
                for run in par.runs:
                    run.font.size = Pt(10)


doc.add_heading('Kế hoạch gọn: một bài đối chứng', 0)
p('Quyết định: chỉ tái dựng một bài BPSK/DDS nhảy tần. Trước khi thu số liệu đối chứng, kiểm tra lại hệ thống số hiện có trên ZC702. Chưa đi qua DAC và LO.')
doc.add_heading('1. Bài được chọn', 1)
p('Beritelli và cộng sự, “FPGA Implementation of a BPSK Modulator with Frequency Hopping”, ICYRIME 2021; kỷ yếu xuất bản 11/04/2022. Cùng họ Zynq-7020 và liên quan trực tiếp đến BPSK/DDS của dự án [1,2].')
p('Bài mô tả bộ tích lũy pha 10-bit, ROM sin 1.024 × 10-bit và BPSK bằng lệch pha 0/π. Tuning word là đầu vào; không gán một bộ PRF/LFSR do mình thêm thành thuật toán của tác giả.')
p('Chưa tìm được liên kết RTL tác giả trong bài và metadata đã kiểm. Sẽ tái dựng theo mô tả, ghi rõ lượng tử hóa, reset, thứ tự cập nhật và độ trễ do mình lựa chọn; không gọi đó là RTL gốc.')
table(['Giữ phạm vi', 'Cách thực hiện'], [
    ('Khối đối chứng', 'Tái dựng BPSK/DDS của bài; mô hình độc lập và testbench kiểm từng mẫu.'),
    ('Khối của mình', 'Đo thành phần tương ứng trong thiết kế hiện có; dùng chung kích thích và chuẩn hóa cực tính, độ rộng, clock, ranh giới đo.'),
    ('Toàn hệ thống', 'Giữ codec, CCM, PRF, DMA và rekey; đo riêng chi phí tích hợp, không so toàn hệ thống với lõi nhỏ của bài.'),
    ('Chưa bổ sung', 'Bài thứ hai, codec mới, thuật toán mật mã mới, điều chế mới, mở rộng độ rộng pha, DAC/LO hoặc audio live.')])
doc.add_heading('2. Đóng góp cần chứng minh', 1)
p('Đối chứng trên cùng nền tảng; xác định tài nguyên và hiệu năng của thành phần tương đương; định lượng chi phí tích hợp nhảy tần có khóa và rekey mà dữ liệu audio vẫn đúng theo mô hình codec/FIR. Kết quả có thể tốt hơn hoặc kém hơn ở từng chỉ tiêu.')
p('[1] Bài chính: https://ceur-ws.org/Vol-3118/p06.pdf\n[2] Kỷ yếu và ngày xuất bản: https://ceur-ws.org/Vol-3118/')

doc.add_page_break()
doc.add_heading('Kiểm tra hệ thống hiện có — 25/11/2026', 0)
p('Kết luận: đường SD–DMA–codec–mã hóa–RX gating–giải mã–WAV đã chạy lại đạt trên kit. Chưa đủ điều kiện thu bộ số liệu đối chứng BPSK/nhảy tần vì công cụ quan sát và khối đối chứng chưa hoàn tất.')
table(['Kiểm tra mới', 'Kết quả và giới hạn'], [
    ('Kết nối', 'COM3 mở/đóng độc quyền được; JTAG nhận xc7z020. Ban đầu PL chưa có bitstream; đã nạp lại baseline đã kiểm chứng.'),
    ('Bộ triển khai', 'Hash bit/ELF/ps7_init khớp; XSA và bit nhúng khớp; 3 artifact BSP khớp. SG=1, StsCntrlStrm=0. Bốn file nguồn ghi trong manifest còn khớp.'),
    ('Kiểm thử PC', '15/15 nhóm chức năng PASS; kiểm LOC còn 3 FAIL có sẵn. Không gọi tổng suite là PASS.'),
    ('Mô phỏng RTL V3 mới', 'AXI, TX, RX và loopback: 4/4 PASS. Đây là mô phỏng, tách khỏi số đo board.'),
    ('Timing', 'Baseline dùng bộ đã có timing +0,134 ns setup/+0,017 ns hold. Observer +0,048/+0,012 ns là kết quả công cụ cũ, chưa xác nhận trên board; không phải số đo mới hôm nay.')])
rows = []
for r in data['board_runs']:
    if r['role'] == 'negative_control':
        rows.append(('Lỗi MAC chủ động', 'NEGATIVE_CONTROL_PASS', '124 lỗi MAC; quiesced=1; files_closed=1; không có COMPLETE'))
    else:
        label = {'baseline': 'Baseline', 'rekey': '3 rekey', 'baseline_restored': 'Baseline phục hồi'}[r['role']]
        rows.append((label, r['published_file'], f"{r['elapsed_us']/1e6:.6f} s; MAC=0; CRC={r['output_crc32']}"))
doc.add_heading('Các lượt vật lý mới', 1)
table(['Lượt', 'Trạng thái / file', 'Kết quả'], rows)
p('Mỗi lượt thành công: 1.248.533 mẫu PCM16 mono, metadata 48 kHz; 305 block, 39.040 khung xác thực. Rekey tại slot 63/79/95, epoch 2/3/4; ARM/SWITCH busy=3. CRC đầu ra cả ba lượt khớp mô hình độc lập.')
p('Thời gian ~2,84 s là thời gian worker replay, không phải độ trễ audio hay chứng minh chạy mẫu theo thời gian thực. WAV mới chưa chuyển sang PC để so từng mẫu; hiện mới có CRC đọc lại trên board. Ca lỗi chưa có kiểm tra thư mục SD độc lập trong lượt này.')
p('Board kết thúc lượt baseline phục hồi với DMA quiesced; COM3 đã nhả và mở lại kiểm chứng được. Không đổi input SD; kết quả mới là AR0102/AR0103/AR0104.WAV. Hiện chưa cần chuyển thẻ sang PC.')

doc.add_page_break()
doc.add_heading('Chỉ giữ ba đầu việc tiếp theo', 0)
table(['Thứ tự', 'Bổ sung tối thiểu', 'Điều kiện đạt'], [
    ('1. Chốt công cụ đo của mình', 'Hoàn thiện bundle observer khớp XSA/bit/LTX/BSP/ELF, nạp và chạy baseline trước. Quan sát PRF, FTW, epoch/slot và ranh giới rekey; không ghi khóa bí mật.', 'Capture kiểm được trên board. Epoch/slot phải quan sát trực tiếp hoặc có ánh xạ được kiểm chứng; bộ đếm sự kiện không tự trở thành slot thực.'),
    ('2. Dựng bài đối chứng', 'Dựng lõi 10-bit theo bài trong thư mục riêng; mô hình/test trước RTL. Tạo kích thích FTW và bit chung; đo thành phần tương ứng của hệ thống sẵn có.', 'Mô phỏng khớp mô hình, rồi xác nhận mẫu số trên ZC702; lưu mã nguồn, hash, giả thiết, clock và cấu hình build.'),
    ('3. Thu số liệu và kết luận', 'Đo LUT/FF/BRAM/DSP, timing và độ trễ thành phần. Đo riêng toàn hệ thống không rekey/3 rekey; kiểm audio, lỗi MAC và accounting. Gom WAV mới để chuyển SD/so mẫu một lần.', 'Mỗi kết luận có file dữ liệu, phương pháp và giới hạn; chỉ mở thêm tính năng nếu phép đo cho thấy cần.')])
doc.add_heading('Quy tắc để phép so sánh có ý nghĩa', 1)
p('Dùng cùng xc7z020clg484-1, clock mục tiêu 200 MHz, kích thích và ranh giới thành phần. Các khác biệt độ rộng pha, ROM, lượng tử hóa, pipeline, serializer và bộ lọc phải được chuẩn hóa hoặc ghi rõ. Khối nhỏ của bài không chịu chi phí crypto/DMA/ILA như toàn hệ thống.')
p('Paper công bố 13 LUT, 31 FF, 0,5 BRAM, clock constraint 3 ns và power vector-based 120 mW [1]. Power là ước lượng công cụ; không so với điện đo cả board. Không suy clock constraint thành bitrate hoặc hop rate, và không gọi đó là Fmax đã quét.')
p('Observer hiện ghi event count/timestamp/index hoặc FTW, chưa ghi trực tiếp epoch/slot. Hai bộ đếm thời gian khác miền có gốc reset riêng; không trừ trực tiếp để kết luận độ trễ CDC. Counter 32-bit tại 200 MHz wrap sau ~21,47 s. Chỉ bổ sung marker/timebase nếu chỉ tiêu đo thực sự cần.')
p('Cửa sổ 1.024 hop × 10 ms = 10,24 s dài hơn worker ~2,84 s. Phải chọn cửa sổ hợp lệ hoặc stream đủ dài; không gọi hop sau khi DMA kết thúc là hop in-flight. Không bắt buộc sửa bộ tạo audio realtime để hoàn thành đối chứng đường số này.')
doc.add_heading('Dữ liệu và bước chốt', 1)
p('Pilot trước khi khóa ma trận; cohort chính dự kiến 30 cặp không rekey/3 rekey, thứ tự cân bằng. Báo cáo median, độ phân tán, lỗi và giới hạn; không suy ưu thế từ một cặp kiểm tra hôm nay. Khi cần chốt so từng mẫu, dừng sạch rồi mới chuyển thẻ SD.')
p('Bằng chứng: readiness.json; baseline_pairing_preflight.json; rtl_v3_results.json; host_suite.txt; bốn *_receipt.json cùng thư mục. Bản này thu gọn và thay phạm vi thực hiện của kế hoạch 10 trang trước; không xóa dữ liệu hay kế hoạch cũ.')
target = HERE / 'KE_HOACH_GON_VA_KIEM_TRA_SAN_SANG_20261125.docx'
doc.save(target)
print(str(target))
