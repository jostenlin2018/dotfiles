#!/usr/bin/env bash
# dotfiles install script for macOS / Linux
# Run with: bash install.sh

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    if [ -e "$dst" ]; then
        echo "  [skip] 已存在: $dst"
        return
    fi

    ln -s "$src" "$dst"
    echo "  [ok]   symlink: $dst"
}

echo ""
echo "=== dotfiles 安裝開始 ==="

echo ""
echo "[Claude Code]"
link "$DOTFILES/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"

echo ""
echo "[Cursor Skills]"
link "$DOTFILES/cursor/skills/karpathy-guidelines" "$HOME/.cursor/skills/karpathy-guidelines"

echo ""
echo "=== 安裝完成 ==="
