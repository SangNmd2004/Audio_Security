#!/usr/bin/env python3
"""Tom tat bao cao Vivado (.rpt) thanh bang <= 15 dong."""
import sys
import re
import pathlib

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

def summarize_file(filepath: pathlib.Path):
    text = filepath.read_text(encoding="utf-8", errors="ignore")
    print(f"=== TÓM TẮT BÁO CÁO: {filepath.name} ===")
    
    # Check if timing summary
    if "Timing Summary" in text or "Design Timing" in text:
        wns = re.search(r'Worst Negative Slack \(WNS\):\s*([-\d\.]+\s*ns)', text)
        tns = re.search(r'Total Negative Slack \(TNS\):\s*([-\d\.]+\s*ns)', text)
        whs = re.search(r'Worst Hold Slack \(WHS\):\s*([-\d\.]+\s*ns)', text)
        print(f"| WNS: {wns.group(1) if wns else 'N/A'} | TNS: {tns.group(1) if tns else 'N/A'} | WHS: {whs.group(1) if whs else 'N/A'} |")
        return

    # Check if utilization report
    metrics = {
        "Slice LUTs": r'Slice LUTs\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)\s*\|\s*([\d\.]+)%',
        "Slice Registers": r'Slice Registers\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)\s*\|\s*([\d\.]+)%',
        "Block RAM Tile": r'Block RAM Tile\s*\|\s*([\d\.]+)\s*\|\s*\d+\s*\|\s*(\d+)\s*\|\s*([\d\.]+)%',
        "DSPs": r'DSPs\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)\s*\|\s*([\d\.]+)%',
    }
    found = False
    print("| Tài nguyên | Sử dụng | Khả dụng | Tỷ lệ (%) |")
    print("|---|---|---|---|")
    for name, pat in metrics.items():
        m = re.search(pat, text)
        if m:
            found = True
            print(f"| {name:<15} | {m.group(1):<7} | {m.group(2):<8} | {m.group(3):>6}% |")
    
    if not found:
        # Fallback for generic text
        lines = [line.strip() for line in text.splitlines() if any(k in line for k in ["LUT", "Register", "DSP", "RAM", "Slack", "Total Power"])]
        for line in lines[:8]:
            print(line)

def main():
    if len(sys.argv) < 2:
        print("Usage: python scripts/summarize_util.py <path_to_report.rpt>")
        sys.exit(0)
    p = pathlib.Path(sys.argv[1])
    if not p.exists():
        print(f"Error: {p} not found")
        sys.exit(1)
    summarize_file(p)

if __name__ == "__main__":
    main()
