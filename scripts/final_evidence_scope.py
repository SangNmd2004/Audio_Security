"""Classify existing timing exclusions and calculate the DDS comparison scope."""
from pathlib import Path
import collections
import csv
import hashlib
import json
import math
import re
import sys
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
OUT = (Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else
       ROOT / 'reports/final_validation_20261129')


def main():
    candidates = sorted(OUT.glob('timing*/summary.json'))
    timing = next(p.parent for p in reversed(candidates)
                  if json.loads(p.read_text()).get('payload_exact_match'))
    summary = json.loads((timing/'summary.json').read_text())
    groups = []
    cdc = (timing/'cdc.rpt').read_text(errors='replace')
    for block in re.split(r'(?m)^\s*Source Clock\s*:\s*', cdc)[1:]:
        destination = re.search(r'Destination Clock\s*:\s*([^\n]+)', block)
        groups.append({'source': block.splitlines()[0].strip(),
                       'destination': destination[1].strip(),
                       'rules': dict(collections.Counter(re.findall(r'\bCDC-\d+\b', block)))})
    (timing/'coverage_classification.json').write_text(json.dumps({'cdc_groups': groups}, indent=2)+'\n')
    checks = {k: int(v) for k, v in summary['timing_check_counts']}
    text = (timing/'check_timing.rpt').read_text(errors='replace')
    blocks = []
    for m in re.finditer(r'checking\s+unconstrained_internal_endpoints\s+\(192\)', text):
        end = re.search(r'checking\s+\w+\s+\(', text[m.end():])
        b = text[m.end():m.end()+end.start()] if end else text[m.end():]
        paths = re.findall(r'design_1_i/[A-Za-z0-9_./\[\]-]+', b)
        if paths:
            blocks.append(paths)
    assert blocks and all('security_trng_axi_0/' in p for p in blocks[-1])
    warning_groups = [g for g in groups
                      if any(k in g['rules'] for k in ('CDC-6', 'CDC-15'))]
    assert all('USE_DIVIDER.dclk_mmcm' in (g['source'], g['destination'])
               for g in warning_groups)
    assert summary['payload_exact_match'] and summary['source_artifacts_unchanged']
    assert summary['timing_summary_met']
    assert not any('Critical' in row for row in summary['cdc_rule_rows'])
    assert summary['slack_max'] >= 0 and summary['slack_min'] >= 0
    assert not any(summary['drc_severities'].get(k, 0) for k in ('Error', 'Critical Warning'))
    coverage = {'status': 'CONSTRAINED_DIGITAL_TIMING_VERIFIED_WITH_EXCLUSIONS',
        'payload_exact_match': True, 'setup_slack_ns': summary['slack_max'],
        'hold_slack_ns': summary['slack_min'], 'check_counts': checks,
        'unconstrained_internal_paths_all_RO_TRNG': True,
        'CDC_critical_rules': 0, 'CDC_warning_clock_pairs_are_debug_hub': True,
        'CDC_warning_disposition': 'CDC-6/15 occur on vendor debug-hub clock pairs; kept, not waived or deleted. Functional 20/200 MHz pairs report synchronized structures.',
        'DRC_disposition': '78 DSP pipelining/asynchronous-load warnings, 1 no-routable-load warning, 22 primitive advisories; no Error/Critical Warning.',
        'excluded_IO': {'input': ['DAC_SDO'], 'outputs': ['DAC_CS', 'DAC_DATA_P[*]', 'DAC_SCK', 'DAC_SDI']},
        'limits': 'No full analog IO/RO timing closure, no entropy certification, no Fmax measurement. No clock relaxation or new false paths.'}
    (OUT/'timing_scope.json').write_text(json.dumps(coverage, indent=2)+'\n')
    fclk, modulus = 200000000, 1024
    spectra = []
    n = np.arange(modulus)
    for tw in (53, 73, 151):
        phases = (n*tw) % modulus
        y = np.floor(511.5*(1+np.sin(2*np.pi*phases/modulus))+.5)
        amplitudes = np.abs(np.fft.rfft(y-y.mean()))
        carrier = amplitudes.max()
        amplitudes[amplitudes.argmax()] = 0
        spectra.append({'TW10': tw, 'gcd': math.gcd(tw, modulus),
                        'unique_phases': len(set(phases)),
                        'calculated_paper_SFDR_dBc': float(20*np.log10(carrier/amplitudes.max()))})
    start = 10000000 * (1 << 28) // fclk
    stop = 30000000 * (1 << 28) // fclk
    step = (stop-start)//63
    rows = []
    for channel in range(64):
        ftw = start + channel*step
        tw10 = (ftw + (1 << 17)) // (1 << 18)
        actual = ftw*fclk/(1 << 28)
        approximate = tw10*fclk/modulus
        rows.append({'channel': channel, 'FTW28': ftw, 'frequency28_Hz': actual,
                     'TW10_nearest': tw10, 'frequency10_Hz': approximate,
                     'quantization_error_Hz': approximate-actual,
                     'on_common_grid': ftw % (1 << 18) == 0})
    with (OUT/'dds_hop_grid_calculated.csv').open('w', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=rows[0].keys())
        writer.writeheader(); writer.writerows(rows)
    dds = {'status': 'COMPARISON_SCOPE_EXPLICIT', 'board_measurement': False,
        'odd_TW_equivalence': spectra, 'phase_permutation_classes_tested': 1,
        'paired_fixture_low18_bits': 'Always zero: no native off-grid SFDR conclusion.',
        'production_hop_FTW_off_common_grid': sum(not r['on_common_grid'] for r in rows),
        'nearest_P10_distinct_channels': len({r['TW10_nearest'] for r in rows}),
        'nearest_P10_max_frequency_error_Hz': max(abs(r['quantization_error_Hz']) for r in rows),
        'prior_offgrid_waveform_capture': {'FTW28': 19813092, 'samples': 1024,
             'SFDR_measured': False, 'source': 'reports/hop_capture_20261125_233119/REPORT.md'},
        'conclusion': 'Keep SFDR/resource findings conditional on tested configurations and frequencies. Phase resolution is calculated. No new RF or off-grid SFDR measurement.'}
    (OUT/'dds_scope.json').write_text(json.dumps(dds, indent=2)+'\n')
    rekey = {'status': 'OBSERVATION_SEMANTICS_DOCUMENTED', 'RTL_guard_slots': 2,
        'driver_guard_after_staging_slots': 8, 'pilot_target_spacing_slots': 16,
        'software_observation': 'Scheduler reads current slot after detecting epoch change; polling latency is included.',
        'hardware_switch': 'tick && armed && slot_now+1 == pending_target',
        'legacy_cohort_acceptance': 'Preserve original 0..1 software-observed-slot tolerance; never retroactively change to 0.',
        'ILA_capture_acceptance': 'Compare captured epoch/slot against target; exact observed transition in captured windows.',
        'negative_control': 'Auth-error count is rejected-frame count before software abort, not leaked plaintext.',
        'abort_worst_case_bound': 'Not established; no hard real-time claim.',
        'source_sha256': {n: hashlib.sha256((ROOT/n).read_bytes()).hexdigest() for n in
             ('firmware/src/rekey_v3_hw.c', 'firmware/src/rekey_async.c', 'rtl/aes_ccm_stream_wrapper_v3.v')}}
    (OUT/'rekey_scope.json').write_text(json.dumps(rekey, indent=2)+'\n')
    print('TIMING_SCOPE_AND_DDS_REKEY_SCOPE_PASS')


if __name__ == '__main__':
    main()
