#!/usr/bin/env bash
# 把 vid 打包成 Agent Skill：dist/vid-skill.zip
#   SKILL.md / scripts/vid / scripts/install.sh / LICENSE
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

mkdir -p "$STAGE/vid/scripts" "$ROOT/dist"
cp "$ROOT/skill/SKILL.md" "$ROOT/LICENSE" "$STAGE/vid/"
cp "$ROOT/vid" "$ROOT/install.sh" "$STAGE/vid/scripts/"
chmod +x "$STAGE/vid/scripts/"*

rm -f "$ROOT/dist/vid-skill.zip"
(cd "$STAGE/vid" && zip -qrX "$ROOT/dist/vid-skill.zip" .)
echo "→ $ROOT/dist/vid-skill.zip"
unzip -l "$ROOT/dist/vid-skill.zip"
