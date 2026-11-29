from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Polygon,FancyArrowPatch
import tempfile
OUT=Path(tempfile.gettempdir())/'zc702_simple_explainer_20261119';OUT.mkdir(exist_ok=True)
BLUE='#245B8A';GREEN='#286B52';ORANGE='#94621C';INK='#253341';RED='#A84646'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'savefig.facecolor':'white'})
def box(ax,x,y,text,w=6,h=1.35,color=BLUE,fill='#EDF4FA',rounded=False,fs=10.2):
 p=FancyBboxPatch((x-w/2,y-h/2),w,h,boxstyle=('round,pad=0.02,rounding_size='+str(h/2 if rounded else .12)),linewidth=1.1,edgecolor=color,facecolor=fill,zorder=3)
 ax.add_patch(p);ax.text(x,y,text,ha='center',va='center',fontsize=fs,color=INK,zorder=4,linespacing=1.3)
def diamond(ax,x,y,text,w=5.8,h=1.5):
 ax.add_patch(Polygon([(x,y+h/2),(x+w/2,y),(x,y-h/2),(x-w/2,y)],closed=True,edgecolor=ORANGE,facecolor='#FFF5DF',linewidth=1.1,zorder=3))
 ax.text(x,y,text,ha='center',va='center',fontsize=10.1,zorder=4)
def arrow(ax,points,label=None,color=INK,dashed=False,lpos=None,fs=8.8):
 for a,b in zip(points[:-2],points[1:-1]):ax.plot([a[0],b[0]],[a[1],b[1]],color=color,lw=1.05,ls='--' if dashed else '-',zorder=2)
 ax.add_patch(FancyArrowPatch(points[-2],points[-1],arrowstyle='-|>',mutation_scale=10,color=color,lw=1.05,linestyle='--' if dashed else '-',zorder=2))
 if label:
  x,y=lpos if lpos else ((points[0][0]+points[-1][0])/2+.16,(points[0][1]+points[-1][1])/2)
  ax.text(x,y,label,fontsize=fs,color=color,ha='left',va='center',bbox=dict(fc='white',ec='none',pad=.3),zorder=5)
def overview():
 fig,ax=plt.subplots(figsize=(7.05,3.25));ax.set_xlim(-.1,10.65);ax.set_ylim(-.05,6.05);ax.axis('off')
 box(ax,1.4,5.1,'RO-TRNG\nNguồn ngẫu nhiên',2.4,.95,fs=9.5)
 box(ax,4.4,5.1,'ML-KEM + HKDF\nBộ xử lý ARM',3.0,.95,fs=10)
 box(ax,8.0,5.1,'Khóa audio\nKhóa nhảy tần',2.2,.95,fs=9.6)
 arrow(ax,[(2.6,5.1),(2.9,5.1)],color=BLUE);arrow(ax,[(5.9,5.1),(6.9,5.1)],color=BLUE)
 labels=['Thẻ SD + DMA\nCấp audio','ADPCM + AES-CCM\nNén và bảo vệ','RX xác thực\nGiải nén, lọc','DMA → WAV\nLưu kết quả']
 for x,t in zip([1.1,3.7,6.3,8.9],labels):box(ax,x,3,t,2.2,1.1,color=GREEN,fill='#EFF7F2',fs=9.5)
 for x in [1.1,3.7,6.3]:arrow(ax,[(x+1.1,3),(x+1.5,3)])
 arrow(ax,[(8,4.625),(8,4.15),(3.7,4.15),(3.7,3.55)],label='Khóa audio',color=BLUE,lpos=(4.6,4.32),fs=8.8)
 arrow(ax,[(6.3,4.15),(6.3,3.55)],color=BLUE)
 box(ax,1.6,.65,'AES-PRF\nChọn 1 trong 64 kênh',2.8,.95,color=ORANGE,fill='#FFF7E9',fs=9.5)
 box(ax,4.8,.65,'CDC + DDS\nTạo tín hiệu số',2.6,.95,color=ORANGE,fill='#FFF7E9',fs=9.5)
 box(ax,8.3,.65,'Điều chế / DAC / RF\nNhánh cần kiểm chứng',3.0,.95,color='#7C8288',fill='#F1F2F3',fs=9.1)
 arrow(ax,[(3,.65),(3.5,.65)],color=ORANGE);arrow(ax,[(6.1,.65),(6.8,.65)],color=ORANGE)
 arrow(ax,[(9.1,5.1),(10.4,5.1),(10.4,1.65),(1.6,1.65),(1.6,1.125)],label='Khóa nhảy tần',color=BLUE,lpos=(6.8,1.84),fs=8.8)
 arrow(ax,[(3.7,2.45),(3.7,2.1),(8.3,2.1),(8.3,1.125)],label='Nhánh phát',color='#7C8288',dashed=True,lpos=(4.7,2.28),fs=8.8)
 fig.subplots_adjust(left=.01,right=.995,bottom=.02,top=.99);path=OUT/'overview.png';fig.savefig(path,dpi=300);plt.close(fig);return path

