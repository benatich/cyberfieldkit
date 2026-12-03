#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
pkg=''
cfk_read 'Exact package name: ' pkg
if [[ ! "$pkg" =~ ^[A-Za-z0-9][A-Za-z0-9.+_:-]*$ ]]; then cfk_invalid; fi
if command -v dpkg-query >/dev/null; then dpkg-query -W -- "$pkg"; elif command -v rpm >/dev/null; then rpm -q -- "$pkg"; else printf '[SKIP] No supported package manager\n'; exit 69; fi
