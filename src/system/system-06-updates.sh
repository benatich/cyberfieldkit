#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
if command -v apt >/dev/null; then
    printf 'APT cached metadata only; no refresh performed.\n'
    apt list --upgradable
else
    printf '[SKIP] APT unavailable; other package managers not assessed\n'; exit 69
fi
