#!/usr/bin/env python3
"""Deterministic, inspectable Bash and WebSSH outputs from one source."""
from pathlib import Path
import hashlib, json, shlex, sys
ROOT = Path(__file__).resolve().parents[1]
common = (ROOT / 'lib/common.sh').read_text()
meta = json.loads((ROOT / 'src/webssh.json').read_text())
sources = sorted((ROOT / 'src').glob('*/*.sh'))
assert len(sources) == 117
assert {p.name for p in sources} == set(meta['files'])
outputs = {}
for source in sources:
    body = '\n'.join(source.read_text().splitlines()[2:]) + '\n'
    payload = '# CyberFieldKit v1.2.0-rc.2 | MIT | local authorized diagnostics\n' + common + '\n' + body
    # shlex.quote preserves the body exactly and works in Bash, Dash and Zsh.
    outputs[ROOT / 'dist/linux' / source.name] = '#!/usr/bin/env bash\n' + payload
    outputs[ROOT / 'snippets' / source.name] = 'bash -c ' + shlex.quote(payload) + '\n'
outputs[ROOT / 'snippets/webssh.json'] = json.dumps(meta, ensure_ascii=False, indent=2) + '\n'
if '--check' in sys.argv:
    for p, expected in outputs.items():
        assert p.is_file() and p.read_text() == expected, f'Stale generated file: {p}'
    for folder in ('snippets', 'dist/linux'):
        assert set((ROOT / folder).glob('*.sh')) == {p for p in outputs if p.parent == ROOT/folder and p.suffix == '.sh'}
else:
    for p, content in outputs.items():
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(content)
        if p.suffix == '.sh' and p.parent.name == 'linux': p.chmod(0o755)
    files = sorted(outputs) + [ROOT/'LICENSE']
    (ROOT/'SHA256SUMS').write_text(''.join(f'{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(ROOT)}\n' for p in files))
print(f'PASS: {len(sources)} sources; {len(outputs)} generated files')
