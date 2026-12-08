#!/usr/bin/env bash
# Install slk and its skill from a cloned checkout (the non-plugin route).
# Links the skill folder into ~/.claude/skills, so edits in this clone are live with no copy to drift,
# and links slk.js into ~/.local/bin, the `slk` the skill calls.
set -euo pipefail

CLONE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/skills/slack-messages"

# Older installs left a generated copy here; the link replaces it.
[ -d "$DEST" ] && [ ! -L "$DEST" ] && rm -rf "$DEST"
mkdir -p "$HOME/.claude/skills" "$HOME/.local/bin"
ln -sfn "$CLONE_DIR/skills/slack-messages" "$DEST"
chmod +x "$CLONE_DIR/slk.js"
ln -sfn "$CLONE_DIR/slk.js" "$HOME/.local/bin/slk"

echo "skill -> $DEST"
echo "slk   -> $HOME/.local/bin/slk"
echo
echo "next: slk setup"
