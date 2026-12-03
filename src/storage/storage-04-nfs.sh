#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need findmnt
findmnt -rn -t nfs,nfs4 -o TARGET,SOURCE,FSTYPE || { rc=$?; printf '[UNKNOWN] findmnt returned %s (no match or error)\n' "$rc"; }
cfk_need nfsstat
timeout 5s nfsstat -c
