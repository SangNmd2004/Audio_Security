"""Validate directly captured epoch/slot; do not infer them from event count."""
import csv
import re
import sys
from pathlib import Path

ROOT = Path('D:/XilinxProjects/project_3')
sys.path.insert(0, str(ROOT/'scripts'))
from ila_csv import read_number


def validate_metadata(values, targets, count):
    if len(values) != count:
        raise ValueError('Incomplete metadata capture')
    assert len(targets) == 3 and targets == sorted(set(targets)) and targets[-1] < count
    slots = [v & 0xffffffff for v in values]
    epochs = [v >> 32 for v in values]
    assert all(0 <= v < 2**64 for v in values)
    assert slots == list(range(count)), 'Missing/repeated/wrong actual slot'
    assert epochs == [1 + sum(s >= t for t in targets) for s in slots], 'Actual epoch differs at rekey boundary'
    return {'actual_slots_checked': count, 'epochs': sorted(set(epochs)), 'targets': targets,
            'metadata_source': 'ILA physical probe2, epoch32||slot32'}


def verify(path, targets, count=1024):
    with Path(path).open(encoding='utf-8-sig', newline='') as f:
        rows = list(csv.reader(f))
    header = None
    column = None
    for i, row in enumerate(rows):
        candidates = [j for j, v in enumerate(row) if re.search(r'(?:src_metadata|probe2(?:_\d+)?)(?:\[|$)', v)]
        if len(candidates) == 1:
            header, column = i, candidates[0]
            break
    if header is None:
        raise ValueError('Cannot identify the 64-bit metadata CSV column')
    values = [];radices = []
    for row in rows[header+1:]:
        if not row or not any(v.strip() for v in row):
            continue
        if row[0].strip().lower().startswith('radix'):
            radices = row;continue
        if len(row) <= column:
            raise ValueError('Truncated metadata CSV row')
        values.append(read_number(row[column].strip().replace('_', ''), column, radices))
    return validate_metadata(values, targets, count)
