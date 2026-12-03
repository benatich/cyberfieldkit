#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
if [ ! -r /var/log/apt/history.log ]; then printf '[UNKNOWN] APT history absent or inaccessible\n'; exit 69; fi
tail -80 /var/log/apt/history.log | cfk_redact
