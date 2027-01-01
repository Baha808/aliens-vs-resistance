#!/bin/bash
# Makes the files of a release out of this repository: the mod as one .rwmod file, the maps as a zip, and the
# part of CHANGELOG.md that belongs to the newest version. Usage: tools/release.sh <output folder>
# The repository itself is the mod, so that the game can load a copy of it from mods/units. What doesn't belong to the mod
# is left out here. In the mods menu the repository is called "Aliens vs Resistance DEV", a release "Aliens vs Resistance v0.14.3".
set -euo pipefail
cd "$(dirname "$0")/.."; OUT=$(mkdir -p "$1" && cd "$1" && pwd)
V=$(grep -m1 -oE '^## [0-9]+(\.[0-9]+)+' CHANGELOG.md | cut -c4-)
awk '/^## [0-9]/{n++; next} n==1' CHANGELOG.md > "$OUT/notes.md"
printf '\n---\n**Install:** put `Aliens.vs.Resistance.rwmod` into `Rusted Warfare/mods/units`, and the content of `Aliens.vs.Resistance.maps.zip` into `Rusted Warfare/mods/maps`. Remove older copies of the mod first. Everybody in a match needs the same version.\n' >> "$OUT/notes.md"
rm -f "$OUT"/*.rwmod "$OUT"/*.zip
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
git archive HEAD | tar -x -C "$T"
(cd "$T" && rm -rf .git* README.md CHANGELOG.md discord maps pictures tools)
sed -i -E "s/^(title: .*) DEV\$/\1 v$V/" "$T/mod-info.txt"
grep -q "^title: .* v$V\$" "$T/mod-info.txt" || { echo "the title in mod-info.txt has to end with DEV"; exit 1; }
(cd "$T" && zip -q -9 -r "$OUT/Aliens.vs.Resistance.rwmod" .)
(cd maps && zip -q -9 -r "$OUT/Aliens.vs.Resistance.maps.zip" .)
# The game finds the mod only if mod-info.txt lies directly in the .rwmod, not in a folder inside it
unzip -Z1 "$OUT/Aliens.vs.Resistance.rwmod" mod-info.txt >/dev/null 2>&1 || { echo "mod-info.txt is not at the top of the .rwmod"; exit 1; }
for F in "$OUT"/*.rwmod "$OUT"/*.zip; do unzip -tqq "$F"; done
echo "maps: $(unzip -Z1 "$OUT/Aliens.vs.Resistance.maps.zip" | grep -c '\.tmx$')"
echo "$V" > "$OUT/version.txt"; echo "version $V"
