#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf 'CLI policy retrieval; file-mode support depends on version/configuration. Do not treat an error as an empty policy.\n'
cfk_root timeout 15s headscale policy get
