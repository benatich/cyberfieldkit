#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
cfk_root journalctl -u ssh -u sshd --since '24 hours ago' --no-pager -g 'Accepted ' -n 50 2>&1 | cfk_redact
