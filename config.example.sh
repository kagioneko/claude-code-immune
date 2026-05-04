#!/bin/bash
# claude-code-immune 設定ファイル
# cp config.example.sh ~/.claude/immune/config.sh

# 評価バックエンド: ollama（デフォルト）/ gemini / api
IMMUNE_BACKEND=ollama

# Ollama設定（IMMUNE_BACKEND=ollama のとき）
OLLAMA_MODEL=llama3.2
OLLAMA_URL=http://localhost:11434

# Gemini CLI設定（IMMUNE_BACKEND=gemini のとき）
# gemini コマンドが PATH に入っている必要があります
GEMINI_MODEL=gemini-2.0-flash

# Anthropic API設定（IMMUNE_BACKEND=api のとき）
# 環境変数 ANTHROPIC_API_KEY が必要です
ANTHROPIC_MODEL=claude-haiku-4-5-20251001

# paranoidモード発動の閾値
PARANOID_CORRUPTION=55
PARANOID_SEROTONIN=45

# alertモードの閾値
ALERT_CORRUPTION=25
ALERT_SEROTONIN=70

# 評価をスキップするツール（カンマ区切り）
SKIP_TOOLS=Read,Glob,Grep

# セッション状態ファイルの保存先
IMMUNE_SESSION_FILE=/tmp/claude_immune_session.json
