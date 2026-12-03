#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need systemctl
systemctl list-units --type=service --state=running --no-pager
