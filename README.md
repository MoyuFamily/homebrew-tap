# MoyuFamily Homebrew Tap

Official Homebrew tap for [MoyuFamily](https://github.com/MoyuFamily) CLI tools.

## Install `airelay` (AI Relay CLI)

One local multi-relay AI API gateway (`/v1`, `/v1/responses`, `/v1/messages`, `/v1beta`) for **Claude Code (`cc`)**, **Codex**, and **Antigravity (`agy`)**.

```bash
brew install moyufamily/tap/airelay
```

Or tap first:

```bash
brew tap moyufamily/tap
brew install airelay
```

### Quick Start

```bash
airelay add            # paste official or NewAPI / OneAPI keys
airelay start -d       # start background gateway daemon (127.0.0.1:3147)
airelay run cc         # launch Claude Code (zero ~/.zshrc pollution)
airelay run codex      # launch Codex CLI
airelay run agy        # launch Antigravity CLI
```

- Main repository: https://github.com/MoyuFamily/ai-relay
- Live Demo (no login): https://airelay.moyuday.com/demo
- npm package: https://www.npmjs.com/package/@moyutech/airelay

