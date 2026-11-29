"""Vector figures for the paper draft; no board access or build invocation."""
from pathlib import Path
import tempfile,json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle,Polygon,FancyBboxPatch,FancyArrowPatch

OUT=Path(__file__).resolve().parent
PREVIEW=Path(tempfile.gettempdir())/'zc702_paper_figures_20261126'
PREVIEW.mkdir(exist_ok=True)
plt.rcParams.update({'font.family':'Times New Roman','font.size':8.5,'svg.fonttype':'path','pdf.fonttype':42})
figures=[]


def canvas(height=6.2):
    fig,ax=plt.subplots(figsize=(7.2,height));fig.subplots_adjust(left=.025,right=.975,bottom=.025,top=.975)
    ax.set(xlim=(0,100),ylim=(0,103));ax.axis('off');return fig,ax,[]


def node(ax,items,x,y,label,w=28,h=10,kind='process'):
    if kind=='decision':shape=Polygon([(x-w/2,y),(x,y+h/2),(x+w/2,y),(x,y-h/2)],closed=True)
    elif kind=='terminal':shape=FancyBboxPatch((x-w/2,y-h/2),w,h,boxstyle='round,pad=0,rounding_size=2')
    else:shape=Rectangle((x-w/2,y-h/2),w,h)
    shape.set(facecolor='white',edgecolor='black',linewidth=.8);ax.add_patch(shape)
    text=ax.text(x,y,label,ha='center',va='center',linespacing=1.12)
    items.append((shape,text,label));return (x,y,w,h)


def line(ax,points,label=None,at=None,dashed=False):
    style='--' if dashed else '-'
    if len(points)>2:
        xs,ys=zip(*points[:-1]);ax.plot(xs,ys,color='black',lw=.8,ls=style)
    ax.add_patch(FancyArrowPatch(points[-2],points[-1],arrowstyle='-|>',mutation_scale=8,linewidth=.8,color='black',linestyle=style))
    if label:ax.text(*(at or points[-1]),label,ha='center',va='bottom',fontsize=7.5,bbox=dict(facecolor='white',edgecolor='none',pad=.2))


def save(fig,ax,items,name):
    fig.canvas.draw();renderer=fig.canvas.get_renderer()
    for shape,text,label in items:
        box=shape.get_window_extent(renderer);txt=text.get_window_extent(renderer)
        assert txt.width<box.width-3 and txt.height<box.height-3,('Label exceeds node',name,label)
    fig.savefig(OUT/(name+'.svg'),bbox_inches='tight',pad_inches=.06)
    fig.savefig(PREVIEW/(name+'.png'),dpi=130,bbox_inches='tight',pad_inches=.06)
    figures.append({'file':name+'.svg','nodes':len(items),'labels_fit':True})
    plt.close(fig)


fig,ax,n=canvas(6.8)
ax.text(20,101,'Audio loopback',ha='center',weight='bold',fontsize=10)
ax.text(70,101,'Key control and carrier',ha='center',weight='bold',fontsize=10)
node(ax,n,20,89,'SD: input WAV',h=9)
node(ax,n,20,75,'ARM / DDR\nSG descriptors and buffers',h=10)
node(ax,n,20,61,'DMA MM2S\nADPCM encoder')
node(ax,n,20,47,'TX: AES-CCM\nheader + ciphertext + Tag')
node(ax,n,20,33,'RX: header / Tag checks\nrelease only if valid')
node(ax,n,20,19,'ADPCM decoder / FIR\nDMA S2MM')
node(ax,n,20,5,'ARM: validate and commit\noutput WAV',h=9)
for top,bottom in [(84.5,80),(70,66),(56,52),(42,38),(28,24),(14,9.5)]:line(ax,[(20,top),(20,bottom)])
node(ax,n,70,89,'ARM: local ML-KEM-768\nHKDF and rekey scheduler',w=43,h=11)
node(ax,n,70,75,'Active / pending k_enc\nfor TX and RX')
node(ax,n,70,61,'k_hop, epoch and slot\nAES-PRF at 20 MHz')
node(ax,n,70,47,'CDC and channel-to-FTW\nmapping')
node(ax,n,70,33,'DDS at 200 MHz')
node(ax,n,70,19,'BPSK / RRC-CIC\ncarrier multiplication')
line(ax,[(70,83.5),(70,80)])
line(ax,[(91.5,89),(98,89),(98,61),(84,61)],'k_hop',(92,63))
line(ax,[(56,75),(42,75),(42,47),(34,47)],'keys',(43,65))
line(ax,[(42,47),(42,33),(34,33)])
for top,bottom in [(56,52),(42,38),(28,24)]:line(ax,[(70,top),(70,bottom)])
line(ax,[(34,44),(49,44),(49,19),(56,19)],'TX branch',(50,39),True)
ax.text(70,5,'Dashed path is separate from the\nvalidated audio loopback; no RF test.',ha='center',va='center',fontsize=8)
save(fig,ax,n,'fig01_system')

