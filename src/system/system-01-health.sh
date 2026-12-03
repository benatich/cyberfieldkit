#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
hostname; date -Is; uptime; free -h; timeout 8s df -lhT -x tmpfs -x devtmpfs
