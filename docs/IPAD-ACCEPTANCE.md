# WebSSH device acceptance — NOT RUN

Use WebSSH on a disposable authorized host with Bash installed. Do not change the production login shell, existing Gist or existing snippet library. Create new temporary entries by copying the contents of the generated snippets below. Record iPadOS/WebSSH versions, remote distribution, shell, output, exit code if visible, and whether the pasted wrapper is echoed. Do not share raw terminal output or credentials.

| Test | Snippet | Expected behavior |
|---|---|---|
| Bash login | system-09-os.sh | OS info, DONE, usable prompt |
| Dash login | system-09-os.sh | Same result, no shell parse errors |
| Zsh login | system-09-os.sh | Same result, no shell parse errors |
| Valid interactive input | packages-04-version.sh | Enter bash; version or an explicit unavailable status |
| Invalid input | packages-04-version.sh | Enter !invalid!; INVALID, exit 64 |
| Cancellation | packages-04-version.sh | Ctrl-C or Ctrl-D at prompt; returns control; no next command executed automatically |
| Repeat | system-09-os.sh twice | No retained input or state, usable prompt |
| Kernel | security-16-kernel.sh | Known values retained, missing keys UNKNOWN |

Use a disposable session for each shell (e.g. launch `bash`, `dash` or `zsh` from the existing shell, then `exit`); no account shell change required. Ctrl-C behavior and terminal echo are device acceptance criteria, not established by local non-TTY tests. Record whether multiline paste, terminal echo, quoting and interaction are acceptable. If not, stop the release and evaluate a smaller per-snippet runtime or a separately installed CLI; do not silently make snippets depend on an external file or download.
