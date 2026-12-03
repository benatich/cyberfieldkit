#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(
    # Variables and substitutions must expand in the authorized child Bash, not its caller.
    # shellcheck disable=SC2016
    cfk_root timeout 10s bash -c 'for x in /proc/[0-9]*/exe; do t=$(readlink "$x" 2>/dev/null) || continue; case "$t" in *" (deleted)") printf "%s -> %s\n" "$x" "$t";; esac; done'
)
