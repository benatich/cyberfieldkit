#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(who; w; if command -v last >/dev/null; then last -n 10; else printf "[SKIP] last unavailable\n"; exit 69; fi)
