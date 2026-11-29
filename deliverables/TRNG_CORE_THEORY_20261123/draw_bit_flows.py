"""Illustrations of physical variations converted into raw bits."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
ROOT=Path(__file__).resolve().parent


class Figure:
    def __init__(self,h):
        self.im=Image.new('RGB',(1600,h),'white');self.d=ImageDraw.Draw(self.im)
    def text(self,x,y,s,size=27,bold=False):
        f=ImageFont.truetype('C:/Windows/Fonts/arialbd.ttf' if bold else 'C:/Windows/Fonts/arial.ttf',size)
        self.d.text((x,y),s,font=f,fill='#222',anchor='mm')
    def box(self,x,y,w,h,lines):
        self.d.rounded_rectangle((x,y,x+w,y+h),radius=15,outline='#222',width=3)
        for i,s in enumerate(lines): self.text(x+w/2,y+h/2+(i-(len(lines)-1)/2)*39,s)
    def arrow(self,x1,y,x2,label=None):
        self.d.line((x1,y,x2,y),fill='#222',width=3)
        self.d.polygon([(x2,y),(x2-15,y-7),(x2-15,y+7)],fill='#222')
        if label: self.text((x1+x2)/2,y-25,label,23)
    def save(self,name): self.im.save(ROOT/name,dpi=(300,300))


f=Figure(620)
for x,lines in [(25,['Dao động vòng','Cạnh xung có jitter']),(435,['Trộn nhiều RO','bằng XOR']),
                (845,['Lấy mẫu','đọc mức 0 hoặc 1']),(1255,['Bit thô','0 1 1 0 …'])]:
    f.box(x,30,320,130,lines)
for x in (345,755,1165): f.arrow(x,95,x+90)
f.text(800,220,'Cùng nhịp lấy mẫu, cạnh xung có thể đến sớm hoặc muộn',29,True)
sample=950
for y,edge,label,bit in [(350,900,'Cạnh đến sớm','1'),(500,1000,'Cạnh đến muộn','0')]:
    f.text(240,y-10,label)
    f.d.line([(510,y+25),(edge,y+25),(edge,y-45),(1300,y-45)],fill='#222',width=4)
    for z in range(y-85,y+65,14): f.d.line((sample,z,sample,z+7),fill='#777',width=2)
    level=y-45 if bit=='1' else y+25
    f.d.ellipse((sample-6,level-6,sample+6,level+6),fill='#222')
    f.text(1450,y-10,'Đọc '+bit,31,True)
f.text(950,585,'↑ Thời điểm lấy mẫu',25)
f.save('fpga_tao_bit.png')

f=Figure(430)
labels=[['Nguồn sự kiện','có jitter'],['Chốt timer','timestamp'],['Tính khoảng cách','giữa hai lần chốt'],['Lấy bit thấp','LSB'],['Bit thô','0 1 0 1 …']]
for i,lines in enumerate(labels):
    x=20+i*325;f.box(x,30,260,130,lines)
    if i<4: f.arrow(x+260,95,x+325)
f.text(800,215,'Ví dụ minh họa cách trích bit',29,True)
f.text(240,290,'Khoảng cách (tick)',26);f.text(240,365,'Bit thấp (chẵn/lẻ)',26)
for x,n in zip((650,875,1100,1325),(1000,1001,1000,999)):
    f.text(x,290,str(n),31);f.text(x,365,str(n%2),33,True)
f.save('stm32_tao_bit.png')

f=Figure(340)
for i,lines in enumerate([['Bit thô'],['Kiểm tra nguồn','RCT / APT'],['Hậu xử lý','nếu thiết kế có'],['Bit đầu ra']]):
    x=25+i*410;f.box(x,30,320,130,lines)
    if i<3: f.arrow(x+320,95,x+410,'Đạt' if i==1 else None)
f.d.line((595,160,595,230,950,230),fill='#222',width=3)
f.d.polygon([(950,230),(935,223),(935,237)],fill='#222')
f.text(1140,230,'Báo lỗi / chặn đầu ra',27);f.text(650,198,'Lỗi',23)
f.text(800,305,'UART, DMA và RAM chỉ truyền hoặc lưu dữ liệu',27)
f.save('kiem_tra_bit.png')
print('THREE_DIAGRAMS_CREATED')
