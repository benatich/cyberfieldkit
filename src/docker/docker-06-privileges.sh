#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
ids=$(docker ps -q)
if [ -z "$ids" ]; then printf 'No running containers.\n'; exit 0; fi
while IFS= read -r c; do
    docker inspect --format '{{.Name}} User={{.Config.User}} Privileged={{.HostConfig.Privileged}} Network={{.HostConfig.NetworkMode}} ReadOnly={{.HostConfig.ReadonlyRootfs}}' "$c"
done <<< "$ids"
