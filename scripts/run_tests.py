#!/usr/bin/env python3
"""Chay toan bo test suite va in ket qua gon <= 30 dong."""
import sys
import subprocess
import pathlib

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

TEST_SCRIPTS = [
    "tests/test_release_bundle.py",
    "tests/test_ccm_v3_kat.py",
    "tests/test_repository_layout.py",
    "tests/test_rekey_v3_build.py",
    "tests/test_frequency_config.py",
    "tests/test_hop_firmware.py",
    "tests/test_pl_entropy_provider.py",
    "tests/test_security_crypto.py",
    "tests/test_dds_checker.py",
    "tests/test_crypto_acvp_vectors.py",
    "tests/test_domain_separation.py",
    "tests/test_two_node_digital_link.py",
    "tests/test_t5_t7_metrics.py",
    "tests/test_sd_stall_and_orphan.py",
    "tests/test_forward_secrecy_ratchet.py",
    "tests/test_sd_stream_worker.py",
    "tests/test_stream_file_faults.py",
    "tests/test_stream_arm_faults.py",
    "tests/test_streaming_hardened_runner.py",
]

def run_test(script_path: str):
    p = pathlib.Path(script_path)
    if not p.exists():
        return "SKIP (File not found)"
    try:
        res = subprocess.run(
            [sys.executable, str(p)],
            capture_output=True,
            text=True,
            timeout=15
        )
        if res.returncode == 0:
            return "PASS"
        else:
            first_err = (res.stderr.strip() or res.stdout.strip()).splitlines()[-1] if (res.stderr or res.stdout) else "Exit non-zero"
            return f"FAIL ({first_err[:50]})"
    except subprocess.TimeoutExpired:
        return "TIMEOUT"
    except Exception as e:
        return f"ERROR ({str(e)[:40]})"

def main():
    print("=== TỔNG HỢP KIỂM THỬ HỆ THỐNG (TEST RUNNER) ===")
    print(f"| {'Kịch bản kiểm thử':<35} | {'Kết quả':<20} |")
    print(f"|{'-'*37}|{'-'*22}|")
    
    total, passed = 0, 0
    for t in TEST_SCRIPTS:
        total += 1
        status = run_test(t)
        if status == "PASS":
            passed += 1
        print(f"| {t:<35} | {status:<20} |")
    
    # LOC check
    loc_res = subprocess.run([sys.executable, "scripts/check_loc.py"], capture_output=True, text=True)
    loc_status = "PASS (0 Fail)" if loc_res.returncode == 0 else "FAIL (LOC Exceeded)"
    print(f"| {'LOC Limit Check (scripts/check_loc.py)':<35} | {loc_status:<20} |")
    if loc_res.returncode == 0:
        passed += 1
    total += 1

    print(f"Tổng kết: {passed}/{total} bài kiểm tra đạt yêu cầu.")
    return 0 if passed == total else 1

if __name__ == "__main__":
    sys.exit(main())
