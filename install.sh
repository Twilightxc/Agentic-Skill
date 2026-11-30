#!/usr/bin/env bash
# Installs the Agentic-Skill `skills/` folder into the current directory.
# Usage: ./install.sh [--ref <branch|tag>] [--dest <folder>]
set -euo pipefail

REPO="https://github.com/Twilightxc/Agentic-Skill.git"
REF="main"
DEST="skills"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --ref|--dest)
      if [[ $# -lt 2 ]]; then echo "Missing value for $1" >&2; exit 1; fi
      if [[ "$1" == "--ref" ]]; then REF="$2"; else DEST="$2"; fi
      shift 2 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

if [[ -e "$DEST" ]]; then
  echo "Error: '$DEST' already exists in the current directory. Remove it or pass --dest <name>." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

git clone --quiet --depth 1 --branch "$REF" "$REPO" "$TMP_DIR"
cp -R "$TMP_DIR/skills" "$DEST"

echo "Installed skills/ -> $DEST"
echo "Point your agent runtime's system instruction at $DEST/global_router.md"
