#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need docker
ids=$(docker ps -aq)
if [ -z "$ids" ]; then printf 'No containers found in current Docker context.\n'; exit 0; fi
printf 'Current Docker context; read-only inspection. Findings require policy/context review.\n'
total=0; running=0; unhealthy=0; privileged=0; oom=0; restarting=0
while IFS= read -r c; do
    entry=$(docker inspect --format '{{.Name}} {{.State.Status}} {{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}} {{.HostConfig.Privileged}} {{.State.OOMKilled}} {{.RestartCount}}' "$c")
    read -r name state health priv killed restarts <<< "$entry"
    printf '%s state=%s health=%s privileged=%s oom=%s restarts=%s\n' "$name" "$state" "$health" "$priv" "$killed" "$restarts"
    total=$((total+1))
    if [[ "$state" == running ]]; then running=$((running+1)); fi
    if [[ "$health" == unhealthy ]]; then unhealthy=$((unhealthy+1)); fi
    if [[ "$priv" == true ]]; then privileged=$((privileged+1)); fi
    if [[ "$killed" == true ]]; then oom=$((oom+1)); fi
    if [[ "$state" == restarting ]]; then restarting=$((restarting+1)); fi
done <<< "$ids"
printf '\nContainers=%s Running=%s Unhealthy=%s Privileged=%s OOM=%s Restarting=%s\n' "$total" "$running" "$unhealthy" "$privileged" "$oom" "$restarting"
if (( unhealthy + privileged + oom + restarting > 0 )); then printf '[WARN] Review flagged states; not proof of compromise.\n'; fi
