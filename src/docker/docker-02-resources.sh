#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
timeout 20s docker stats --no-stream
