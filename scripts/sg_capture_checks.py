"""SG-only evidence; called in addition to the common CCM/rekey/audio checks."""
import re
def validate_hardware(bundle):
    import hashlib,zipfile,xml.etree.ElementTree as E
    from pathlib import Path
    path=Path(bundle['xsa'])
    if hashlib.sha256(path.read_bytes()).hexdigest()!=bundle['xsa_sha256']:raise ValueError('SG XSA hash changed')
    with zipfile.ZipFile(path) as z:
        dma=[m for m in E.fromstring(z.read('design_1.hwh')).iter('MODULE') if m.get('INSTANCE')=='axi_dma_0']
        if len(dma)!=1:raise ValueError('Expected one DMA in SG XSA')
        p={v.get('NAME'):v.get('VALUE') for v in dma[0].iter('PARAMETER')}
        if p.get('C_INCLUDE_SG')!='1' or p.get('C_SG_LENGTH_WIDTH')!='26' or p.get('C_SG_INCLUDE_STSCNTRL_STRM')!='0':
            raise ValueError('SG hardware must disable unused Control/Status Stream; rebuild bit/XSA/BSP')
        bits=[n for n in z.namelist() if n.endswith('.bit')]
        if len(bits)!=1 or hashlib.sha256(z.read(bits[0])).hexdigest()!=bundle['artifacts']['rekey_v3.bit']['sha256']:
            raise ValueError('SG XSA and programmed bit differ')
def evidence(text,samples):
    start=re.findall(r'SGRAM_V1 BEGIN total=(\d+) packet_words=(\d+) ring_depth=(\d+)',text)
    done=re.findall(r'SGRAM_V1 DONE blocks=(\d+) tx_bd=(\d+) rx_bd=(\d+) tx_irq=(\d+) rx_irq=(\d+) ring_depth=(\d+) packet_words=(\d+)',text)
    if len(start)!=1 or len(done)!=1:raise ValueError('Missing/duplicate SG evidence')
    total,packet,depth=map(int,start[0]);blocks,tx,rx,ti,ri,d,p=map(int,done[0])
    expected=((samples+64+4095)//4096)*4096
    if total!=expected or packet!=4096 or depth!=4 or d!=depth or p!=packet:raise ValueError('SG padding/packet/depth mismatch')
    if blocks!=total//packet or blocks<=depth or tx!=blocks or rx!=blocks or not ti or not ri:raise ValueError('SG descriptor wrap/count/IRQ failure')
    return dict(sg_total=total,sg_blocks=blocks,sg_tx_irq=ti,sg_rx_irq=ri,sg_ring_depth=depth)
