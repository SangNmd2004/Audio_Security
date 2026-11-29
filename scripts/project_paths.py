"""Resolve target firmware files without depending on the caller's cwd."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def project_file(name):
    path = Path(name)
    if len(path.parts) == 1:
        if path.suffix == '.c':
            return ROOT / 'firmware/src' / path
        if path.suffix == '.h' and path.name not in ('api.h', 'board_config.h'):
            return ROOT / 'firmware/include' / path
    return ROOT / path
