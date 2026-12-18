#!/usr/bin/env bash
# Stop: run cargo test when any .rs file in sqliter/ changed since the last run.
# On failure, Claude is told to report it (not fix it), once per stop.
set -uo pipefail

input=$(cat)
# Already re-prompted by this hook once: let Claude stop.
[[ $(jq -r '.stop_hook_active // false' <<<"$input") == "true" ]] && exit 0

crate="${CLAUDE_PROJECT_DIR:-$(pwd)}/sqliter"
[[ -f "$crate/Cargo.toml" ]] || exit 0
cd "$crate" || exit 0

stamp="target/.claude-last-test"
if [[ -f "$stamp" ]] && [[ -z $(find src tests -name '*.rs' -newer "$stamp" 2>/dev/null | head -1) ]]; then
  exit 0
fi

out=$(cargo test --quiet 2>&1)
status=$?
mkdir -p target && touch "$stamp"

if [[ $status -ne 0 ]]; then
  {
    echo "cargo test failed after this turn's changes:"
    echo "$out" | tail -40
    echo "Tell the user which tests fail and why, briefly. Don't fix them unless they ask."
  } >&2
  exit 2
fi
exit 0
