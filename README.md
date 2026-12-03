<p align="center"><img src="assets/banner.svg" alt="CyberFieldKit — Diagnose. Investigate. Defend." width="100%"></p>

# CyberFieldKit

**Diagnose. Investigate. Defend.**

*From the server room to your pocket.*

[![Release](https://img.shields.io/badge/release-v1.1.1-20e6ca?style=flat-square)](CHANGELOG.md)
[![Snippets](https://img.shields.io/badge/snippets-112-45a8ff?style=flat-square)](catalogue.md)
[![License](https://img.shields.io/badge/license-MIT-20e6ca?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Linux-334155?style=flat-square)](#requirements)
[![WebSSH](https://img.shields.io/badge/WebSSH-ready-45a8ff?style=flat-square)](#quick-start--webssh)

[Explore the catalogue](catalogue.md) · [Import into WebSSH](https://gist.github.com/benatich/e8b58c8356ef37809b417f308d5909b1) · [Guide en français](docs/FR.md) · [Contribute](CONTRIBUTING.md)

## Mission

When an infrastructure fails, every second matters. Stop hunting through old notes for the right command. CyberFieldKit brings **112 focused Linux diagnostic snippets** into one portable collection, designed for system and network administrators, infrastructure engineers, cybersecurity practitioners, SOC analysts and ethical hackers working on authorized systems.

Inspect resource pressure, investigate unexpected activity, understand network flows, review container security and diagnose your VPN — from a Linux terminal or WebSSH on iPhone, iPad and Mac. No monitoring agent or background daemon is required by the toolkit.

**Observe first. Understand the system. Act with confidence.**

## Arsenal / 10 modules

| Module | Snippets | What you can inspect |
|---|---:|---|
| `SYSTEM` | 18 | CPU, memory, load, PSI, OOM, uptime, kernel and process state |
| `SECURITY` | 19 | SSH posture, authentication, privileges, firewall, auditd, AppArmor, SELinux |
| `NETWORK` | 12 | Interfaces, sockets, routes, DNS, neighbors, TCP counters and authorized connectivity |
| `STORAGE` | 9 | I/O latency, inodes, LVM, RAID, NFS, journal usage, open deleted files |
| `DOCKER` | 16 | Container health, resource usage, capabilities, mounts, networks and socket permissions |
| `HEADSCALE` | 9 | Nodes, users, policy, permissions, local health and logs |
| `TAILSCALE` | 6 | VPN status, interface, client logs, connectivity and NAT/DERP diagnostics |
| `SERVICES` | 9 | systemd, service health, logs, Caddyfile adaptation and TLS metadata |
| `PACKAGES` | 4 | APT, dpkg and RPM history and package versions |
| `INCIDENT RESPONSE` | 10 | Live triage: timeline, process tree, persistence clues, audit events and SHA-256 |
| **Total** | **112** | **Diagnostic-first, modular and reusable** |

See the [complete catalogue](catalogue.md) for per-snippet privileges, prompts and network activity. Snippet labels and several prompts are currently in French; this landing page is English, with a French quick-start guide.

## Quick start — WebSSH

1. Install [WebSSH](https://webssh.net/) 32.7 or later.
2. Open **Snippets → … → Import from Gist…**.
3. Paste the [official community Gist URL](https://gist.github.com/benatich/e8b58c8356ef37809b417f308d5909b1) and select **Search**.
4. Review the content and select the 112 `.sh` files only. Do not select `LICENSE` (it is included to preserve the license notice); `webssh.json` is recognized as metadata, not imported as a command.
5. Import. Open an authorized SSH session and try **SYSTEM | Health check** first.

The free WebSSH tier holds three snippets; check your edition if importing the full collection. No command runs merely because it was imported. On WebSSH 33.4 or later, group snippets by category with multi-selection; groups and tags are not assigned automatically by this manifest. See the [official import documentation](https://webssh.net/documentation/help/howtos/import-snippets-from-github-gist/).

## Quick start — Linux terminal

```bash
git clone https://github.com/benatich/cyberfieldkit.git
cd cyberfieldkit
sha256sum -c SHA256SUMS
python3 scripts/validate.py
# Read the command before running it:
cat snippets/system-01-health.sh
bash snippets/system-01-health.sh
```

No installation is performed by these commands on a target system. Cloning and WebSSH import require Internet access; individual local diagnostics do not necessarily need it. Never enable Internet access on an isolated network merely to use this toolkit.

### Requirements

- Linux and Bash; primarily designed for Ubuntu/Debian and systemd. Selected RPM/SELinux diagnostics are useful on RHEL-family systems. Full cross-distribution compatibility has not been tested.
- Optional existing packages include `sysstat`, `iproute2`, `lsof`, `lvm2`, `nfs-common`/`nfs-utils`, `auditd`, Docker, Headscale and Tailscale. No automatic dependency installation.
- Use only existing authorized `sudo` or Docker access. Do not weaken permissions to make a snippet work.
- Some commands prompt for input and/or sudo authentication: use an interactive terminal, not unattended multi-host execution.

## Field playbooks

| Situation | Suggested sequence |
|---|---|
| Linux slowdown | `system-01-health` → `system-11-pressure` → `system-15-pidstat` → `storage-02-io` |
| Suspicious login | `security-03-ssh-logs` → `security-17-ssh-success` → `incident-02-process-tree` → `incident-04-unit-files` |
| Container anomaly | `docker-07-health` → `docker-12-restarts` → `docker-06-privileges` → `docker-11-caps` |
| VPN unreachable | `headscale-01-nodes` → `headscale-04-health` → `tailscale-01-status` → `tailscale-02-netcheck` |

Commands run on their appropriate hosts. The Headscale health probe assumes a local HTTP backend on `127.0.0.1:8080`; adapt it for other configurations. Network tests must be authorized and appropriate for the network.

## Safety model

This is a **defensive diagnostic collection**, not an exploit framework, autonomous remediation engine or forensic acquisition suite. It contains no intended configuration changes, package installation, service restarts, firewall changes or destructive cleanup. Diagnostics can still consume resources, create logs or access timestamps, and some perform network requests. Review scripts before execution and keep sensitive output private. A clean report does not prove a system is uncompromised. TLS metadata is not certificate chain verification. The Debian/Ubuntu reboot marker is not a universal reboot assessment. Caddyfile adaptation is not full configuration validation. See [SECURITY.md](SECURITY.md).

## Validation and contribution

Run `python3 scripts/validate.py` and `sha256sum -c SHA256SUMS` after downloading. The release was checked for Bash syntax, manifest coverage and a targeted scan for project-specific details. The community revision has not been fully runtime-tested on real hosts or imported into WebSSH; see [validation notes](docs/VALIDATION.md).

Issues and pull requests are welcome. Prefer small, auditable, non-destructive commands and document distribution support, privileges, network activity and limitations. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License & credits

MIT — see [LICENSE](LICENSE). Designed with AI-assisted drafting and validation. Independent community project; not affiliated with WebSSH, Docker, Headscale or Tailscale.

**Built for operators. Shared with the community.**
