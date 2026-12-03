#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
(systemctl show headscale --no-pager -p ActiveState -p SubState -p User -p Group -p MainPID -p MemoryCurrent -p NRestarts)
