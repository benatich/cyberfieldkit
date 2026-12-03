#!/usr/bin/env python3
"""Static validation only. Run from any directory; never executes a snippet."""
from pathlib import Path
import collections, json, subprocess, hashlib, sys
root = Path(__file__).resolve().parents[1]
folder = root / 'snippets'
files = sorted(folder.glob('*.sh'))
manifest = json.loads((folder / 'webssh.json').read_text())
counts = collections.Counter(p.name.split('-', 1)[0] for p in files)
assert manifest['version'] == 1
assert len(files) == 112, f'Unexpected script count: {len(files)}'
assert set(manifest['files']) == {p.name for p in files}, 'Manifest coverage mismatch'
assert len(counts) == 10
for p in files:
    assert p.stat().st_size <= 256 * 1024, p.name
    subprocess.run(['bash','-n',str(p)],check=True)
    metadata = manifest['files'][p.name]
    assert all(k in metadata for k in ('name','summary','os','icon','danger','root')), p.name
    assert isinstance(metadata['root'],bool) and isinstance(metadata['danger'],bool)
    assert 'linux' in metadata['os']
print('PASS: 112 scripts, Bash syntax, manifest coverage, size and metadata')
print(dict(sorted(counts.items())))
# Regenerate after reviewed source edits: python3 scripts/validate.py --write-checksums
if '--write-checksums' in sys.argv:
    paths=files+[folder/'webssh.json',root/'LICENSE']
    (root/'SHA256SUMS').write_text(''.join(f'{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(root)}\n' for p in paths))
