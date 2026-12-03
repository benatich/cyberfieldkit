#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
ids=$(docker ps -aq)
if [ -z "$ids" ]; then printf 'No matching containers.\n'; exit 0; fi
while IFS= read -r c; do
    docker inspect --format '{{.Name}} Status={{.State.Status}} RestartCount={{.RestartCount}} OOM={{.State.OOMKilled}} Exit={{.State.ExitCode}}' "$c"
done <<< "$ids"
