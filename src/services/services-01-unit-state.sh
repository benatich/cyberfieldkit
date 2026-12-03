#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
svc=''
cfk_read 'Service unit name (e.g. ssh.service): ' svc
if [[ ! "$svc" =~ ^[A-Za-z0-9][A-Za-z0-9_.@-]{0,200}$ ]]; then cfk_invalid; fi
systemctl show "$svc" --no-pager -p Id -p LoadState -p ActiveState -p SubState -p UnitFileState -p Result
