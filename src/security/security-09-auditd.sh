#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
systemctl show auditd.service --no-pager -p LoadState -p ActiveState -p SubState
cfk_root auditctl -s
