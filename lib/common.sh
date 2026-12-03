# Shared runtime. The generated script executes in its own Bash process.
export PATH=/usr/local/sbin:/usr/sbin:/sbin:/usr/local/bin:/usr/bin:/bin
export LC_ALL=C SYSTEMD_PAGER=cat PAGER=cat
set -e -o pipefail
cfk_finish() {
    local rc=$?
    case "$rc" in
        0) printf '[DONE] Command completed; not a security compliance verdict. Review UNKNOWN/SKIP notices.\n' >&2 ;;
        64) printf '[INVALID] Input rejected or cancelled.\n' >&2 ;;
        69|127) printf '[SKIP] Required capability unavailable.\n' >&2 ;;
        77) printf '[DENIED] Required privileges unavailable.\n' >&2 ;;
        124) printf '[TIMEOUT] Results may be incomplete.\n' >&2 ;;
        *) printf '[ERROR] Exit %s; results may be incomplete.\n' "$rc" >&2 ;;
    esac
}
trap cfk_finish EXIT
cfk_need() {
    local tool
    for tool in "$@"; do
        if ! command -v "$tool" >/dev/null 2>&1; then
            printf '[SKIP] Executable not found on standard system PATH: %s\n' "$tool" >&2
            exit 69
        fi
    done
}
cfk_root() {
    local executable
    cfk_need "$1"
    if [[ "$1" == timeout && $# -ge 3 ]]; then cfk_need "$3"; fi
    executable=$(command -v "$1")
    shift
    if (( EUID == 0 )); then
        "$executable" "$@"
    else
        if ! command -v sudo >/dev/null 2>&1; then
            printf '[DENIED] Root or authorized sudo required.\n' >&2
            return 77
        fi
        sudo -- "$executable" "$@"
    fi
}
cfk_read() {
    if ! IFS= read -r -p "$1" "$2"; then exit 64; fi
}
cfk_invalid() { exit 64; }
cfk_grep() {
    local rc
    if grep "$@"; then return 0; else rc=$?; fi
    if (( rc == 1 )); then printf '[INFO] No matching lines.\n' >&2; return 0; fi
    return "$rc"
}
cfk_redact() {
    # Recognized patterns only. Never assume that output is safe to share.
    sed -E \
        -e '/-----BEGIN [^-]*PRIVATE KEY-----/,/-----END [^-]*PRIVATE KEY-----/c\[REDACTED PRIVATE KEY BLOCK]' \
        -e 's/(hskey-|tskey-|gh[pousr]_|github_pat_)[A-Za-z0-9_-]+/[REDACTED TOKEN]/g' \
        -e 's/([Bb][Ee][Aa][Rr][Ee][Rr][[:space:]]+)[A-Za-z0-9._~+\/-]+/\1[REDACTED TOKEN]/g' \
        -e 's/eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+/[REDACTED JWT]/g' \
        -e 's#(https?://)[^/@[:space:]]+:[^/@[:space:]]+@#\1[REDACTED]@#g'
}
