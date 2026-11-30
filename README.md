# Agentic-Skill

A modular library of single-responsibility **Agent Skills** for AI coding agents, driven by **loop engineering** as the main working rule: every task that changes a file runs through a fixed Gate → Plan → Build/Check/Fix → Review → Log loop, and the loop calls the domain skills it needs — each supplying its own gate questions, standards, checks, and done criteria.

## What This Is

This repository is not a compiled software project — it is a collection of `.md` instruction files that AI agent runtimes (VS Code Copilot, Claude, custom agent harnesses) load as context. It replaces a single "God Prompt" with:

- a **router** that sends file-changing work to the loop and answers everything else directly,
- the **main rule** (`loop-engineering`) that runs every file-changing task, calls the domain skills it needs, and keeps persistent state, and
- **domain skills** that own one subject each.

An agent pays the context cost only for the skills the current task calls.

## Repository Structure

```
Agentic-Skill/
├── skills/
│   ├── README.md                     # Loading model, loop sections, trigger/job index
│   ├── global_router.md              # Repository-local routing: request modes + skill index
│   ├── loop-engineering/SKILL.md     # Main rule: the delivery loop, skill dispatch, evidence, checkpoints, .context/ templates
│   ├── architecture/SKILL.md         # System/component design and resiliency
│   ├── polyglot-coder/SKILL.md       # Writing, refactoring, and debugging code
│   ├── test-automation/SKILL.md      # Test strategy, suites, test data, flaky tests
│   ├── code-reviewer/SKILL.md        # Code review: checklist, proven findings, severity
│   ├── security/SKILL.md             # Trust boundaries, crypto, tokens, and OWASP
│   ├── cs-theory/SKILL.md            # Conceptual/theoretical CS questions
│   ├── docs-architecture/SKILL.md    # Documentation, agent entry file, ARCHITECTURE.md
│   ├── requirements/SKILL.md         # Requirements → traceable requirements.md
│   ├── project-organizer/SKILL.md    # Moving/copying files and Markdown organization
│   ├── backend/SKILL.md              # APIs, contracts from real responses, persistence
│   ├── figma-design/SKILL.md         # Figma UX/UI design, tokens, design-to-code
│   ├── frontend/SKILL.md             # UI, state, real-time UX, accessibility
│   ├── iot-embedded/SKILL.md         # RTOS, power, sensor firmware, and OTA
│   ├── iot-protocols/SKILL.md        # MQTT/CoAP/LoRaWAN/Zigbee/BLE trade-offs
│   ├── iot-security/SKILL.md         # Device identity, secure boot, OTA integrity
│   ├── devops/SKILL.md               # CI/CD, containers, IaC, deployment automation
│   ├── release-management/SKILL.md   # Git workflow, versioning, releases, feature flags
│   ├── performance/SKILL.md          # Profiling, benchmarks, load tests, optimization
│   └── sre/SKILL.md                  # SLOs, alerts, incidents, postmortems, capacity
├── evals/
│   └── routing.md                    # Request → expected mode and skills; run after trigger changes
├── install.sh                        # POSIX installer: copies skills/ into another project
├── install.ps1                       # PowerShell installer: copies skills/ into another project
├── CONTRIBUTING.md
├── LICENSE.md
└── README.md
```

## How It Works

### 1. The router picks a mode

| Mode | Example | What happens |
|---|---|---|
| Work | "Fix this bug", "Build the login page and live dashboard" | **`loop-engineering`** runs and calls the domain skills |
| Answer | "Why does TCP use a three-way handshake?", "Review this function" | Matching domain skills answer directly; no file changes |
| Mixed | "Explain MQTT QoS, then implement it" | Answer first, then Work |

### 2. The loop is the main rule

**Any** work that creates or edits a file — one file or many, code, configuration, or docs — runs through the loop, with **no exception for small tasks**. So does starting, resuming, verifying, or reviewing `.context/` work. The loop loads before the first file is written; a one-file fix runs every phase, with each phase as short as one line.

The loop **calls the domain skills** through its `<dispatch>` table: at the start for everything the request needs, then again whenever a task enters a new domain. `security` is called automatically whenever a task touches a trust boundary. Each task records the skills it used on a `Skills:` line.

