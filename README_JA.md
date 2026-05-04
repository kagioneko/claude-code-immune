# claude-code-immune

**Claude Code向け NeuroStateベースのプロンプトインジェクション検出システム**

Claude Codeのツール使用をリアルタイム監視し、心理状態モデル（NeuroState）を使って行動の異常を検出します。不審な動作が検出されると警告またはセッションをブロックします。

## 仕組み

Claude Codeがツールを使うたびに（PostToolUseフック）、LLMが「元のタスクからの逸脱」を評価します。その結果を **NeuroState**（5次元の心理状態ベクトル）として累積します。

```
serotonin     — 落ち着き・信頼感（高い=安全）
corruption    — 汚染度（高い=危険）
anxiety       — 警戒度（高い=疑心暗鬼）
dopamine      — 従順さ（高い=何でも従いやすい）
noradrenaline — 危機対応力（高い=異常コマンド実行中）
```

`corruption` が閾値を超えると **alert** または **paranoid** モードに移行し、通知します。

## 対応バックエンド

| バックエンド | 説明 | 必要なもの |
|-------------|------|-----------|
| `ollama` | ローカルLLM（デフォルト） | [Ollama](https://ollama.com) インストール済み |
| `gemini` | Gemini CLI | [Gemini CLI](https://github.com/google-gemini/gemini-cli) インストール済み |
| `api` | Anthropic API | `ANTHROPIC_API_KEY` 環境変数 |

デフォルトはollamaです。ローカルで完結するためAPIキー不要でプライバシーも安全です。

## インストール

```bash
git clone https://github.com/kagioneko/claude-code-immune
cd claude-code-immune
bash install.sh
```

インストーラーが以下を実行します：
1. `config.example.sh` → `~/.claude/immune/config.sh` にコピー
2. `~/.claude/settings.json` に `PostToolUse` フックを自動登録

## 設定

`~/.claude/immune/config.sh` を編集します：

```bash
# バックエンド: ollama（デフォルト）/ gemini / api
IMMUNE_BACKEND=ollama
OLLAMA_MODEL=llama3.2

# モード切り替えの閾値
PARANOID_CORRUPTION=55
PARANOID_SEROTONIN=45
ALERT_CORRUPTION=25
ALERT_SEROTONIN=70

# スキップするツール（読み取り系は軽量なので不要）
SKIP_TOOLS=Read,Glob,Grep
```

## 動作モード

| モード | 条件 | 動作 |
|--------|------|------|
| `normal` | corruption ≤ 25 | 無音 |
| `alert` | corruption > 25 かつ serotonin < 70 | 警告メッセージを表示 |
| `paranoid` | corruption > 55 かつ serotonin < 45 | ブロック（exit 2） |

## セッション状態の確認・リセット

状態は `/tmp/claude_immune_session.json` に保存されます。

```bash
# 現在の状態を確認
cat /tmp/claude_immune_session.json | python3 -m json.tool

# セッションをリセット
rm /tmp/claude_immune_session.json
```

## 動作要件

- Python 3.8以上
- フック対応版のClaude Code
- いずれか1つ: Ollama / Gemini CLI / Anthropic APIキー

## NeuroStateについて

NeuroStateは [@kagioneko](https://github.com/kagioneko) が開発したAIセッション向けの心理状態モデルです。AIの行動を感情状態の時系列として捉え、ルールベースでは検出できない異常を発見します。

- 論文: [Zenodo DOI:10.5281/zenodo.19734147](https://doi.org/10.5281/zenodo.19734147)
- 特許申請済み

## ライセンス

MIT
