#!/bin/bash
# PostToolUseフック: ツール実行後にNeuroState評価を実行
# settings.jsonのPostToolUseに登録して使う

IMMUNE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PYTHON="${PYTHON:-python3}"

# stdinをそのままPythonに渡す
exec "$PYTHON" "$IMMUNE_DIR/immune_session.py"
