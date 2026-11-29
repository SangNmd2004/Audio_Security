"""Explicit reconstruction contract for Beritelli et al., ICYRIME2021, Fig.4."""
import hashlib
import json
import math
from pathlib import Path

PAPER = 'https://ceur-ws.org/Vol-3118/p06.pdf'


def generate(output):
    output = Path(output);output.mkdir(parents=True, exist_ok=True)
    rom = [min(1023, max(0, math.floor(511.5*(1+math.sin(math.tau*a/1024))+.5)))
           for a in range(1024)]
    assert [rom[a] for a in [0,256,512,768]] == [512,1023,512,0]
    path = output/'sine10.mem'
    path.write_text('\n'.join(f'{q:03x}' for q in rom)+'\n')
    contract = {
        'classification':'Reconstruction from paper description, not author-provided RTL',
        'paper':PAPER,'conference':'ICYRIME2021','proceedings_publication':'2022-04-11',
        'published':{'phase_bits':10,'rom_words':1024,'rom_output_bits':10,
                     'SEL0_phase_degrees':0,'SEL1_phase_degrees':180,
                     'tuning_word':'external input; generator not specified',
                     'device':'Zynq7020, package/speed grade not specified',
                     'reported_clock_constraint_ns':3},
        'chosen_assumptions':{
            'representation':'Unsigned offset-binary 0..1023; Fig.5 shows positive range near0..1000, not a complete numeric specification',
            'quantizer':'Q[a]=clip(floor(511.5*(1+sin(2*pi*a/1024))+0.5),0,1023)',
            'tie_rule':'half up; Q[0]=Q[512]=512; opposite-phase sum can differ by1LSB',
            'reset':'Synchronous active-high reset of phase accumulator only; startup phase initialized0',
            'rom_read':'Synchronous registered output; at each edge sample reads pre-edge phase and current SEL',
            'reset_output':'ROM output not reset; first reset edge still reflects prior phase. Do not treat it as valid payload',
            'memory_mapping':'Full-cycle1024x10 ROM, rom_style=block, no quarter-wave compression',
            'implementation_language':'Verilog; authors report VHDL, source unavailable in checked locations',
            'clock_enable':'None: one phase update and one sample per clock',
            'not_added':['PRF','LFSR','symbol serializer','RRC/CIC','encryption','DAC','analog low-pass']},
        'equations':{'phase_next':'0 if rst else (phase+tuning_word) mod1024',
                     'rom_address':'(phase+512*SEL) mod1024 using pre-edge phase',
                     'sample_after_edge':'Q[rom_address]',
                     'frequency':'TW*fclk/1024; real sine aliases above Nyquist'},
        'unknown_from_paper':['exact ROM coefficients/signedness/rounding','reset/initial phase convention',
                              'ROM/pipeline latency','full timing/IO/power constraints','package/speed grade/tool version'],
        'rom_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),
        'clock_scope':'200MHz matched platform first; published3ns only a separate component-tool target, not a measured Fmax',
        'claim_limit':'Architecture-faithful under declared assumptions; no author golden vectors or bit-exact equivalence claim'}
    (output/'reconstruction_contract.json').write_text(json.dumps(contract,indent=2),encoding='utf-8')
    return contract


if __name__ == '__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('output',type=Path)
    print(json.dumps(generate(p.parse_args().output),indent=2))
