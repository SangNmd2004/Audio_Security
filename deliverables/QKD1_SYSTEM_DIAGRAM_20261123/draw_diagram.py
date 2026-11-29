"""Render the QKD-1 TRNG block diagram as matching SVG and high resolution PNG."""
from pathlib import Path
from html import escape
import math
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent
W, H, SCALE = 1800, 1100, 2
im = Image.new('RGB', (W * SCALE, H * SCALE), 'white')
draw = ImageDraw.Draw(im)
svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">',
       '<title>Sơ đồ khối hệ thống TRNG QKD-1</title>',
       '<desc>Hai nhánh ZC702 và STM32 độc lập, nguồn cấp và PC thu dữ liệu. Nét đứt chỉ phần tích hợp chưa xác nhận.</desc>',
       '<rect width="1800" height="1100" fill="white"/>']
INK = '#242424'


def text(x, y, content, size=23, bold=False, color=INK):
    font = ImageFont.truetype('C:/Windows/Fonts/arialbd.ttf' if bold else 'C:/Windows/Fonts/arial.ttf', size * SCALE)
    draw.text((x * SCALE, y * SCALE), content, font=font, fill=color, anchor='mm')
    weight = '700' if bold else '400'
    svg.append(f'<text x="{x}" y="{y}" text-anchor="middle" dominant-baseline="central" font-family="Arial, sans-serif" font-size="{size}" font-weight="{weight}" fill="{color}">{escape(content)}</text>')


def rect(x, y, w, h, lines=(), size=23, group=False):
    stroke = '#888888' if group else INK
    draw.rounded_rectangle((x*SCALE, y*SCALE, (x+w)*SCALE, (y+h)*SCALE), radius=14*SCALE, outline=stroke, width=2*SCALE)
    svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="14" fill="white" stroke="{stroke}" stroke-width="2"/>')
    for i, line in enumerate(lines):
        text(x+w/2, y+h/2+(i-(len(lines)-1)/2)*(size+11), line, size)


def path(points, dashed=False, arrow=True, color=INK):
    # Draw identical dash geometry in SVG and raster output.
    for (x1,y1),(x2,y2) in zip(points,points[1:]):
        length = math.hypot(x2-x1,y2-y1)
        if dashed:
            for start in range(0, math.ceil(length), 15):
                a,b=start/length,min(start+9,length)/length
                draw.line(((x1+(x2-x1)*a)*SCALE,(y1+(y2-y1)*a)*SCALE,(x1+(x2-x1)*b)*SCALE,(y1+(y2-y1)*b)*SCALE),fill=color,width=2*SCALE)
        else:
            draw.line((x1*SCALE,y1*SCALE,x2*SCALE,y2*SCALE),fill=color,width=2*SCALE)
    pts=' '.join(f'{x},{y}' for x,y in points)
    dash=' stroke-dasharray="9 6"' if dashed else ''
    svg.append(f'<polyline points="{pts}" fill="none" stroke="{color}" stroke-width="2"{dash}/>')
    if arrow:
        x,y=points[-1];px,py=points[-2];ang=math.atan2(y-py,x-px)
        triangle=[(x,y),(x-13*math.cos(ang)+5*math.sin(ang),y-13*math.sin(ang)-5*math.cos(ang)),(x-13*math.cos(ang)-5*math.sin(ang),y-13*math.sin(ang)+5*math.cos(ang))]
        draw.polygon([(a*SCALE,b*SCALE) for a,b in triangle],fill=color)
        svg.append('<polygon points="'+' '.join(f'{a:.2f},{b:.2f}' for a,b in triangle)+f'" fill="{color}"/>')


text(900, 56, 'SƠ ĐỒ KHỐI HỆ THỐNG TRNG — QKD-1', 34, True)
text(900, 105, 'Hai nền tảng độc lập • Thu dữ liệu và kiểm chứng trên PC', 24)

# Board containers are drawn before arrows and their internal blocks.
rect(400, 190, 730, 300, group=True)
text(765, 230, 'KIT ZC702 / ZYNQ-7020', 25, True)
rect(400, 630, 730, 270, group=True)
text(765, 670, 'KIT STM32 — NHÁNH ĐO ĐỘC LẬP', 25, True)
rect(1400, 190, 340, 710, group=True)
text(1570, 230, 'MÁY TÍNH / PC', 25, True)

rect(60, 475, 220, 140, ['KHỐI NGUỒN', 'Cấp nguồn riêng', 'cho từng kit'], 23)
path([(280,545),(330,545)], arrow=False)
path([(330,545),(330,340),(400,340)])
path([(330,545),(330,775),(400,775)])

rect(425, 285, 185, 130, ['Nguồn RO', '8 cell → XOR'])
rect(665, 285, 190, 130, ['Lấy mẫu', 'RCT / APT', 'Đóng gói / FIFO'])
rect(910, 285, 195, 130, ['ARM Cortex-A9', 'Đọc MMIO', 'Buffer RAM'], 22)
path([(610,350),(665,350)])
path([(855,350),(910,350)])
text(882, 445, 'AXI4-Lite', 20)
text(765, 465, 'PL: tạo và kiểm tra bit                  PS: thu và xuất dữ liệu', 20)

rect(425, 720, 285, 120, ['Clock / sự kiện đầu vào', 'Lấy mẫu timestamp'], 23)
rect(785, 720, 320, 120, ['Firmware STM32', 'Trích bit • buffer', 'Ngắt / DMA theo cấu hình'], 22)
path([(710,780),(785,780)])
text(765, 870, 'Nguồn và cấu hình lấy mẫu: xác nhận theo hồ sơ STM32', 20)

rect(1420, 280, 300, 120, ['Thu dữ liệu', 'UART → USB', 'Log phiên capture'])
rect(1420, 460, 300, 110, ['Lưu file trên PC', 'Raw bit • metadata • hash'], 22)
rect(1420, 650, 300, 185, ['Công cụ kiểm chứng', 'CRC16 / sequence (fixture)', 'Đếm bit • collision mô tả', 'Chuyển trạng thái • đồ thị'], 21)
path([(1570,400),(1570,460)])
path([(1570,570),(1570,650)], dashed=True)
text(1570, 612, 'Tích hợp file: dự kiến', 19)

path([(1105,350),(1400,350)])
text(1252, 305, 'UART / COM3', 22)
text(1252, 390, '115200, 8N1', 21)
path([(1105,780),(1260,780),(1260,515),(1400,515)], dashed=True)
text(1250, 825, 'UART / file', 21)
text(1250, 855, '(chờ xác nhận)', 19)

path([(110,975),(215,975)], arrow=False)
text(520,975,'Luồng ZC702 → PC đã có capture thật',22)
path([(940,975),(1045,975)], dashed=True, arrow=False)
text(1360,975,'Tích hợp / cấu hình chưa xác nhận',22)
text(900,1030,'Công cụ PC hiện kiểm thử bằng fixture; CRC16 chưa nằm trên đường UART ZC702.',22)
text(900,1066,'Sơ đồ phạm vi TRNG • Không thể hiện đường truyền QKD hoặc DMA vật lý đã nghiệm thu',20,color='#555555')

svg.append('</svg>')
(ROOT/'QKD1_SO_DO_KHOI.svg').write_text('\n'.join(svg),encoding='utf-8')
im.save(ROOT/'QKD1_SO_DO_KHOI.png',dpi=(300,300))
print('CREATED PNG 3600x2200 and editable SVG 1800x1100')