Skills are instructions, not code: the **agent** calls tools. At Read, the loop lists the tools the agent already has — MCP servers, plugins, CLIs — and uses them for stronger evidence at Check (e.g. a browser tool to observe the UI, a database tool to confirm a migration). It never installs, enables, or grants permissions to a tool itself; a missing tool is a human checkpoint.

```
Read → Load state → Gate → Plan → [ Build → Check → Fix ] per task → Review → Log
                     ▲                                              │
                     └──────── resume next session from SESSION ◄───┘
```

- **Gate** — ask every open question first (collected from the loaded skills' `<gate>`), record the answers, never guess.
- **Plan** — tasks with a `Verify` line each, traceable to `REQ` IDs.
- **Build → Check → Fix** — one task at a time; a task is `[x]` only after its checks pass, with recorded evidence; an error budget stops endless fixing.
- **Review** — every requirement and every `<done>` criterion as pass / fail.
- **Log** — a session entry at every stop, so the next session resumes exactly where this one ended.

**Unattended mode** — say *"run this overnight"* to let the loop work without you. An extended Gate asks every question and what the run may do (commit to which branch, which environments) before you leave. Overnight, milestones do not stop the run; a task that needs you, or that spends its error budget, is marked `[!]` and the loop moves on to independent tasks. A security risk still halts everything, and push, production, and anything not granted stay forbidden. In the morning you get a run report: done with evidence, blocked with what each needs, and not started. The agent's runtime must also allow it: a permission mode that does not stop on every command, and a machine that stays awake (or a cloud session).

### 3. State lives in the project's `.context/`

| File | Holds |
|---|---|
| `.context/CLARIFICATIONS.md` | The user's answers and decisions |
| `.context/DECISIONS.md` | The agent's decisions and alternatives |
| `.context/TASKS.md` | Tasks with `Skills` and `Verify` lines and `[ ]` / `[/]` / `[x]` / `[!]` (blocked) status |
| `.context/SESSION.md` | One entry per stop: done, evidence, files changed, tools, next |

`docs-architecture` adds the agent entry file (`CLAUDE.md` / `AGENTS.md` / `SYSTEM.md`) and `.context/ARCHITECTURE.md`. Formats: the `<state_templates>` section of [skills/loop-engineering/SKILL.md](skills/loop-engineering/SKILL.md).

### 4. Every domain skill is called by the loop

Each `SKILL.md` has YAML `name` and `description` for discovery, a `**Trigger:**` line, and these sections:

| Section | Supplies |
|---|---|
| `<gate>` | Facts that must be known before planning |
| `<instructions>` | The domain's working method |
| `<rules>` | Standards every task follows |
| `<verify>` | Concrete checks, strongest first |
| `<done>` | Criteria the finished work must meet |
| `<output_format>` | Report shape in Answer mode |

## Install

Install the skills for all projects and supported local agents:

```sh
npx skills add Twilightxc/Agentic-Skill -g
```

Install only selected skills or target GitHub Copilot explicitly:

```sh
npx skills add Twilightxc/Agentic-Skill --skill loop-engineering --skill polyglot-coder -g
npx skills add Twilightxc/Agentic-Skill --all -g --agent github-copilot
```

The CLI discovers the `SKILL.md` files, installs them into each supported agent's skill directory, and uses each skill's `name` and `description` for visibility and matching. Always install `loop-engineering` — it is the main rule — together with the domain skills you use; the loop can only call skills that are installed.

### Update or Remove

```sh
npx skills update -g
npx skills remove -g architecture
```

`npx skills update -g` updates installed skills in place; removal is only needed when retiring a skill. The `skills` CLI cannot push notifications into an agent session — announce updates through release notes or repository notifications.

### Other Installation Methods

```powershell
# Windows PowerShell
irm https://raw.githubusercontent.com/Twilightxc/Agentic-Skill/main/install.ps1 | iex
```
```sh
# macOS/Linux
curl -fsSL https://raw.githubusercontent.com/Twilightxc/Agentic-Skill/main/install.sh | bash
```
Trade-off: piping a remote script into your shell executes it with your privileges. Review [install.ps1](install.ps1) / [install.sh](install.sh) first.

**Manual clone**
```sh
git clone https://github.com/Twilightxc/Agentic-Skill.git
cp -r Agentic-Skill/skills ./skills   # PowerShell: Copy-Item -Recurse Agentic-Skill/skills ./skills
rm -rf Agentic-Skill                  # PowerShell: Remove-Item -Recurse -Force Agentic-Skill
```

### After Installing

1. Verify installed skills: `npx skills list -g`.
2. Describe a task in a supported agent; it matches skills by `name` and `description`.
3. For any work, the loop starts on its own; to force it, say *"Use loop-engineering to build …"*. To continue later: *"Resume the loop from .context/."*

## How to Use It

| You ask... | Mode | Skill(s) used |
|---|---|---|
| "Explain how TCP's three-way handshake works" | Answer | `cs-theory` |
| "Review this Python function for bugs" | Answer | `code-reviewer`, `polyglot-coder` |
| "Review this PR for security issues" | Answer | `code-reviewer`, `security` |
| "Add tests for the discount rules and fix the flaky checkout test" | Work | `loop-engineering` → `test-automation`, `polyglot-coder` |
| "Refactor `processOrder` without changing behavior" | Work | `loop-engineering` → `polyglot-coder`, `code-reviewer` |
| "CI is red on main; fix it" | Work | `loop-engineering` → `devops`, then the skill that owns the cause |
| "The orders page is slow; get p95 under 300 ms" | Work | `loop-engineering` → `performance`, `backend`, `polyglot-coder` |
| "Define SLOs and alerts for the checkout API" | Work | `loop-engineering` → `sre`, `devops` |
| "Prepare the next release and rename a DB column safely" | Work (tag and publish are checkpoints) | `loop-engineering` → `release-management`, `backend` |
| "How should I store user passwords?" | Answer | `security` |
| "Fix the bug you just found" | Work | `loop-engineering` → `polyglot-coder` |
| "Turn these notes into requirements.md" | Work | `loop-engineering` → `requirements` |
| "Generate the Core doc batch: README, CONTRIBUTING, LICENSE" | Work | `loop-engineering` → `docs-architecture` |
| "Organize this repository's docs and folders" | Work (move map is a checkpoint) | `loop-engineering` → `project-organizer` |
| "Design and implement an authenticated payments API" | Work | `loop-engineering` → `architecture`, `backend`, `polyglot-coder`, `security` |
| "Design the settings page in Figma, then build it" | Work | `loop-engineering` → `figma-design`, `frontend`, `polyglot-coder` |
| "Build the live device-status dashboard from requirements.md" | Work | `loop-engineering` → `frontend`, `backend`, `security` |
| "Write the firmware that reads a sensor, publishes over MQTT, and sleeps" | Work | `loop-engineering` → `iot-embedded`, `iot-protocols`, `polyglot-coder` |
| "Set up a CI/CD pipeline with staging and production" | Work | `loop-engineering` → `devops`, `security` |
| "Finish the remaining tasks overnight" | Work (unattended) | `loop-engineering` → the skills on each task's `Skills:` line |
| "Resume yesterday's work" | Work (resume) | `loop-engineering` → the skills on each task's `Skills:` line |

See [skills/README.md](skills/README.md) for the full trigger/job index, and [CONTRIBUTING.md](CONTRIBUTING.md) to add a skill. To check that an agent picks these skills correctly, run the routing eval in [evals/routing.md](evals/routing.md).

## Design Principles

- **Loop first** — the loop is the main rule for all file-changing work and calls the domain skills; domain skills never run work on their own.
- **Single responsibility** — each skill owns exactly one domain; `loop-engineering` owns only the process and skill dispatch.
- **One fact, one home** — no rule is duplicated across files; other files point to the owner.
- **Explicit triggers** — every skill states exactly when it loads.
- **Evidence over assertion** — work is done when a recorded check passes, not when code is written.
- **Ask, don't guess** — unknowns become gate questions; answers are recorded, not remembered.
- **Resumable by design** — state lives in `.context/`, not in the conversation.
- **Conciseness** — extend the pattern (add a skill) before bloating an existing one.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the skill template, naming conventions, and the pre-merge checklist.

## License

This repository is proprietary and not licensed for external use. See [LICENSE.md](LICENSE.md).

## Maintainers

Twilightxc
