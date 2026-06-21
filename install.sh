#!/usr/bin/env bash
# parley — installer. ☠️  Run from a clone of the repo:  ./install.sh
#
# Drops the binary + punctuation lib into place, installs the Claude Code
# skill, and seeds ~/.config/parley from the examples (without clobbering
# anything you've already set).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BIN_DIR="${PARLEY_BIN_DIR:-/usr/local/bin}"
LIB_DIR="${PARLEY_LIB_DIR:-/usr/local/lib/parley}"
SKILL_DIR="${PARLEY_SKILL_DIR:-$HOME/.claude/skills}"
CONFIG_DIR="${PARLEY_CONFIG_DIR:-$HOME/.config/parley}"

# Use sudo for system dirs only when we don't already own them.
sudo_if_needed() {
    local target="$1"; shift
    if [[ -w "$(dirname "$target")" || ( -e "$target" && -w "$target" ) ]]; then
        "$@"
    else
        sudo "$@"
    fi
}

echo "⚓ Installing parley..."

# 1. punctuation lib -> LIB_DIR
sudo_if_needed "$LIB_DIR" mkdir -p "$LIB_DIR"
sudo_if_needed "$LIB_DIR" cp "$REPO/lib/punctuation.sh" "$LIB_DIR/punctuation.sh"
echo "  lib    -> $LIB_DIR/punctuation.sh"

# 2. binary -> BIN_DIR
sudo_if_needed "$BIN_DIR" cp "$REPO/bin/parley" "$BIN_DIR/parley"
sudo_if_needed "$BIN_DIR" chmod +x "$BIN_DIR/parley"
echo "  binary -> $BIN_DIR/parley"

# 3. Claude Code skill -> SKILL_DIR
mkdir -p "$SKILL_DIR"
cp "$REPO/skill/parley.md" "$SKILL_DIR/parley.md"
echo "  skill  -> $SKILL_DIR/parley.md"

# 4. seed config (never overwrite existing)
mkdir -p "$CONFIG_DIR"
if [[ ! -f "$CONFIG_DIR/config" ]]; then
    cp "$REPO/parley.config.example" "$CONFIG_DIR/config"
    echo "  config -> $CONFIG_DIR/config (seeded — edit it)"
else
    echo "  config -> $CONFIG_DIR/config (kept existing)"
fi
if [[ ! -f "$CONFIG_DIR/vocabulary.txt" ]]; then
    cp "$REPO/vocabulary.example.txt" "$CONFIG_DIR/vocabulary.txt"
    echo "  vocab  -> $CONFIG_DIR/vocabulary.txt (seeded — edit it)"
else
    echo "  vocab  -> $CONFIG_DIR/vocabulary.txt (kept existing)"
fi

echo
echo "☠️  Done. Run 'parley' to speak, or '/parley' in Claude Code."
