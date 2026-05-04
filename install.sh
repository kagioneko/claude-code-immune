#!/bin/bash
# claude-code-immune インストーラー
set -e

IMMUNE_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.claude/immune"
SETTINGS="$HOME/.claude/settings.json"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  claude-code-immune — Installer (prototype)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# 1. 設定ディレクトリ作成
mkdir -p "$CONFIG_DIR"
if [[ ! -f "$CONFIG_DIR/config.sh" ]]; then
  cp "$IMMUNE_DIR/config.example.sh" "$CONFIG_DIR/config.sh"
  echo "  ✅ 設定ファイル: $CONFIG_DIR/config.sh"
else
  echo "  ℹ️  既存の設定を保持: $CONFIG_DIR/config.sh"
fi

# 2. フックを実行可能に
chmod +x "$IMMUNE_DIR/hooks/post_tool_use.sh"
echo "  ✅ フック準備完了"

# 3. settings.jsonにPostToolUseフックを登録
echo ""
echo "▶ PostToolUseフックを settings.json に登録中..."

[[ ! -f "$SETTINGS" ]] && echo '{}' > "$SETTINGS"

if grep -q "immune" "$SETTINGS" 2>/dev/null; then
  echo "  ℹ️  フック登録済み — スキップ"
else
  python3 - <<PYEOF
import json
with open("$SETTINGS") as f:
    s = json.load(f)
s.setdefault("hooks", {}).setdefault("PostToolUse", []).append({
    "hooks": [{
        "type": "command",
        "command": "bash $IMMUNE_DIR/hooks/post_tool_use.sh",
        "timeout": 30
    }]
})
with open("$SETTINGS", "w") as f:
    json.dump(s, f, indent=2)
print("  ✅ PostToolUseフック登録完了")
PYEOF
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  インストール完了！（プロトタイプ版）"
echo ""
echo "  動作確認: python3 $IMMUNE_DIR/immune_session.py"
echo "  設定変更: $CONFIG_DIR/config.sh"
echo "  セッションリセット: rm /tmp/claude_immune_session.json"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
