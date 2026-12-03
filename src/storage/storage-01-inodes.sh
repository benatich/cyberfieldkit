#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
(timeout 8s df -li -x tmpfs -x devtmpfs)
