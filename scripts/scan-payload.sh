#!/usr/bin/env bash
# Fails if the tree contains signs of the malware that infected the old katha-aac repo
# (see SECURITY.md). Reads files only; never runs npm, node or project code.
# Usage: bash scripts/scan-payload.sh [dir]   (default: current directory)
set -uo pipefail

ROOT="${1:-.}"
cd "$ROOT" || exit 2
fail=0
report() { echo "FAIL: $1"; fail=1; }

# Text files to scan: everything except git data, installed packages and the lockfile.
files() {
  find . \( -path ./.git -o -path ./node_modules \) -prune -o -type f \
    ! -name package-lock.json "$@" -print0
}

# 1. Code hidden after a long run of spaces/tabs (pushed off-screen in editors).
#    Markdown is skipped: its tables are padded with spaces and it never runs.
hits=$(files ! -name '*.md' | xargs -0 grep -lIP '[\t ]{50,}\S' 2>/dev/null)
[ -n "$hits" ] && report "code hidden after whitespace in:"$'\n'"$hits"

# 2. Files this project never needs and the attack used.
hits=$(find . \( -path ./.git -o -path ./node_modules \) -prune -o \
  \( -path ./init -o -path '*/.vscode/*' -o -name '*.bat' -o -name '*.cmd' \
     -o -name '*.ps1' -o -name '*.vbs' -o -name '*.exe' \) -print)
[ -n "$hits" ] && report "forbidden files:"$'\n'"$hits"

# 3. npm scripts that run code on install or start the old loader.
if [ -f package.json ]; then
  grep -nE '"(preinstall|install|postinstall|prepare)"\s*:|node init' package.json \
    && report "package.json runs a lifecycle hook or 'node init'"
fi

# 4. Download-and-run loaders (the blockchain loader used urllib + subprocess + fromhex).
#    The app's own SQLite calls (execSync) are not matched.
hits=$(files ! -name '*.md' | xargs -0 grep -nIE \
  'child_process|subprocess|urlopen|urllib\.request|bytes\.fromhex|\beval\(|new Function\(|ethplorer|publicnode|https?://[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' \
  2>/dev/null | grep -v '^./scripts/scan-payload.sh:')
[ -n "$hits" ] && report "download/exec pattern:"$'\n'"$hits"

# 5. The attack hid its helper file from git.
grep -qs 'config.bat' .gitignore && report ".gitignore hides config.bat"

if [ "$fail" -eq 0 ]; then echo "scan-payload: clean"; else exit 1; fi
