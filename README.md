<p align="center"><img src="assets/banner.svg" alt="CyberFieldKit — Diagnose. Investigate. Defend." width="100%"></p>

# CyberFieldKit

**Diagnose. Investigate. Defend.** — *From the server room to your pocket.*

**v1.2.0-rc.2 — Release candidate. Not qualified for production. Do not publish as a stable release.**

CyberFieldKit is a defensive, diagnostic-first Linux field kit for sysadmins, infrastructure engineers and Blue Team operators. It provides 117 commands in 10 modules, with standalone Bash executables and independently usable WebSSH snippets generated from the same sources. No agent or automatic remediation is required.

## Modules

| Module | Count | Scope |
|---|---:|---|
| SYSTEM | 18 | CPU, memory, processes, kernel, pressure |
| SECURITY | 19 | SSH, firewall, privileges, audit tools |
| NETWORK | 12 | Interfaces, sockets, routes, DNS, authorized probes |
| STORAGE | 9 | I/O, LVM, NFS, filesystems, RAID |
| DOCKER | 16 | Container health, privileges, resources |
| HEADSCALE | 9 | VPN coordination, logs, policy, health |
| TAILSCALE | 6 | VPN client, authorized probes |
| SERVICES | 9 | Generic systemd services, logs, TLS metadata |
| PACKAGES | 4 | Package history and versions |
| INCIDENT | 15 | Live triage and bounded persistence inventories |
| Total | 117 |  |

See the [catalogue](catalogue.md), [French guide](docs/FR.md), [validation report](docs/VALIDATION.md), and [qualification gates](docs/QUALIFICATION.md).

## Local evaluation only

Git tracks source files only. The downloadable candidate ZIP also includes generated files; verify its supplied checksums before rebuilding. A clean Git checkout must build locally before validation.

From the extracted candidate root, inspect the sources before running any diagnostics:

```bash
python3 scripts/build.py
sha256sum -c SHA256SUMS
python3 scripts/validate.py
python3 tests/test_regression.py
cat dist/linux/system-01-health.sh
bash dist/linux/system-01-health.sh
```

Run `python3 scripts/validate.py --require-shellcheck` to enforce the lint gate. No packages are installed by these commands. The included CI configuration installs test dependencies only in disposable CI containers. Bash is required on the remote Linux server; WebSSH output explicitly invokes Bash rather than assuming the login shell. Standard system PATH is set inside the isolated process. Custom installation directories are not searched. Core GNU/Linux utilities and optional diagnostic tools must already be available; no permissions are granted by the toolkit.

## WebSSH evaluation

`snippets/` contains the generated, pasteable command texts and `webssh.json`. They are intended for the WebSSH Gist import mechanism. **No candidate Gist is provided or published.** For a pilot, copy one generated snippet into a new test entry and run it on an authorized disposable host. Verify paste/execution, output and interactive prompts on the actual iPad before migrating existing entries. The complete runtime remains embedded in each wrapper for standalone operation; terminal echo and real prompt ergonomics are not yet qualified. Do not replace the existing personal Gist or reimport the entire catalogue during qualification. See [WebSSH Gist documentation](https://webssh.net/documentation/help/howtos/import-snippets-from-github-gist/).

## Safety and output semantics

`[DONE]` means the command process returned success, not that a host is secure. Some optional checks print `UNKNOWN` or `SKIP` and continue. Explicit input rejection uses 64, required capability unavailable uses 69, missing sudo uses 77, timeout uses 124, and other failures retain their command exit codes. A rejected sudo request may return a generic error. Incomplete evidence must not be interpreted as compliance. Some legacy diagnostics remain simple convenience commands, not automatic threat detection.

Best-effort token masking covers recognized Headscale/Tailscale, GitHub, Bearer, JWT, URL credentials and PEM private-key patterns on selected log outputs. It does **not** anonymize users, IPs, hostnames, legacy unprefixed tokens, or arbitrary secrets, and does not cover every output or stderr stream. All output remains sensitive. Never publish raw diagnostics. See [SECURITY.md](SECURITY.md).

Incident response is live triage only, not a forensic acquisition suite. Persistence inventories are metadata-first; inspect contents privately and only on authorized systems. The selected-account SSH inventory requires explicit local-filesystem confirmation and checks conventional paths, not all SSH key sources. SUID/SGID enumeration is limited to direct entries in `/usr/bin` and `/usr/sbin`. Network probes generate traffic. Timeouts cannot guarantee termination of uninterruptible kernel I/O. No intentional service restart, package installation, firewall change or destructive cleanup is included in diagnostic scripts.

## Development

Edit `src/<module>/` and `lib/common.sh`, not generated output. `src/webssh.json` is the metadata source. Run `python3 scripts/build.py`, then validation and regression tests. `dist/linux/` and `snippets/` are generated and intentionally ignored by Git; the downloadable distribution includes them. CI builds from tracked sources and checks determinism. `SHA256SUMS` detects accidental changes to generated files, not malicious modifications of the repository. Authenticity requires a separately trusted signing key and signed release process. See [CONTRIBUTING.md](CONTRIBUTING.md).

MIT — see [LICENSE](LICENSE). Independent project; not affiliated with WebSSH, Docker, Headscale or Tailscale. Some inherited labels and prompts are still in French.
