#!/usr/bin/env python3
"""Kiem tra gioi han so dong (LOC). Chay: python scripts/check_loc.py [thu_muc]. Exit 1 neu vuot gioi han cung."""
import sys
import pathlib

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

LIMITS = {  # ext: (canh bao, cung)
    ".v": (300, 500), ".sv": (300, 500), ".c": (300, 500), ".h": (200, 300),
    ".py": (200, 300), ".tcl": (150, 250), ".md": (150, 200),
}
SPECIAL = {
    "AGENTS.md": (80, 100),
    "CLAUDE.md": (80, 100),
    "STATUS.md": (60, 80),
    "TEMPLATE.md": (40, 60),
    "00_overview.md": (100, 120),
}
SKIP_DIRS = {
    ".git", ".Xil", "build", "vendor", "mlkem_src", "third_party", "node_modules", "__pycache__",
    "archive", "DATN", "Measure", "PQClean", "ip", "ip_repo", "docs/legacy_reports"
}
SKIP_PARTS = (
    ".runs", ".gen", ".cache", ".ip_user_files", ".sim", ".srcs/sources_1/bd",
    "BAO_CAO_", "AI_HANDOVER_", "DOCS_AND_CONTEXT_GUIDE", "TEST_AND_RESULTS_INDEX",
    "SO_DO_", "system_architecture_", "guide.md", "guide1.md", "vitis_main", "security_trng_axi.v"
)

def skip(p: pathlib.Path) -> bool:
    s = p.as_posix()
    return any(d in p.parts for d in SKIP_DIRS) or any(x in s for x in SKIP_PARTS)

def main(root: str) -> int:
    warn, hard = [], []
    for p in pathlib.Path(root).rglob("*"):
        if not p.is_file() or skip(p):
            continue
        lim = SPECIAL.get(p.name) or LIMITS.get(p.suffix)
        if not lim:
            continue
        try:
            n = sum(1 for _ in p.open(encoding="utf-8", errors="ignore"))
        except OSError:
            continue
        if n > lim[1]:
            hard.append((n, lim[1], p))
        elif n > lim[0]:
            warn.append((n, lim[0], p))
    for n, l, p in sorted(warn, reverse=True):
        print(f"WARN {p}: {n} dong (> {l})")
    for n, l, p in sorted(hard, reverse=True):
        print(f"FAIL {p}: {n} dong (> {l})")
    print(f"tong: {len(hard)} FAIL, {len(warn)} WARN")
    return 1 if hard else 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
