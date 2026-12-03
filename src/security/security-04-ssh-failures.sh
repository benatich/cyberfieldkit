#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
printf '[INFO] Output preview; not exhaustive.\n'
cfk_root journalctl -u ssh -u sshd --since "24 hours ago" --no-pager | cfk_grep -Ei "failed|invalid user|authentication failure" | tail -50 | cfk_redact
