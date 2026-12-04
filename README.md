# Antigravity (agy) Skills Plugin Collection

Portable backup of **101 Antigravity skills** organized into **5 usage-based plugins** (each with its own `plugin.json`, `skills/`, and `mcp_config.json` where applicable), ready to clone from GitHub and install on any laptop.

## Plugins Included

| Plugin Folder | Skills | MCP Servers | Usage |
|---|---:|---|---|
| [`ai-ml/`](./ai-ml) | 9 | `langchain-docs`, `langchain-reference` | LLM agents (LangChain, LangGraph, Deep Agents), LangSmith tracing/monitoring/experiments, Harbor eval engineering, AI specs & eval reviews, plus `ml-training-and-eval` (classical ML / PyTorch / time-series leakage & eval hygiene) |
| [`frontend-design/`](./frontend-design) | 5 | — | `frontend-ui-craft` (typography, tokens, layout & accessibility craft), `frontend-react-performance` (waterfalls, bundle size, RSC & re-renders), plus GSD UI contracts (`gsd-ui-phase`, `gsd-ui-review`, `gsd-sketch`) |
| [`coding-engineering/`](./coding-engineering) | 5 | — | Gravitas reliability workflows (`gravitas`, `gravitas-highstakes`, `gravitas-python`, `gravitas-typescript`) + `clean-api-and-architecture` (layered boundaries, validation, N+1 & idempotency) |
| [`superpowers/`](./superpowers) | 15 | — | Superpowers workflows: brainstorming, planning, TDD, systematic debugging, parallel subagents, git worktrees, code review, verification, skill authoring |
| [`gsd-project-workflow/`](./gsd-project-workflow) | 67 | `gsd` | Spec-driven project lifecycle: roadmapping, milestones, phases, codebase mapping, security/verification gates, workspaces & workstreams |

> Built-in `agy` skills (such as `plugin`, `agy-customizations`, `run-workflow`, `native_swarm`, etc.) are not duplicated here because every `agy` installation already bundles them.

---

## Install on Another Laptop

1. **Clone from your GitHub repo:**
   ```bash
   git clone https://github.com/gomugomucode/agy-skills.git
   cd agy-skills
   ```

2. **Install all plugins into Antigravity (`agy`):**
   - **Windows (PowerShell):**
     ```powershell
     .\install-all.ps1
     ```
   - **macOS / Linux:**
     ```bash
     chmod +x install-all.sh
     ./install-all.sh
     ```

   Or install only the usage category you need:
   ```bash
   agy plugin install ./ai-ml
   agy plugin install ./frontend-design
   agy plugin install ./coding-engineering
   agy plugin install ./superpowers
   agy plugin install ./gsd-project-workflow
   ```

3. **Start a new `agy` session** so the newly installed skills and MCP servers are loaded.
