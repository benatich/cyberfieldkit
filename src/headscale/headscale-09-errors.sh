#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf '[CAUTION] Best-effort token masking only; output remains sensitive. Do not publish raw results.\n' >&2
(cfk_root journalctl -u headscale -p warning --since '24 hours ago' -n 50 --no-pager | cfk_redact)
