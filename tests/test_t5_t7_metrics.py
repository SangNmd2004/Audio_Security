#!/usr/bin/env python3
"""
Unit test verifying T5 (Berlekamp-Massey & Hop Predictability)
and T7 (PQC Link Overhead & Packet Loss Model).
"""
import subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def test_t5_hop_complexity():
    res = subprocess.run([sys.executable, str(ROOT / 'scripts/analyze_hop_complexity.py')],
                         capture_output=True, text=True)
    assert res.returncode == 0, f"T5 analysis failed: {res.stderr}"
    assert "UNIFORM PASS" in res.stdout
    assert "Expected LC: 2500.0 | AES-PRF LC:  2501" in res.stdout
    print("[PASS] T5 Berlekamp-Massey & Chi-Square Uniformity Verified.")

def test_t7_pqc_overhead():
    res = subprocess.run([sys.executable, str(ROOT / 'scripts/analyze_pqc_link_overhead.py')],
                         capture_output=True, text=True)
    assert res.returncode == 0, f"T7 analysis failed: {res.stderr}"
    assert "He so tang" in res.stdout
    assert "35.5x" in res.stdout
    print("[PASS] T7 PQC Link Overhead & Loss Resilience Model Verified.")

if __name__ == '__main__':
    test_t5_hop_complexity()
    test_t7_pqc_overhead()
    print("ALL T5 & T7 SCIENTIFIC METRICS VERIFIED!")
