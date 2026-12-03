#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
cfk_root journalctl -k -p warning --since '24 hours ago' -n 50 --no-pager 2>&1 | cfk_redact
