#!/usr/bin/env python3
"""Validate or recover the visual resources listed in a saved loading-test manifest."""
import argparse
from pathlib import Path, PurePosixPath
import urllib.request
import zlib

ROOT = Path(__file__).resolve().parent

def validate(data, suffix):
    # Some legacy CDN files have a .png name with JPEG contents. Flash decodes both.
    if suffix in ('.png', '.jpg', '.jpeg'):
        return ((len(data) > 24 and data.startswith(b'\x89PNG\r\n\x1a\n'))
                or (data.startswith(b'\xff\xd8\xff') and data.endswith(b'\xff\xd9')))
    if suffix == '.swf' and data[:3] in (b'CWS', b'FWS'):
        try:
            body = zlib.decompress(data[8:]) if data[:3] == b'CWS' else data[8:]
            return len(body) + 8 == int.from_bytes(data[4:8], 'little')
        except zlib.error:
            return False
    return False

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, default=ROOT/'resource-manifests/tested-images.txt')
    parser.add_argument('--cache', type=Path, default=ROOT/'docker/data/resource-cache')
    parser.add_argument('--upstream', default='https://gunny.vcdn.vn/')
    parser.add_argument('--offline', action='store_true', help='Validate existing files without downloading')
    args = parser.parse_args()
    failures = []
    cached = recovered = 0
    for line in args.manifest.read_text().splitlines():
        line = line.strip()
        if not line or line.startswith('#'):
            continue
        relative = PurePosixPath(line.lower())
        if relative.is_absolute() or '..' in relative.parts or relative.parts[0] != 'image' or relative.suffix not in ('.png', '.jpg', '.jpeg', '.swf'):
            raise ValueError('Expected an image resource path: ' + line)
        target = args.cache / str(relative)
        try:
            if target.is_file() and validate(target.read_bytes(), relative.suffix):
                cached += 1
                continue
            if args.offline:
                raise ValueError('missing or invalid cached file')
            with urllib.request.urlopen(args.upstream.rstrip('/') + '/' + str(relative), timeout=30) as response:
                data = response.read()
            if not validate(data, relative.suffix):
                raise ValueError('response is not a valid image or effect file')
            target.parent.mkdir(parents=True, exist_ok=True)
            temporary = target.with_name(target.name + '.part')
            temporary.write_bytes(data)
            temporary.replace(target)
            recovered += 1
            print('Recovered', relative)
        except Exception as error:
            failures.append(line)
            print('FAILED', line, str(error))
    print(cached, 'cached,', recovered, 'recovered,', len(failures), 'failed')
    return bool(failures)

if __name__ == '__main__':
    raise SystemExit(main())
