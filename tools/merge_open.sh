#!/bin/bash
# Puts all open pull requests on top of main, for a DEV build. Drafts and pull requests from copies of the repository are left
# out. One that doesn't fit together with the others is skipped. Writes the list of what is inside.
# Usage: tools/merge_open.sh <pulls.json from the GitHub API> <file for the list>
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"; LIST=$2; : > "$LIST"
# Two pull requests often both add a version at the top of CHANGELOG.md. For a DEV build both texts may stay
echo '*.md merge=union' > "$(git rev-parse --git-path info/attributes)"
jq -r 'sort_by(.number)[] | select(.draft | not) | select(.head.repo.full_name == .base.repo.full_name) | "\(.number)\t\(.title | gsub("[\t\r\n]"; " "))"' "$1" |
while IFS=$'\t' read -r N TITLE; do
  git fetch -q origin "refs/pull/$N/head"
  if git merge -q --no-edit FETCH_HEAD >/dev/null 2>&1; then printf -- '- #%s %s\n' "$N" "$TITLE" >> "$LIST"
  else git merge --abort; printf -- '- NOT inside, it conflicts with the rest: #%s %s\n' "$N" "$TITLE" >> "$LIST"; echo "::warning::#$N conflicts, left out of the DEV build"; fi
done
[ -s "$LIST" ] || echo '- no open pull requests' >> "$LIST"
cat "$LIST"
