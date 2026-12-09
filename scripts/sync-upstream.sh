#!/usr/bin/env bash
# Copy the skills from mattpocock/skills into upstream/, unchanged except for renames.
# Then list the skill folders of skills/ and upstream/ in .claude-plugin/plugin.json.
# Usage: scripts/sync-upstream.sh [git ref]   (default: main)
set -euo pipefail

REPO=https://github.com/mattpocock/skills
REF=${1:-main}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
UP=$ROOT/upstream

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

# Empty upstream/, so that skills that upstream deleted go too.
rm -rf "$UP"

count=0
for path in $(jq -r '.skills[]' "$tmp/up/.claude-plugin/plugin.json"); do
  src=$tmp/up/$path
  category=$(basename "$(dirname "$path")")
  name=$(basename "$path")
  for r in "${RENAMES[@]}"; do
    if [[ $name == "${r%%:*}" ]]; then name=${r#*:}; fi
  done
  if compgen -G "$ROOT/skills/*/$name" > /dev/null; then
    echo "error: skills/*/$name has the same name as an upstream skill; rename yours" >&2
    exit 1
  fi
  dest=$UP/$category/$name
  mkdir -p "$UP/$category"
  cp -r "$src" "$dest"
  rm -rf "$dest/agents"   # Codex metadata; Claude Code does not read it
  for r in "${RENAMES[@]}"; do
    from=${r%%:*} to=${r#*:} find "$dest" -type f -exec perl -pi -e 's/\Q$ENV{from}\E/$ENV{to}/g' {} +
  done
  count=$((count + 1))
done

cp "$tmp/up/LICENSE" "$ROOT/LICENSE-mattpocock-skills"
echo "$REPO $sha" > "$UP/.upstream-commit"

# plugin.json lists each category folder. Claude Code loads every <skill>/SKILL.md in it.
manifest=$ROOT/.claude-plugin/plugin.json
dirs=$(cd "$ROOT" && for d in skills/*/ upstream/*/; do echo "./$d"; done | jq -R . | jq -s .)
jq --argjson dirs "$dirs" '.skills = $dirs' "$manifest" > "$manifest.new"
mv "$manifest.new" "$manifest"

echo "Synced $count skills from $REPO at $sha"
