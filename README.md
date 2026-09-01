# Agentic-Skill

A modular library of reusable, single-responsibility **Agent Skills** and prompt files for AI coding agents — decoupling monolithic system prompts into on-demand, progressively-loaded Markdown modules.

## What This Is

This repository is not a compiled software project — it is a collection of `.md` instruction files that AI agent runtimes (VS Code Copilot, Claude, custom agent harnesses) load as system context. It replaces a single "God Prompt" with a base router plus a set of narrowly-scoped skill files, so an agent only pays the context-window cost for the domain(s) actually relevant to the current task.

## Repository Structure

```
Agentic-Skill/
├── skills/
│   ├── README.md                     # Trigger/job reference table
│   ├── global_router.md              # Repository-local routing guidance
│   ├── architecture/SKILL.md         # System/component design and resiliency
│   ├── polyglot-coder/SKILL.md       # Writing, reviewing, and debugging code
│   ├── security/SKILL.md             # Trust boundaries, crypto, and OWASP
│   ├── cs-theory/SKILL.md            # Conceptual/theoretical CS questions
│   ├── docs-architecture/SKILL.md    # Documentation and AI project context
│   ├── requirements/SKILL.md         # Requirements-to-specification conversion
│   ├── project-organizer/SKILL.md    # File and Markdown organization
│   ├── backend/SKILL.md              # API design and persistence patterns
│   ├── frontend/SKILL.md             # UI, state, real-time UX, accessibility
│   ├── iot-embedded/SKILL.md         # RTOS, power, sensor firmware, and OTA
│   ├── iot-protocols/SKILL.md        # MQTT/CoAP/LoRaWAN/Zigbee/BLE trade-offs
│   └── iot-security/SKILL.md         # Device identity, secure boot, OTA integrity
├── GEMINI.md                          # Legacy monolithic prompt (superseded by skills/)
├── # 🤖 GEMINI GLOBAL CLI DIRECTIVES.txt  # Legacy condensed CLI router (superseded by skills/global_router.md)
├── install.sh                        # POSIX installer: copies skills/ into another project
├── install.ps1                       # PowerShell installer: copies skills/ into another project
├── CONTRIBUTING.md
├── LICENSE.md
└── README.md
```

## How It Works

- Each `skills/<skill-name>/SKILL.md` is a portable Agent Skill with YAML `name` and `description` metadata for discovery.
- Install the library through the `skills` CLI to make the skills available to supported agents, including GitHub Copilot and Claude Code.
- `skills/global_router.md` remains repository-local routing guidance for runtimes that support progressive loading; it is not itself a portable installed skill.

## Install

Install the skills for all projects and supported local agents:

```sh
npx skills add Twilightxc/Agentic-Skill -g
```

Install only selected skills or target GitHub Copilot explicitly:

```sh
npx skills add Twilightxc/Agentic-Skill --skill architecture --skill polyglot-coder -g
npx skills add Twilightxc/Agentic-Skill --all -g --agent github-copilot
```

The CLI discovers the `SKILL.md` files, installs them into each supported agent's skill directory, and uses each skill's `name` and `description` for visibility and matching.

### Update or Remove

After this repository publishes a skill change, update installed global skills with:

```sh
npx skills update -g
```

To remove a skill that is no longer needed:

```sh
npx skills remove -g architecture
```

`npx skills update -g` updates an installed skill in place; removal is only required when retiring a skill or intentionally replacing it with a differently named skill. The `skills` CLI has no mechanism to push automatic notifications into an agent session. Surface update notices through release notes, repository notifications, or a project-specific startup check that prompts the user to run the update command.

### Legacy Installation Methods
```powershell
# Windows PowerShell
irm https://raw.githubusercontent.com/Twilightxc/Agentic-Skill/main/install.ps1 | iex
```
```sh
# macOS/Linux
curl -fsSL https://raw.githubusercontent.com/Twilightxc/Agentic-Skill/main/install.sh | bash
```
Trade-off: piping a remote script into your shell executes it with your privileges. Review [install.ps1](install.ps1) / [install.sh](install.sh) first, or download and inspect before running — don't pipe scripts from sources you haven't vetted.

**Option 3 — manual clone**
```sh
git clone https://github.com/Twilightxc/Agentic-Skill.git
cp -r Agentic-Skill/skills ./skills   # PowerShell: Copy-Item -Recurse Agentic-Skill/skills ./skills
rm -rf Agentic-Skill                  # PowerShell: Remove-Item -Recurse -Force Agentic-Skill
```

### After Installing

1. Verify installed skills: `npx skills list -g`.
2. Describe a matching task in a supported agent; it uses the installed skill's `name` and `description` for discovery.
3. Add new skills by following [CONTRIBUTING.md](CONTRIBUTING.md).

## How to Use It

Once the router is wired up, you don't invoke skill files directly — describe the task in chat and the runtime loads whichever `skill_*.md` file(s) match its trigger. Multiple skills can load for one request.

| You ask... | Skill(s) loaded |
|---|---|
| "Design a checkout service with retry/fallback for payment calls" | `architecture` |
| "Review this Python function for bugs" | `polyglot-coder` |
| "How should I store user passwords?" | `security` |
| "Explain how TCP's three-way handshake works" | `cs-theory` |
| "Generate the Core doc batch: README, CONTRIBUTING, LICENSE" | `docs-architecture` |
| "Turn these notes into requirements.md" | `requirements` |
| "Organize this repository's docs and folders" | `project-organizer` |
| "Design and implement an authenticated payments API" | `architecture` + `polyglot-coder` + `security` |
| "Design the ingestion API for 50,000 devices sending telemetry every minute" | `backend` + `iot-protocols` |
| "Write the firmware task that reads a temperature sensor and sleeps between samples" | `iot-embedded` |
| "How do I sign and verify OTA firmware updates?" | `iot-security` |
| "Build the live device-status dashboard" | `frontend` |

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

