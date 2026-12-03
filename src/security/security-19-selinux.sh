#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need getenforce
getenforce
if command -v sestatus >/dev/null; then sestatus; else printf "[SKIP] Optional sestatus unavailable\n"; fi
