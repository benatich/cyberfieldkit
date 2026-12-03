#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
ids=$(docker ps -q)
if [ -z "$ids" ]; then printf 'No matching containers.\n'; exit 0; fi
while IFS= read -r c; do
    docker inspect --format '{{.Name}} MemoryBytes={{.HostConfig.Memory}} NanoCPUs={{.HostConfig.NanoCpus}} PidsLimit={{.HostConfig.PidsLimit}}' "$c"
done <<< "$ids"
