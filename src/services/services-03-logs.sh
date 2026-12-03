#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
svc=''
cfk_read 'Service unit name: ' svc
if [[ ! "$svc" =~ ^[A-Za-z0-9][A-Za-z0-9_.@-]{0,200}$ ]]; then cfk_invalid; fi
cfk_root journalctl -u "$svc" -n 50 --no-pager 2>&1 | cfk_redact
