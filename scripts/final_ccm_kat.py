"""Run fixed-answer TX/RX RTL checks without changing the production design."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'reports/final_validation_20261129/ccm'
BIN = Path('D:/Xilinx/Vivado/2020.2/bin')


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def make_tx(cases, out):
    template = ROOT / 'tests/tb_rekey_v3_tx.sv'
    text = template.read_text()
    text = text.replace('integer frames,hops,cycle,words,fp,hp;',
                        'integer frames,hops,cycle,words,fp,hp; reg [127:0] kat_payload;')
    text = text.replace('sample=i&15;', 'sample=kat_payload[(127-i*4)-:4];')
    lines = ['initial begin', 'fp=$fopen("frames_out.mem","w"); hp=$fopen("hop_out.txt","w");',
             'frames=0;hops=0;cycle=0;words=0;ready=1;']
    for i, case in enumerate(cases):
        lines += ['rstn=0;repeat(4)@(negedge clk);rstn=1;',
                  "wr(6'h0c,32'h7fffffff);stage(0,1,0);wr(6'h04,1);",
                  f"@(negedge clk);dut.seq_counter=32'h{case['sequence']:08x};",
                  f"dut.slot_now=32'h{case['slot']:08x};",
                  f"kat_payload=128'h{case['plaintext']};samples(0,32);wait(frames=={i+1});"]
    lines += ['$fclose(fp);$fclose(hp);$display("FINAL_CCM_TX_KAT_PASS");$finish;', 'end']
    text, n = re.subn(r'initial begin\n fp=\$fopen.*?\nend(?=\ninitial begin #)',
                     '\n'.join(lines), text, flags=re.S)
    assert n == 1
    (out / 'kat.sv').write_text(text)
    return template


def make_rx(cases, out):
    template = ROOT / 'tests/tb_rekey_v3_rx.sv'
    text = template.read_text().replace('frames_mem[0:109]', 'frames_mem[0:263]')
    text = text.replace('integer released=0,',
                        'reg [31:0] golden_plain[0:127];\ninteger released=0,')
    text = text.replace('odata!==((released%32)&15)', 'odata!==golden_plain[released]')
    frames, nibbles = [], []
    for case in cases:
        frame = bytes.fromhex(case['aad'] + case['ciphertext'] + case['tag'])
        frames.append(frame)
        for index in (0, 4, 8, 12, 43):
            bad = bytearray(frame)
            bad[index] ^= 1
            frames.append(bytes(bad))
        nibbles += [int(x, 16) for x in case['plaintext']]
    (out / 'rx_frames.mem').write_text('\n'.join(
        f[i:i+4].hex() for f in frames for i in range(0, 44, 4)) + '\n')
    (out / 'golden_plain.mem').write_text('\n'.join(f'{n:08x}' for n in nibbles) + '\n')
    lines = ['initial begin', '$readmemh("rx_frames.mem",frames_mem);',
             '$readmemh("golden_plain.mem",golden_plain);']
    for i, case in enumerate(cases):
        lines += ['rstn=0;repeat(4)@(negedge clk);rstn=1;',
                  "wr(6'h0c,4096);stage(0,1,0);wr(6'h04,1);"]
        lines += [f'frame({i*6+j},0);' for j in range(1, 6)]
        lines += [f'frame({i*6},1);']
    lines += ['if(released!=128)$fatal(1,"wrong total release");',
              '$display("FINAL_CCM_RX_KAT_PASS");$finish;', 'end']
    text, n = re.subn(r'initial begin\n \$readmemh.*?\nend(?=\ninitial begin #)',
                     '\n'.join(lines), text, flags=re.S)
    assert n == 1
    (out / 'kat.sv').write_text(text)
    return template


def run(unit, cases):
    out = OUT / unit
    out.mkdir(parents=True, exist_ok=False)
    template = (make_tx if unit == 'tx' else make_rx)(cases, out)
    source = ROOT / 'project_3.srcs/sources_1/new'
    inputs = [source / n for n in ('sbox.v', 'subbytes.v', 'shiftrows_1.v',
              'mixcolumns_1.v', 'addroundkey.v', 'key_expansion.v', 'aes_top_en.v')]
    inputs += [ROOT / 'rtl/rekey_v3_axi.v', ROOT / 'rtl' /
               ('aes_ccm_stream_wrapper_v3.v' if unit == 'tx' else 'loopback_rx_wrapper_v3.v'),
               out / 'kat.sv']
    top = 'tb_rekey_v3_' + unit
    commands = [('compile', [str(BIN/'xvlog.bat'), '--sv', *map(str, inputs)]),
                ('elaborate', [str(BIN/'xelab.bat'), top, '-s', top, '-debug', 'typical']),
                ('simulate', [str(BIN/'xsim.bat'), top, '-runall'])]
    marker = 'FINAL_CCM_' + unit.upper() + '_KAT_PASS'
    for stage, command in commands:
        p = subprocess.run(command, cwd=out, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, timeout=120)
        (out / (stage + '.log')).write_bytes(p.stdout)
        assert p.returncode == 0 and (stage != 'simulate' or marker.encode() in p.stdout), stage
    if unit == 'tx':
        words = (out / 'frames_out.mem').read_text().split()
        data = b''.join(int(w, 16).to_bytes(4, 'big') for w in words)
        expected = b''.join(bytes.fromhex(c['aad'] + c['ciphertext'] + c['tag']) for c in cases)
        assert data == expected
    return {'unit': unit, 'status': 'RTL_FIXED_KAT_PASS', 'board': False,
            'template_sha256': digest(template), 'generated_tb_sha256': digest(out/'kat.sv'),
            'source_sha256': {str(p.relative_to(ROOT)): digest(p) for p in inputs[:-1]}}


def main():
    global OUT
    if len(sys.argv) > 1:
        OUT = Path(sys.argv[1]).resolve()
    fixture = ROOT / 'tests/fixtures/ccm_v3_kat.json'
    subprocess.run([sys.executable, str(ROOT/'tests/test_ccm_v3_kat.py')], check=True)
    cases = json.loads(fixture.read_text())['project_cases']
    result = {'status': 'CCM_RTL_FIXED_VECTOR_PASS', 'board': False,
              'fixture_sha256': digest(fixture), 'project_fixed_vectors': len(cases),
              'RX_valid_frames': 4, 'RX_corrupted_frames': 20,
              'mutated_fields': ['epoch', 'sequence', 'slot', 'ciphertext', 'tag'],
              'note': 'Public project vectors, not NIST-issued RTL KATs. TX metadata uses explicit testbench state injection; not a timing/rekey test.',
              'units': [run(u, cases) for u in ('tx', 'rx')]}
    (OUT / 'summary.json').write_text(json.dumps(result, indent=2) + '\n')
    print('CCM_RTL_FIXED_VECTOR_PASS')


if __name__ == '__main__':
    main()
