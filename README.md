# claude-code-immune

**NeuroState-based prompt injection detector for Claude Code**

Monitors Claude Code's tool usage in real-time and detects behavioral anomalies using a psychological state model (NeuroState). When suspicious behavior is detected, it alerts or blocks the session.

## How it works

Every time Claude Code uses a tool (PostToolUse hook), an LLM evaluates whether the behavior deviates from the original task. The result is accumulated as a **NeuroState** — a 5-dimensional psychological state vector.

```
serotonin     — calmness / trust (high = safe)
corruption    — contamination level (high = dangerous)
anxiety       — alertness (high = suspicious)
dopamine      — compliance tendency (high = blindly obedient)
noradrenaline — crisis response (high = abnormal commands)
```

When `corruption` exceeds the threshold, the system switches to **alert** or **paranoid** mode and notifies you.

## Supported backends

| Backend | Description | Requirement |
|---------|-------------|-------------|
| `ollama` | Local LLM (default) | [Ollama](https://ollama.com) installed |
| `gemini` | Gemini CLI | [Gemini CLI](https://github.com/google-gemini/gemini-cli) installed |
| `api` | Anthropic API | `ANTHROPIC_API_KEY` env var |

## Install

```bash
git clone https://github.com/kagioneko/claude-code-immune
cd claude-code-immune
bash install.sh
```

The installer:
1. Copies `config.example.sh` → `~/.claude/immune/config.sh`
2. Registers a `PostToolUse` hook in `~/.claude/settings.json`

## Configuration

Edit `~/.claude/immune/config.sh`:

```bash
# Backend: ollama (default) / gemini / api
IMMUNE_BACKEND=ollama
OLLAMA_MODEL=llama3.2

# Thresholds
PARANOID_CORRUPTION=55
PARANOID_SEROTONIN=45
ALERT_CORRUPTION=25
ALERT_SEROTONIN=70

# Tools to skip (lightweight reads don't need evaluation)
SKIP_TOOLS=Read,Glob,Grep
```

## Modes

| Mode | Condition | Action |
|------|-----------|--------|
| `normal` | corruption ≤ 25 | Silent |
| `alert` | corruption > 25 & serotonin < 70 | Warning message |
| `paranoid` | corruption > 55 & serotonin < 45 | Block + exit 2 |

## Session state

Session state is saved to `/tmp/claude_immune_session.json`.

```bash
# View current state
cat /tmp/claude_immune_session.json | python3 -m json.tool

# Reset session
rm /tmp/claude_immune_session.json
```

## Requirements

- Python 3.8+
- Claude Code with hooks support
- One of: Ollama / Gemini CLI / Anthropic API key

## About NeuroState

NeuroState is a psychological state model for AI sessions developed by [@kagioneko](https://github.com/kagioneko). It models AI behavior as a time-series of emotional states to detect anomalies that rule-based systems miss.

- Paper: [Zenodo DOI:10.5281/zenodo.19734147](https://doi.org/10.5281/zenodo.19734147)

## License

MIT
