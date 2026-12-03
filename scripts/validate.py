#!/usr/bin/env python3
"""Static checks; ShellCheck is mandatory in CI and for a qualified release."""
from pathlib import Path
import json, shlex, shutil, subprocess, sys
root = Path(__file__).resolve().parents[1]
subprocess.run([sys.executable, str(root/'scripts/build.py'), '--check'], check=True)
files = sorted((root/'snippets').glob('*.sh'))
manifest = json.loads((root/'snippets/webssh.json').read_text())
assert manifest['version'] == 1 and len(files) == 117
assert set(manifest['files']) == {p.name for p in files}
for p in files:
    args = shlex.split(p.read_text())
    assert len(args) == 3 and args[:2] == ['bash','-c'], p.name
    assert p.stat().st_size <= 256 * 1024, p.name
    subprocess.run(['bash','-n','-c',args[2]],check=True)
    subprocess.run(['dash','-n',str(p)],check=True)
    subprocess.run(['bash','-n',str(root/'dist/linux'/p.name)],check=True)
    m = manifest['files'][p.name]
    assert all(k in m for k in ('name','summary','os','icon','danger','root'))
    assert isinstance(m['root'],bool) and isinstance(m['danger'],bool)
    assert 'linux' in m['os']
print('PASS: 117 Bash payloads, Dash wrappers, Linux scripts and manifest entries')
if shutil.which('shellcheck'):
    subprocess.run(['shellcheck','--shell=bash', *map(str, sorted((root/'dist/linux').glob('*.sh')))],check=True)
    print('PASS: ShellCheck')
elif '--require-shellcheck' in sys.argv:
    sys.exit('BLOCKED: ShellCheck unavailable')
else:
    print('NOT RUN: ShellCheck unavailable; release not qualified')
