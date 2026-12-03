#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
if [ ! -r /var/log/dpkg.log ]; then printf '[UNKNOWN] dpkg history absent or inaccessible\n'; exit 69; fi
tail -50 /var/log/dpkg.log | cfk_redact
