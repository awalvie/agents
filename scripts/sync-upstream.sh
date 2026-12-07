#!/usr/bin/env bash
# Copy the skills from mattpocock/skills into skills/, unchanged except for renames.
# Usage: scripts/sync-upstream.sh [git ref]   (default: main)
set -euo pipefail

REPO=https://github.com/mattpocock/skills
REF=${1:-main}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
MANIFEST=$ROOT/skills/.upstream-skills

# Upstream name -> our name. Applied to folder names and to the text of every file.
RENAMES=(
  "setup-matt-pocock-skills:setup-skills"
  "Setup Matt Pocock's Skills:Setup skills"
  "ask-matt:ask"
  "Ask Matt:Ask"
)

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 --branch "$REF" "$REPO" "$tmp/up"
sha=$(git -C "$tmp/up" rev-parse HEAD)

# Remove the skills that the last sync added, so skills that upstream deleted go too.
if [[ -f $MANIFEST ]]; then
  while read -r name; do rm -rf "${ROOT:?}/skills/$name"; done < "$MANIFEST"
fi

: > "$MANIFEST.new"
for path in $(jq -r '.skills[]' "$tmp/up/.claude-plugin/plugin.json"); do
  src=$tmp/up/$path
  name=$(basename "$path")
  for r in "${RENAMES[@]}"; do
    if [[ $name == "${r%%:*}" ]]; then name=${r#*:}; fi
  done
  dest=$ROOT/skills/$name
  if [[ -e $dest ]]; then
    echo "error: skills/$name exists and is not from upstream; rename one of them" >&2
    exit 1
  fi
  cp -r "$src" "$dest"
  rm -rf "$dest/agents"   # Codex metadata; Claude Code does not read it
  for r in "${RENAMES[@]}"; do
    from=${r%%:*} to=${r#*:} find "$dest" -type f -exec perl -pi -e 's/\Q$ENV{from}\E/$ENV{to}/g' {} +
  done
  echo "$name" >> "$MANIFEST.new"
done
mv "$MANIFEST.new" "$MANIFEST"

cp "$tmp/up/LICENSE" "$ROOT/LICENSE-mattpocock-skills"
echo "$REPO $sha" > "$ROOT/skills/.upstream-commit"
echo "Synced $(wc -l < "$MANIFEST") skills from $REPO at $sha"
