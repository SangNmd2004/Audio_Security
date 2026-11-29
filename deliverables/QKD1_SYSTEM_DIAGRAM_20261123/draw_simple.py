"""Simple functional overview: power, two platforms and PC."""
from pathlib import Path
from html import escape
import math
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent
W, H, S = 1400, 700, 2
im = Image.new('RGB', (W*S, H*S), 'white')
d = ImageDraw.Draw(im)
svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">',
       '<title>Sơ đồ khối TRNG rút gọn</title>', '<rect width="100%" height="100%" fill="white"/>']


def label(x, y, value, size=27):
    font = ImageFont.truetype('C:/Windows/Fonts/arial.ttf', size*S)
    d.text((x*S,y*S),value,font=font,fill='#222',anchor='mm')
    svg.append(f'<text x="{x}" y="{y}" text-anchor="middle" dominant-baseline="central" font-family="Arial, sans-serif" font-size="{size}" fill="#222">{escape(value)}</text>')


def box(x,y,w,h,lines):
    d.rounded_rectangle((x*S,y*S,(x+w)*S,(y+h)*S),radius=16*S,outline='#222',width=2*S)
    svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="16" fill="white" stroke="#222" stroke-width="2"/>')
    for i,value in enumerate(lines):
        label(x+w/2,y+h/2+(i-(len(lines)-1)/2)*42,value)


def arrow(points,head=True):
    d.line([(x*S,y*S) for x,y in points],fill='#222',width=2*S)
    svg.append('<polyline points="'+' '.join(f'{x},{y}' for x,y in points)+'" fill="none" stroke="#222" stroke-width="2"/>')
    if head:
        x,y=points[-1];px,py=points[-2];a=math.atan2(y-py,x-px)
        pts=[(x,y),(x-13*math.cos(a)+6*math.sin(a),y-13*math.sin(a)-6*math.cos(a)),(x-13*math.cos(a)-6*math.sin(a),y-13*math.sin(a)+6*math.cos(a))]
        d.polygon([(u*S,v*S) for u,v in pts],fill='#222')
        svg.append('<polygon points="'+' '.join(f'{u:.2f},{v:.2f}' for u,v in pts)+'" fill="#222"/>')


label(700,65,'SƠ ĐỒ KHỐI HỆ THỐNG TRNG',31)
box(75,300,200,120,['Khối nguồn'])
box(490,155,285,140,['Tạo số ngẫu nhiên','FPGA ZC702'])
box(490,435,285,140,['Lấy mẫu','STM32'])
box(1040,250,290,220,['Máy tính (PC)','Thu thập dữ liệu','Phân tích kết quả'])
arrow([(275,360),(360,360)],head=False)
arrow([(360,360),(360,225),(490,225)])
arrow([(360,360),(360,505),(490,505)])
arrow([(775,225),(905,225),(905,305),(1040,305)])
arrow([(775,505),(905,505),(905,415),(1040,415)])
label(850,190,'UART',23)
label(850,545,'UART',23)
svg.append('</svg>')
(ROOT/'QKD1_SO_DO_KHOI_DON_GIAN.svg').write_text('\n'.join(svg),encoding='utf-8')
im.save(ROOT/'QKD1_SO_DO_KHOI_DON_GIAN.png',dpi=(300,300))
print('Created simple SVG and PNG 2800x1400')
