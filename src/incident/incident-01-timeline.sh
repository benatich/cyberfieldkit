#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(date -u -Is; hostname; uptime; who; if command -v last >/dev/null; then last -n 15; else printf "[SKIP] last unavailable\n"; exit 69; fi)
