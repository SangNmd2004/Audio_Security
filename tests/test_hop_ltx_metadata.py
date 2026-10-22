"""Replay staged LTX topology through arm scripts; metadata only, no board access."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def objects(value):
    if isinstance(value, dict):
        yield value
        for item in value.values():
            yield from objects(item)
    elif isinstance(value, list):
        for item in value:
            yield from objects(item)


def quote(value):
    text = str(value)
    for old, new in [('\\', '\\\\'), ('"', '\\"'), ('$', '\\$'),
                     ('[', '\\['), (']', '\\]'), ('\n', '\\n'), ('\r', '\\r')]:
        text = text.replace(old, new)
    return '"' + text + '"'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--ltx', type=Path,
                        default=ROOT / 'build/security/hop_diagnostic/hop_test.ltx')
    args = parser.parse_args()
    tcl = shutil.which('tclsh')
    if not tcl:
        raise SystemExit('Tcl interpreter required; no tests run')
    data = json.loads(args.ltx.read_text(encoding='utf-8'))
    lines = ['set props {}; set probes {}; set settings {}; set armed 0']
    summary = {}
    for side in ('src', 'dst'):
        cores = [o for o in objects(data) if 'pins' in o
                 and o.get('name', '').endswith('/hop_ila_' + side)]
        if len(cores) != 1:
            raise ValueError(f'Expected exactly one {side} ILA in LTX')
        core = cores[0]
        ila = 'ila_' + side
        lines.append(f'dict set props {ila} CELL_NAME {quote(core["name"])}')
        candidates, records, singles = [], 0, 0
        for index, pin in enumerate(core['pins']):
            probe = f'p_{side}_{index}'
            width = abs(pin['leftIndex'] - pin['rightIndex']) + 1
            first = min(pin['leftIndex'], pin['rightIndex'])
            net = pin['nets'][0]['name']
            values = dict(PROBE_PORT=pin['portIndex'], PROBE_PORT_BIT_COUNT=width,
                          PROBE_PORT_BITS=first, NAME=net)
            lines.append(f'dict lappend probes {ila} {probe}')
            for key, value in values.items():
                lines.append(f'dict set props {probe} {key} {quote(value)}')
            singles += width == 1
            records += pin['portIndex'] == 0 and width == 128
            if pin['portIndex'] == 1 and first == 0 and width == 1:
                candidates.append(net)
        if records != 1 or len(candidates) != 1 or f'_{side}_event' not in candidates[0]:
            raise ValueError(f'Unexpected record/event wiring in {core["name"]}')
        summary[side] = dict(logical_probes=len(core['pins']), one_bit_probes=singles,
                             event_at_probe1_bit0=candidates[0])
    lines.append('''
proc current_hw_device {args} {return dev0}
proc get_hw_ilas {args} {return {ila_src ila_dst}}
proc get_hw_probes {args} {return [dict get $::probes [lindex $args end]]}
proc get_property {key object} {return [dict get $::props $object $key]}
proc set_property {key value object} {dict set ::settings $object $key $value}
proc run_hw_ila {ilas} {
    foreach ila $ilas {
        set event [hop_event_probe $ila]
        if {[get_property PROBE_PORT $event]!=1 || [get_property PROBE_PORT_BITS $event]!=0} {
            error "Event selected from wrong physical port/bit"
        }
        foreach p [get_hw_probes -of_objects $ila] {
            set n [hop_probe_width $p]
            set expected "eq${n}'b[string repeat X $n]"
            if {$p eq $event} {set expected "eq1'b1"}
            foreach key {TRIGGER_COMPARE_VALUE CAPTURE_COMPARE_VALUE} {
                if {[dict get $::settings $p $key] ne $expected} {error "Wrong comparator $p"}
            }
        }
    }
    set ::armed 1
}
''')
    lines.append('source ' + quote((ROOT / 'scripts/arm_hop_ila.tcl').as_posix()))
    lines.append('if {!$::armed} {error "ILA not armed"}')
    lines.append('puts REAL_LTX_METADATA_MOCK_PASS')
    out = ROOT / 'build/security/hop_ltx_metadata_tests'
    out.mkdir(parents=True, exist_ok=True)
    script = out / 'replay.tcl'
    script.write_text('\n'.join(lines), encoding='utf-8')
    subprocess.run([tcl, str(script)], check=True)
    report = dict(status='METADATA_MOCK_PASS', board_capture_verified=False,
                  ltx_sha256=hashlib.sha256(args.ltx.read_bytes()).hexdigest(), ilas=summary)
    (out / 'results.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    print('PASS: staged LTX mappings and all comparator masks; no board capture performed')


if __name__ == '__main__':
    main()
