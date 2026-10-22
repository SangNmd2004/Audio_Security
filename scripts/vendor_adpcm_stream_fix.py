"""Create a project-local decoder IP; never edit the original MATLAB export."""
from pathlib import Path
import hashlib
import json
import shutil

ROOT = Path(__file__).resolve().parents[1]
SOURCE = Path('D:/DownloadD/New folder/adpcm_de/ipcore/ADPCMDeco_ip_v1_0')
DEST = ROOT / 'ip_repo/ADPCMDeco_ip_v1_2'
DEST.mkdir(parents=True, exist_ok=True)
manifest = {}
for name in ('hdl', 'xgui', 'include', 'doc'):
    for source in (SOURCE / name).rglob('*'):
        if source.is_file():
            rel = source.relative_to(SOURCE)
            target = DEST / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
            manifest[str(rel).replace('\\', '/')] = hashlib.sha256(source.read_bytes()).hexdigest()
xml = (SOURCE / 'component.xml').read_text(encoding='utf-8')
xml = xml.replace('<spirit:version>1.0</spirit:version>', '<spirit:version>1.2</spirit:version>', 1)
xml = xml.replace('<xilinx:coreRevision>2114558732</xilinx:coreRevision>', '<xilinx:coreRevision>2114558734</xilinx:coreRevision>')
(DEST / 'component.xml').write_text(xml, encoding='utf-8')
dut = DEST / 'hdl/ADPCMDeco_ip_dut.vhd'
text = dut.read_text(encoding='utf-8')
old = '  valid_out <= valid_out_sig AND dut_enable;'
assert text.count(old) == 1
text = text.replace(old, '''  -- Out1 is the current combinational predictor, sampled by the AXIS
  -- output FIFO on this accepted input's clock edge. There is no matching
  -- two-cycle data pipeline. Delaying VALID while gating the entire DUT on
  -- input VALID discards the first two samples and cannot drain at EOF.
  -- Keep the adaptive arithmetic and state clock enable unchanged.
  valid_out <= valid_in AND dut_enable;''')
old_input = 'In1 => In1,  -- sfix32'
assert text.count(old_input) == 1
text = text.replace(old_input, '''-- AES transports signed four-bit codec symbols (0xf means -1).
              In1 => std_logic_vector(resize(signed(In1(3 DOWNTO 0)), 32)),  -- sfix32''')
dut.write_text(text, encoding='utf-8')
top = DEST / 'hdl/ADPCMDeco_ip.vhd'
text = top.read_text(encoding='utf-8')
assert text.count('X"9B374BA9"') == 1
text = text.replace('X"9B374BA9"','X"41443132"')  # "AD12", read-only ID at 0x0c
top.write_text(text, encoding='utf-8')
header = DEST / 'include/ADPCMDeco_ip_addr.h'
header.write_text(header.read_text(encoding='utf-8').replace(
    'contains unique IP timestamp (yymmddHHMM): 2604092329',
    'read-only adaptation ID 0x41443132 (AD12)'), encoding='utf-8')
(DEST / 'UPSTREAM.json').write_text(json.dumps({
    'source': str(SOURCE), 'generated_by': 'MATLAB HDL Coder 25.1',
    'original_file_sha256': manifest,
    'change': 'One output per accepted input; sign-extend symbols; read-only ID AD12; unchanged adaptive arithmetic',
}, indent=2), encoding='utf-8')
print(DEST)
