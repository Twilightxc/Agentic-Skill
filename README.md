# Agentic-Skill

A modular library of reusable, single-responsibility **Agent Skills** and prompt files for AI coding agents — decoupling monolithic system prompts into on-demand, progressively-loaded Markdown modules.

## What This Is

This repository is not a compiled software project — it is a collection of `.md` instruction files that AI agent runtimes (VS Code Copilot, Claude, custom agent harnesses) load as system context. It replaces a single "God Prompt" with a base router plus a set of narrowly-scoped skill files, so an agent only pays the context-window cost for the domain(s) actually relevant to the current task.

## Repository Structure

```
Agentic-Skill/
├── skills/
│   ├── README.md                # Trigger/job reference table for every skill file
│   ├── global_router.md         # Core identity, tone, interaction protocol, skill index (always loaded)
│   ├── skill_architect.md       # System/component design & resiliency (load on demand)
│   ├── skill_polyglot_coder.md  # Writing/reviewing/debugging code (load on demand)
│   ├── skill_security.md        # Trust boundaries, crypto, OWASP (load on demand)
│   ├── skill_cs_theory.md       # Conceptual/theoretical CS questions (load on demand)
│   ├── skill_docs_architect.md  # Generating/reviewing project doc files (load on demand)
│   ├── skill_backend.md         # API design & data-layer patterns (load on demand)
│   ├── skill_frontend.md        # Component/state architecture & real-time UI (load on demand)
│   ├── skill_iot_embedded.md    # RTOS/power/sensor firmware & OTA patterns (load on demand)
│   ├── skill_iot_protocols.md   # MQTT/CoAP/LoRaWAN/Zigbee/BLE trade-offs (load on demand)
│   └── skill_iot_security.md    # Device identity, secure boot, OTA integrity (load on demand)
├── GEMINI.md                          # Legacy monolithic prompt (superseded by skills/)
├── # 🤖 GEMINI GLOBAL CLI DIRECTIVES.txt  # Legacy condensed CLI router (superseded by skills/global_router.md)
├── install.sh                        # POSIX installer: copies skills/ into another project
├── install.ps1                       # PowerShell installer: copies skills/ into another project
├── CONTRIBUTING.md
├── LICENSE.md
└── README.md
```

## How It Works

- `skills/global_router.md` is always loaded as the base system instruction — it carries identity, tone, and the global interaction protocol.
- Each `skills/skill_*.md` is loaded on demand: its first line is a `**Trigger:**` statement declaring exactly when it applies, and `global_router.md`'s Skill Index table maps domains to files.
- Loading is progressive — only the router loads by default; skill bodies load only when their trigger condition is met, keeping the resident context small.

## Install

Install just the `skills/` folder into your own project (replace `<GITHUB_OWNER>` once this repo is pushed to GitHub):

**Option 1 — `degit` (recommended: no script execution, no git history)**
```sh
npx degit <GITHUB_OWNER>/Agentic-Skill/skills skills
```
Requires Node.js. Pulls only the `skills/` folder and doesn't run any repo-provided code.

**Option 2 — install script**
```powershell
# Windows PowerShell
irm https://raw.githubusercontent.com/<GITHUB_OWNER>/Agentic-Skill/main/install.ps1 | iex
```
```sh
# macOS/Linux
curl -fsSL https://raw.githubusercontent.com/<GITHUB_OWNER>/Agentic-Skill/main/install.sh | bash
```
Trade-off: piping a remote script into your shell executes it with your privileges. Review [install.ps1](install.ps1) / [install.sh](install.sh) first, or download and inspect before running — don't pipe scripts from sources you haven't vetted.

**Option 3 — manual clone**
```sh
git clone https://github.com/<GITHUB_OWNER>/Agentic-Skill.git
cp -r Agentic-Skill/skills ./skills   # PowerShell: Copy-Item -Recurse Agentic-Skill/skills ./skills
rm -rf Agentic-Skill                  # PowerShell: Remove-Item -Recurse -Force Agentic-Skill
```

### After Installing

1. Point your agent runtime's system instruction at `skills/global_router.md` (the path you installed to).
2. Confirm your runtime supports on-demand file loading (retrieval-style system prompting) so `skill_*.md` files load only when their `Trigger` condition is met.
3. Add new skills by following [CONTRIBUTING.md](CONTRIBUTING.md).

## How to Use It

Once the router is wired up, you don't invoke skill files directly — describe the task in chat and the runtime loads whichever `skill_*.md` file(s) match its trigger. Multiple skills can load for one request.

| You ask... | Skill(s) loaded |
|---|---|
| "Design a checkout service with retry/fallback for payment calls" | `skill_architect.md` |
| "Review this Python function for bugs" | `skill_polyglot_coder.md` |
| "How should I store user passwords?" | `skill_security.md` |
| "Explain how TCP's three-way handshake works" | `skill_cs_theory.md` |
| "Generate the Core doc batch: README, CONTRIBUTING, LICENSE" | `skill_docs_architect.md` |
| "Design and implement an authenticated payments API" | `skill_architect.md` + `skill_polyglot_coder.md` + `skill_security.md` |
| "Design the ingestion API for 50,000 devices sending telemetry every minute" | `skill_backend.md` + `skill_iot_protocols.md` |
| "Write the firmware task that reads a temperature sensor and sleeps between samples" | `skill_iot_embedded.md` |
| "How do I sign and verify OTA firmware updates?" | `skill_iot_security.md` |
| "Build the live device-status dashboard" | `skill_frontend.md` |

See [skills/README.md](skills/README.md) for the full trigger/job reference for every skill, and [CONTRIBUTING.md](CONTRIBUTING.md) when a task doesn't match any existing skill and you need to add one.

## Design Principles

- **Single responsibility** — each skill file owns exactly one domain.
- **Zero overlap** — no rule is duplicated across files.
- **Explicit triggers** — every skill file states, in its first line, exactly when to load it.
- **Conciseness** — skill bodies stay short; extend the pattern (add a file) before you bloat an existing one.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the skill-file template, naming conventions, and the pre-merge quality checklist.

## License

This repository is proprietary and not licensed for external use. See [LICENSE.md](LICENSE.md).

## Maintainers

<INSERT_MAINTAINER_NAME_OR_TEAM>

