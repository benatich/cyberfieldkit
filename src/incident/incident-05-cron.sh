#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
printf 'Cron persistence inventory. Metadata only; review file contents privately. No user home traversal.\n'
for d in /etc/crontab /etc/anacrontab /etc/cron.d /etc/cron.hourly /etc/cron.daily /etc/cron.weekly /etc/cron.monthly /var/spool/cron /var/spool/anacron; do
    if cfk_root test -e "$d"; then
        cfk_root timeout 8s find "$d" -xdev -maxdepth 2 \( -type f -o -type l \) -printf '%TY-%Tm-%Td %TH:%TM %m %u %p -> %l\n'
    else printf '[UNKNOWN] Not found or inaccessible: %s\n' "$d"; fi
done
