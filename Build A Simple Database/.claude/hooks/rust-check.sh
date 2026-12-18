#!/usr/bin/env bash
# PostToolUse (Edit|Write|MultiEdit): after a .rs file changes, run cargo fmt and clippy
# on its crate. Warnings go back to Claude (exit 2) so it can explain them.
set -uo pipefail

file=$(jq -r '.tool_input.file_path // empty')
[[ "$file" == *.rs ]] || exit 0

# Walk up from the edited file to the nearest Cargo.toml.
dir=$(dirname "$file")
while [[ "$dir" != "/" && ! -f "$dir/Cargo.toml" ]]; do dir=$(dirname "$dir"); done
[[ -f "$dir/Cargo.toml" ]] || exit 0
cd "$dir" || exit 0

cargo fmt --quiet 2>/dev/null

out=$(cargo clippy --all-targets --quiet --message-format=short 2>&1)
if [[ -n "$out" ]]; then
  {
    echo "cargo clippy reported issues in $(basename "$dir"):"
    echo "$out" | head -40
    echo "(Explain these to the user; don't rewrite their code unless asked.)"
  } >&2
  exit 2
fi
exit 0