def flows():
 fig,axes=plt.subplots(1,2,figsize=(7.05,6.35))
 for ax in axes:ax.set_xlim(-.1,10.05);ax.set_ylim(1.25,20.35);ax.axis('off')
 a=axes[0];a.text(4.6,20,'A. Mã hóa và phục hồi audio',ha='center',va='center',fontsize=11,fontweight='bold',color=BLUE)
 box(a,4,18.6,'Bắt đầu phiên',h=.85,rounded=True)
 box(a,4,16.9,'ML-KEM tạo bí mật phiên\nHKDF tạo hai khóa')
 box(a,4,14.9,'Đọc audio → nén ADPCM\nTạo khung dữ liệu')
 box(a,4,12.9,'AES-CCM mã hóa\nvà tạo thẻ xác thực')
 box(a,4,10.9,'RX giải mã trong bộ đệm\nKiểm tra thẻ và header')
 diamond(a,4,8.8,'Khung hợp lệ?')
 box(a,4,6.8,'Nhả dữ liệu đã xác thực\nGiải nén và lọc')
 diamond(a,4,4.7,'Còn dữ liệu?')
 box(a,4,2.5,'Kiểm tra cuối và đóng tệp\nHợp lệ mới công bố WAV',h=1.45,color=GREEN,fill='#EFF7F2',rounded=True,fs=9.8)
 for y1,y2 in [(18.175,17.575),(16.225,15.575),(14.225,13.575),(12.225,11.575),(10.225,9.55)]:arrow(a,[(4,y1),(4,y2)])
 arrow(a,[(4,8.05),(4,7.475)],'Có',lpos=(4.25,7.75));arrow(a,[(4,6.125),(4,5.45)])
 arrow(a,[(4,3.95),(4,3.225)],'Hết',lpos=(4.25,3.63))
 box(a,8.55,6.8,'Dừng\nKhông công\nbố WAV',w=2.35,h=1.7,color=RED,fill='#FCEEEE',fs=8.6)
 arrow(a,[(6.9,8.8),(8.55,8.8),(8.55,7.65)],'Không',color=RED,lpos=(7.1,9.1),fs=8.3)
 arrow(a,[(1.1,4.7),(.2,4.7),(.2,14.9),(1,14.9)],'Có',lpos=(.25,5.35))
 b=axes[1];b.text(4.7,20,'B. Đổi khóa khi đang chạy',ha='center',va='center',fontsize=11,fontweight='bold',color=BLUE)
 box(b,4,18.6,'Đang xử lý audio',h=.85,rounded=True)
 box(b,4,16.9,'ARM tạo hai khóa kế tiếp\nbằng HKDF')
 box(b,4,14.9,'Chọn mốc đổi khóa\nChuẩn bị RX trước TX')
 diamond(b,4,12.7,'Đã đến mốc?')
 box(b,4,10.7,'TX chuyển sang khóa mới\nKhung đang dở giữ khóa cũ',fs=9.6)
 box(b,4,8.7,'RX nhận khung khóa mới\nvà kiểm tra xác thực')
 diamond(b,4,6.5,'Khung mới hợp lệ?')
 box(b,4,4.4,'RX chấp nhận khóa mới\nCập nhật thế hệ khóa')
 box(b,4,2.5,'Tiếp tục audio\nGiữ số thứ tự và codec',h=1.35,rounded=True,color=GREEN,fill='#EFF7F2',fs=9.8)
 for y1,y2 in [(18.175,17.575),(16.225,15.575),(14.225,13.45)]:arrow(b,[(4,y1),(4,y2)])
 arrow(b,[(4,11.95),(4,11.375)],'Có',lpos=(4.25,11.65))
 arrow(b,[(4,10.025),(4,9.375)]);arrow(b,[(4,8.025),(4,7.25)])
 arrow(b,[(4,5.75),(4,5.075)],'Có',lpos=(4.25,5.4));arrow(b,[(4,3.725),(4,3.175)])
 arrow(b,[(6.9,12.7),(8.7,12.7),(8.7,13.8),(4,13.8),(4,13.45)],'Chưa',lpos=(7.05,12.4),fs=8.4)
 b.text(8.05,14.2,'Audio vẫn chạy',ha='center',va='center',fontsize=8.0,color=INK)
 box(b,8.55,4.4,'Lỗi / hết hạn\nDừng phiên\nBáo lỗi',w=2.35,h=1.7,color=RED,fill='#FCEEEE',fs=8.5)
 arrow(b,[(6.9,6.5),(8.55,6.5),(8.55,5.25)],'Không',color=RED,lpos=(7.05,6.85),fs=8.3)
 fig.subplots_adjust(left=.005,right=.995,bottom=.01,top=.995,wspace=.08);path=OUT/'flows.png';fig.savefig(path,dpi=300);plt.close(fig);return path
if __name__=='__main__':print(overview());print(flows())