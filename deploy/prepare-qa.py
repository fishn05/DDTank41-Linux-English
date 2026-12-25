#!/usr/bin/env python3
"""Prepare an isolated Docker Compose test stack without changing the normal deployment."""
from pathlib import Path
import argparse
import secrets

ROOT = Path(__file__).resolve().parent.parent

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=Path('/tmp/ddtank-qa'))
    parser.add_argument('--upstream', default='')
    args = parser.parse_args()
    directory = args.directory.resolve()
    directory.mkdir(parents=True, exist_ok=True)
    deploy = ROOT / 'deploy/docker'
    compose = (deploy / 'docker-compose.yml').read_text()
    replacements = {
        'name: ddtank': 'name: ddenglishqa',
        'image: ddtank-game': 'image: ddenglishqa-game',
        'context: ../..': 'context: ' + str(ROOT),
        './initdb:': str(deploy/'initdb') + ':',
        '../../Database/mariadb:': str(ROOT/'Database/mariadb') + ':',
        './seed:': str(deploy/'seed') + ':',
        '    ports:\n      - "${DDTANK_DB_BIND:-127.0.0.1}:16207:16207"': '',
        '      - "16200:16200"': '      - "127.0.0.1:16400:16200"',
        '      - "${DDTANK_ADMIN_BIND:-127.0.0.1}:16201:16201"': '',
        './data/resource-cache:': 'qa-cache:',
        './data/logs:': 'qa-logs:',
        'unless-stopped': '"no"',
        'stop_grace_period: 60s': 'stop_grace_period: 4s',
        '      # Game art fetched': '      - ./start.sh:/usr/local/bin/ddtank-start:ro\n      # Game art fetched',
    }
    for old, new in replacements.items():
        if old not in compose:
            raise ValueError('Docker Compose template changed: ' + old)
        compose = compose.replace(old, new)
    compose += '\n  qa-cache:\n  qa-logs:\n'
    (directory/'compose.yml').write_text(compose)
    env = directory/'.env'
    if not env.exists():
        env.write_text('DDTANK_PUBLIC_URL=http://127.0.0.1:16400\nMARIADB_ROOT_PASSWORD=' + secrets.token_hex(16) + '\nDDTANK_DB_PASSWORD=' + secrets.token_hex(16) + '\n')
        env.chmod(0o600)
    lines = [line for line in env.read_text().splitlines() if not line.startswith('DDTANK_RESOURCE_UPSTREAM=')]
    lines.append('DDTANK_RESOURCE_UPSTREAM=' + args.upstream)
    env.write_text('\n'.join(lines) + '\n')
    start = (deploy/'start.sh').read_text().replace('add LoginUrl "$PUBLIC/Request/CreateLogin.aspx"', 'add LoginUrl "http://127.0.0.1:16200/Request/CreateLogin.aspx"')
    (directory/'start.sh').write_text(start)
    (directory/'start.sh').chmod(0o755)
    print(directory/'compose.yml')

if __name__ == '__main__':
    main()
