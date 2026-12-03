#!/usr/bin/env bash
# Source body; generated distributions embed lib/common.sh.
cfk_need nstat
nstat -azs | cfk_grep -Ei 'Retrans|Timeout|InErr|OutRst|Listen|Drop'
