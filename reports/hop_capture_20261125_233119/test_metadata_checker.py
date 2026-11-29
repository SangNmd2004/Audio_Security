"""Synthetic parser-contract tests only, never hardware evidence."""
from metadata_checker import validate_metadata

targets = [37, 53, 69]
values = [((1 + sum(s >= t for t in targets)) << 32) | s for s in range(128)]
assert validate_metadata(values, targets, 128)['epochs'] == [1, 2, 3, 4]
bad_sets = [values[:-1], [values[0]] + values[:-1]]
wrong_epoch = list(values);wrong_epoch[37] = (1 << 32) | 37;bad_sets.append(wrong_epoch)
wrong_slot = list(values);wrong_slot[53] += 1;bad_sets.append(wrong_slot)
for bad in bad_sets:
    try:
        validate_metadata(bad, targets, 128)
    except (AssertionError, ValueError):
        pass
    else:
        raise AssertionError('Accepted wrong/incomplete metadata')
print('METADATA_CHECKER_SYNTHETIC_PASS 1 positive / 4 negative')
