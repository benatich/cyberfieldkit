#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
cfk_root journalctl -k --since '7 days ago' --no-pager -g 'I/O error|Buffer I/O|EXT4-fs error|XFS.*error|nvme.*timeout' -n 50 2>&1 | cfk_redact
