"""Portable bundle relocation must authenticate files and reject traversal."""
from pathlib import Path
import hashlib
import importlib.util
import json
import tempfile

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('release', ROOT/'scripts/relocate_release_bundle.py')
release = importlib.util.module_from_spec(spec)
spec.loader.exec_module(release)


def main():
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        (root/'sample.bit').write_bytes(b'public test artifact')
        sha = hashlib.sha256((root/'sample.bit').read_bytes()).hexdigest()
        fixture = {'artifacts': {'bit': {'path': 'sample.bit', 'sha256': sha}},
                   'xsa': 'sample.bit', 'xsa_sha256': sha}
        path = root/'manifest.json'
        path.write_text(json.dumps(fixture))
        actual = release.resolve(path)
        assert Path(actual['artifacts']['bit']['path']) == root/'sample.bit'
        for invalid in ('../outside.bit', str((root/'sample.bit').resolve())):
            fixture['artifacts']['bit']['path'] = invalid
            path.write_text(json.dumps(fixture))
            try:
                release.resolve(path)
            except ValueError:
                pass
            else:
                raise AssertionError('Escaped/absolute artifact accepted')
        fixture['artifacts']['bit']['path'] = 'sample.bit'
        path.write_text(json.dumps(fixture))
        (root/'sample.bit').write_bytes(b'changed data')
        try:
            release.resolve(path)
        except ValueError:
            pass
        else:
            raise AssertionError('Changed artifact accepted')
    print('PASS: portable artifact paths, hash mismatch and traversal guards')


if __name__ == '__main__':
    main()
