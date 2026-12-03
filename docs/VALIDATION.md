# Actual local validation — v1.2.0-rc.2

Environment: Debian GNU/Linux 13.3 (container), Bash and Dash available. Root and ordinary `nobody` account used. Reduced PATH tested. No target production server changed.

| Check | Result |
|---|---|
| Deterministic generation | PASS — 117 sources, 235 generated files |
| Bash payload, outer Dash and standalone Bash syntax | PASS — 117 each |
| Manifest coverage | PASS — 117/117 |
| SHA-256 generated artifacts and license | PASS — 236/236 |
| Regression suite | PASS — 14 tests as root, same 14 as nobody |
| No-IPv6 fixture | PASS — other keys printed, IPv6 UNKNOWN, no generic failure |
| Failed sysctl fixture | PASS — later keys printed, nonzero exit |
| Empty procfs fixture | PASS — UNKNOWN + SKIP, exit 69 |
| Live kernel read | PASS — local container only |
| ShellCheck | NOT RUN — executable absent |
| Debian 12 / 13 and Ubuntu 24.04 GitHub CI | NOT RUN |
| Zsh, real VMs, actual Docker | NOT RUN |
| Actual WebSSH import, echo, prompts and cancellation | NOT RUN |
| Release signing and public publication | NOT PERFORMED |

Fixtures simulate absent procfs entries and sysctl failures; they do not prove operation on a real IPv6-disabled VM. Other regression coverage from RC.1 is retained. The wrappers still embed the runtime; size and echo acceptance are pending. Source-only Git layout avoids generated diffs; the downloadable ZIP retains generated files. All security output remains sensitive. See QUALIFICATION.md and IPAD-ACCEPTANCE.md.

Release status: **BLOCKED**.