fig,ax,n=canvas(6.6)
for x,title in [(20,'TX processing'),(50,'Error handling'),(80,'RX processing')]:ax.text(x,101,title,ha='center',weight='bold',fontsize=10)
node(ax,n,20,93,'Session ready',kind='terminal',h=8)
node(ax,n,20,78,'Latch frame key, H and N')
node(ax,n,20,63,'Pack 32 ADPCM codes\nP = 16 bytes')
node(ax,n,20,48,'CCM: CTR encryption\nand CBC-MAC Tag')
node(ax,n,20,33,'Transmit H || C || T\n44 bytes')
for top,bottom in [(89,83),(73,68),(58,53),(43,38)]:line(ax,[(20,top),(20,bottom)])
node(ax,n,80,33,'Parse frame and select\nactive / pending key')
line(ax,[(34,33),(66,33)])
node(ax,n,80,48,'Decrypt P into\ninternal buffer')
line(ax,[(80,38),(80,43)])
node(ax,n,80,65,'Header, sequence\nand Tag valid?',w=30,h=17,kind='decision')
line(ax,[(80,53),(80,56.5)])
node(ax,n,80,81,'Update replay state\nRELEASE plaintext')
line(ax,[(80,73.5),(80,76)],'yes',(84,74.5))
node(ax,n,80,94,'Decode / FIR / output',kind='terminal',h=8)
line(ax,[(80,86),(80,90)])
node(ax,n,50,65,'Clear plaintext\nCount error\nNo RELEASE',w=23,h=15)
line(ax,[(65,65),(61.5,65)],'no',(63,67))
node(ax,n,50,46,'PS detects error:\nabort and close session',w=23,h=12)
line(ax,[(50,57.5),(50,52)])
ax.text(50,16,'H: epoch / sequence / slot\nN: session ID / sequence\nT: 128-bit CCM Tag',ha='center',va='center',fontsize=8.5)
save(fig,ax,n,'fig02_ccm_flow')

fig,ax,n=canvas(6.7)
for x,title in [(20,'ARM scheduler'),(50,'PL TX'),(80,'PL RX')]:ax.text(x,101,title,ha='center',weight='bold',fontsize=10)
node(ax,n,20,90,'Choose next epoch\nand target slot',w=29)
node(ax,n,20,75,'HKDF; stage pending\nTX and RX keys',w=29)
node(ax,n,20,60,'ARM RX first, then TX',w=29)
line(ax,[(20,85),(20,80)]);line(ax,[(20,70),(20,65)])
node(ax,n,50,60,'Wait for target slot\nDMA continues',w=23)
line(ax,[(34.5,60),(38.5,60)])
node(ax,n,50,42,'Switch active bank\nIn-flight frame keeps\nlatched key / header',w=23,h=15)
line(ax,[(50,55),(50,49.5)])
node(ax,n,80,42,'Receive new-epoch frame\nusing pending key',w=28,h=12)
line(ax,[(61.5,42),(66,42)])
node(ax,n,80,61,'Header, slot\nand Tag valid?',w=30,h=17,kind='decision')
line(ax,[(80,48),(80,52.5)])
node(ax,n,80,79,'Promote pending\nUpdate replay state',w=28)
line(ax,[(80,69.5),(80,74)],'yes',(84,71))
node(ax,n,20,45,'Poll epochs, state\nand deadline',w=29)
line(ax,[(20,55),(20,50)])
node(ax,n,20,30,'TX switched and\nRX promoted?',w=29,h=15,kind='decision')
line(ax,[(20,40),(20,37.5)])
node(ax,n,20,14,'Confirm completion\nPrepare next if needed',w=29,h=11)
line(ax,[(20,22.5),(20,19.5)],'yes',(24,21))
line(ax,[(5.5,30),(4,30),(4,47),(5.5,47)],'no',(5,31))
line(ax,[(66,79),(63,79),(63,30),(34.5,30)])
node(ax,n,70,7,'No unauthenticated RELEASE\nAbort / close session',w=36,h=11)
line(ax,[(95,61),(98,61),(98,7),(88,7)],'no',(97,63))
line(ax,[(5.5,43),(2,43),(2,7),(52,7)],'timeout / failure',(25,6))
ax.text(50,91,'Targets spaced by 16 slots\n(pilot: 10 ms per slot)',ha='center',fontsize=8)
save(fig,ax,n,'fig03_rekey_flow')
(OUT/'render_validation.json').write_text(json.dumps({'figures':figures,'style':'monochrome vector, Times New Roman','board_access':False},indent=2))
print('PAPER_FIGURES_READY',len(figures),'previews=',PREVIEW)
