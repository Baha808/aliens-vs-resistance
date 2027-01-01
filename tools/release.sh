#!/bin/bash
# Makes the files to download out of this repository: the mod as one .rwmod file, the maps as a zip, and the
# part of CHANGELOG.md that belongs to the newest version. Usage: tools/release.sh <output folder> [name of a DEV build]
# In the mods menu of the game a release is called "Aliens vs Resistance v0.14.3", a DEV build "Aliens vs Resistance DEV".
set -euo pipefail
cd "$(dirname "$0")/.."; OUT=$(mkdir -p "$1" && cd "$1" && pwd); DEV=${2:-}
V=$(grep -m1 -oE '^## [0-9]+(\.[0-9]+)+' CHANGELOG.md | cut -c4-)
if [ -n "$DEV" ]; then MOD="$OUT/Aliens.vs.Resistance.DEV.rwmod"; else MOD="$OUT/Aliens.vs.Resistance.rwmod"; fi
awk '/^## [0-9]/{n++; next} n==1' CHANGELOG.md > "$OUT/notes.md"
printf '\n---\n**Install:** put `Aliens.vs.Resistance.rwmod` into `Rusted Warfare/mods/units`, and the content of `Aliens.vs.Resistance.maps.zip` into `Rusted Warfare/mods/maps`. Remove older copies of the mod first. Everybody in a match needs the same version.\n' >> "$OUT/notes.md"
rm -f "$OUT"/*.rwmod "$OUT"/*.zip
(cd mod && zip -q -9 -r "$MOD" .)
(cd maps && zip -q -9 -r "$OUT/Aliens.vs.Resistance.maps.zip" .)
# The title in the mods menu. Only the copy in the .rwmod gets it, mod/mod-info.txt stays as it is
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
if [ -n "$DEV" ]; then sed -e 's/^title:.*/& DEV/' -e "s/^description: /&$DEV. /" mod/mod-info.txt > "$T/mod-info.txt"
else sed -e "s/^title:.*/& v$V/" mod/mod-info.txt > "$T/mod-info.txt"; fi
(cd "$T" && zip -q -9 "$MOD" mod-info.txt)
# The game finds the mod only if mod-info.txt lies directly in the .rwmod, not in a folder inside it
[ -f mod/mod-info.txt ] || { echo "mod-info.txt is not at the top of the .rwmod"; exit 1; }
for F in "$OUT"/*.rwmod "$OUT"/*.zip; do unzip -tqq "$F"; done
unzip -p "$MOD" mod-info.txt | grep '^title:'
echo "maps: $(unzip -Z1 "$OUT/Aliens.vs.Resistance.maps.zip" | grep -c '\.tmx$')"
echo "$V" > "$OUT/version.txt"; echo "version $V"
