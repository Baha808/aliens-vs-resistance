#!/bin/bash
# Puts the mod and the maps of a release on the branch "download", where the buttons of the README and the links in
# Discord point. The moving pictures on that branch stay. The branch is always one single commit, so old versions of
# the big files don't pile up in the repository. Usage: tools/update_download.sh <version> <folder with the files>
set -euo pipefail
cd "$(dirname "$0")/.."; V=$1; IN=$(cd "$2" && pwd)
git fetch -q --depth 1 origin download; OLD=$(git rev-parse FETCH_HEAD)
T=$(mktemp -d); trap 'git worktree remove --force "$T"' EXIT; git worktree add -q --detach "$T" "$OLD"
cp "$IN/Aliens.vs.Resistance.rwmod" "$IN/Aliens.vs.Resistance.maps.zip" "$T/"
sed -i "1s/.*/# Aliens vs Resistance $V/" "$T/README.md"
git -C "$T" add -A; TREE=$(git -C "$T" write-tree)
if [ "$TREE" = "$(git rev-parse "$OLD^{tree}")" ]; then echo "the download branch has $V already"; exit 0; fi
NEW=$(git commit-tree "$TREE" -m "Aliens vs Resistance $V: files to download")
git push -q --force-with-lease="refs/heads/download:$OLD" origin "$NEW:refs/heads/download"
echo "the download branch has $V now"
