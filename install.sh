#!/usr/bin/env bash
# CDLC global setup script
# Run once per machine: bash install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CDLC_HOME="$HOME/.cdlc"
CLAUDE_DIR="$HOME/.claude"
BIN_DIR="$HOME/bin"

echo "╔══════════════════════════════════════╗"
echo "║  CDLC グローバルセットアップ          ║"
echo "╚══════════════════════════════════════╝"
echo ""

# ── 1. ~/.cdlc にテンプレートをインストール ──────────────────────────────────

echo "→ ~/.cdlc/ にテンプレートをインストール中..."
mkdir -p "$CDLC_HOME/templates" "$CDLC_HOME/evaluate" "$CDLC_HOME/bin"

cp "$REPO_DIR/global/templates/"*.md "$CDLC_HOME/templates/"
cp "$REPO_DIR/global/evaluate/"*.md "$CDLC_HOME/evaluate/"

echo "   完了: $CDLC_HOME/templates/ と $CDLC_HOME/evaluate/"

# ── 2. ~/.claude/CLAUDE.md をセットアップ ────────────────────────────────────

echo ""
echo "→ ~/.claude/CLAUDE.md をセットアップ中..."
mkdir -p "$CLAUDE_DIR"

if [[ -f "$CLAUDE_DIR/CLAUDE.md" ]]; then
  echo "   既存ファイルを検出。上書きしますか？ (y/N): "
  read -r OVERWRITE
  if [[ "${OVERWRITE,,}" != "y" ]]; then
    echo "   スキップ。手動で $CLAUDE_DIR/CLAUDE.md を確認してください。"
  else
    cp "$REPO_DIR/global/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
    echo "   上書き完了: $CLAUDE_DIR/CLAUDE.md"
  fi
else
  cp "$REPO_DIR/global/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
  echo "   作成完了: $CLAUDE_DIR/CLAUDE.md"
fi

# ── 3. cdlc コマンドをインストール ───────────────────────────────────────────

echo ""
echo "→ cdlc コマンドをインストール中..."
cp "$REPO_DIR/bin/cdlc" "$CDLC_HOME/bin/cdlc"
chmod +x "$CDLC_HOME/bin/cdlc"

mkdir -p "$BIN_DIR"
ln -sf "$CDLC_HOME/bin/cdlc" "$BIN_DIR/cdlc"

echo "   完了: $BIN_DIR/cdlc -> $CDLC_HOME/bin/cdlc"

# ── 4. PATH確認 ───────────────────────────────────────────────────────────────

echo ""
if echo "$PATH" | grep -q "$BIN_DIR"; then
  echo "✓ $BIN_DIR は既にPATHに含まれています"
else
  echo "⚠ $BIN_DIR をPATHに追加してください:"
  echo ""
  echo '  # ~/.zshrc または ~/.bashrc に追記:'
  echo "  export PATH=\"\$HOME/bin:\$PATH\""
  echo ""
fi

# ── 完了 ─────────────────────────────────────────────────────────────────────

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "セットアップ完了。"
echo ""
echo "次のステップ："
echo "  1. ~/.claude/CLAUDE.md の「絶対NG」「判断基準」を自分の言葉で埋める"
echo "     → これがGenerateフェーズの核心"
echo ""
echo "  2. タスクファイルを作って cdlc を試す："
echo '     echo "ログイン画面のUIコンポーネントを作成して" > task.md'
echo "     cdlc task.md feature"
echo ""
echo "  3. Observeログが溜まったら ~/.claude/CLAUDE.md の"
echo "     「AIへの指示で効いた表現」に反映する"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
