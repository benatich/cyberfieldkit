#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
(docker info --format '{{json .SecurityOptions}}')
