"""Resolve a portable release template, rejecting escaped paths or changed files."""
from pathlib import Path
import argparse
import hashlib
import json


def resolve(template):
    template = Path(template).resolve()
    base = template.parent
    data = json.loads(template.read_text())

    def checked(name, expected):
        relative = Path(name)
        if relative.is_absolute():
            raise ValueError('Release template must use relative paths')
        path = (base / relative).resolve()
        if not path.is_relative_to(base):
            raise ValueError('Artifact path escapes release directory')
        if hashlib.sha256(path.read_bytes()).hexdigest() != expected:
            raise ValueError('Artifact hash mismatch: ' + name)
        return str(path)

    for record in data['artifacts'].values():
        record['path'] = checked(record['path'], record['sha256'])
    data['xsa'] = checked(data['xsa'], data['xsa_sha256'])
    return data


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('template', type=Path)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    if args.out.exists():
        raise ValueError('Refuse to overwrite a bundle manifest')
    data = resolve(args.template)
    args.out.write_text(json.dumps(data, indent=2) + '\n')
    print('RELEASE_BUNDLE_PATHS_AND_HASHES_PASS')


if __name__ == '__main__':
    main()
