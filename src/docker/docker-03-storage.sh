#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
timeout 30s docker system df
