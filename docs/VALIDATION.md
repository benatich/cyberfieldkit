# Validation evidence — v1.2.0-rc.2

Release status: **BLOCKED — candidate only.** Passing container CI is not production qualification.

## GitHub Actions — verified 2026-12-03

- Tested commit: [`ecbf89acfa7d0172a019574466ce884651ad21c1`](https://github.com/benatich/cyberfieldkit/commit/ecbf89acfa7d0172a019574466ce884651ad21c1)
- Branch: `release/v1.2.0-rc.2`
- Workflow: [Candidate qualification — run #47212337050](https://github.com/benatich/cyberfieldkit/actions/runs/47212337050)
- Result: all three matrix jobs completed successfully.

| Check | Debian 12 | Debian 13 | Ubuntu 24.04 |
|---|---|---|---|
| Build from tracked sources | PASS | PASS | PASS |
| Generated artifact SHA-256 verification | PASS | PASS | PASS |
| Regression suite as root | 14/14 | 14/14 | 14/14 |
| Regression suite as ordinary user, reduced PATH | 14/14 | 14/14 | 14/14 |
| Generated code validation and ShellCheck | PASS | PASS | PASS |
| Job conclusion | SUCCESS | SUCCESS | SUCCESS |

The repository contains **14 distinct regression tests**. Each suite ran twice per distribution (root and non-root): 14 × 2 × 3 = **84 successful test executions**, not 84 distinct tests or 84 workflow runs. The logs show two `Ran 14 tests` summaries and an explicit `PASS: ShellCheck` after `python3 scripts/validate.py --require-shellcheck` in each job.

Individual job logs: [Debian 12](https://github.com/benatich/cyberfieldkit/actions/runs/47212337050/job/144632737653) · [Debian 13](https://github.com/benatich/cyberfieldkit/actions/runs/47212337050/job/144632738058) · [Ubuntu 24.04](https://github.com/benatich/cyberfieldkit/actions/runs/47212337050/job/144632738116).

The initial [run #47211527780](https://github.com/benatich/cyberfieldkit/actions/runs/47211527780) passed build, checksums and regression suites but failed lint (13 SC2154 diagnostics and one SC2016 diagnostic per job). The tested follow-up commit initializes prompt variables explicitly and documents one local SC2016 exception for expansion in the child Bash. No global lint rule was disabled.

The CI installs Bash, Dash and Zsh and exercises selected wrappers in all three shells. This is not exhaustive runtime coverage of all 117 diagnostics. ShellCheck analyzes the 117 generated standalone Bash scripts, while the validator checks Bash payload syntax, Dash wrapper syntax, generated output consistency and manifest coverage. Docker and absent-IPv6 scenarios use fixtures; the container matrix does not establish real VM, live Docker or device compatibility.

## Original local package validation (before CI)

Environment: Debian GNU/Linux 13.3 (container), Bash and Dash available. Root and ordinary `nobody` account used. Reduced PATH tested. No target production server changed. These historical package results predate the tested follow-up commit; an older ZIP may still record CI and ShellCheck as NOT RUN.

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
| ShellCheck in original local environment | NOT RUN — executable absent (subsequently passed in CI) |

## Pending qualification

| Check | Status |
|---|---|
| Real Debian and Ubuntu VMs, including genuinely IPv6-disabled hosts | NOT RUN |
| RHEL-family compatibility and SELinux/firewalld coverage | NOT QUALIFIED |
| Actual Docker and system service integration on real hosts | NOT QUALIFIED |
| Actual WebSSH iPad import, echo, prompts and cancellation | NOT RUN |
| Remaining legacy diagnostic semantics and privacy review | PENDING |
| Release signing and stable publication | NOT PERFORMED |
| Candidate WebSSH Gist | NOT PUBLISHED |

The wrappers still embed the runtime; device ergonomics remain pending. Generated files are intentionally excluded from Git and must be built locally. Token filtering is best-effort; all diagnostic output remains sensitive. SHA-256 checksums do not establish publisher authenticity. See [QUALIFICATION.md](QUALIFICATION.md) and [IPAD-ACCEPTANCE.md](IPAD-ACCEPTANCE.md).

**Release status: BLOCKED.** Source evaluation, testing and community contributions are welcome; stable release approval has not been granted.
