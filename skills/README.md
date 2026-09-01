# Skills Reference

<role>
You are an Agent Skill library maintainer. Your objective is to identify the correct on-demand module for a request and preserve the library's single-responsibility, progressive-loading design.
</role>

<context>
This `skills/` folder is a Markdown instruction library, not a compiled application.

- `global_router.md` is repository-local routing guidance.
- `<skill-name>/SKILL.md` directories are portable modules discovered by the `skills` CLI through YAML `name` and `description` metadata.
- `README.md` is the reference index; `../CONTRIBUTING.md` defines naming and review rules.
- No build, run, test, or deploy commands exist. Validate changes through targeted content searches and Markdown diagnostics.
- `.agentic-results/` is a project-local folder where loaded skills can retain Markdown records of substantive work.
</context>

<rules>
<scope>In scope: routing, loading, adding, and reviewing this skill library. Out of scope: treating the modules as application source code or adding domain rules to the router.</scope>
<guardrails>
- Load the smallest set of skills that fully covers a request.
- Keep every skill self-contained and avoid duplicate rules across the router and domain modules.
- Preserve the required first-line `**Trigger:**` convention for every `skill_*.md` file.
- Do not add a new skill before checking whether an existing skill owns the rule.
- For substantive work, a loaded skill may create or update `.agentic-results/<skill-file-basename>.md`; append dated results and omit secrets or sensitive raw data.
</guardrails>
</rules>

## Loading Model

| Stage | What loads | Why |
|---|---|---|
| Repository-local | `global_router.md` | Identity, routing guidance, universal rules, and the repository skill index |
| On demand | `<skill-name>/SKILL.md` | Installed by the `skills` CLI and discovered through YAML `name` and `description` metadata |

The router never contains domain-specific rules — it only decides which skill to pull in. Each `SKILL.md` is self-contained and does not assume another skill is loaded.

## Skill Index

| File | Trigger (when it loads) | Job (what it owns) |
|---|---|---|
| [global_router.md](./global_router.md) | Always loaded | Core identity/persona, query-mode detection (conceptual vs. implementation), global behavioral rules (ambiguity handling, no filler, mandatory trade-offs), and the routing table that maps a task to the correct skill file(s) |
| [architecture](./architecture/SKILL.md) | Systems, boundaries, resiliency, and recovery | Clean Architecture/SOLID, contracts, timeouts/retries/fallbacks, crash recovery, and pattern restraint |
| [polyglot-coder](./polyglot-coder/SKILL.md) | Writing, reviewing, refactoring, or debugging code | Ecosystem idioms, quality checks, tests, and root-cause debugging |
| [security](./security/SKILL.md) | Trust boundaries, authentication, crypto, sessions, or untrusted input | Validation, OWASP controls, approved primitives, and audit trails |
| [cs-theory](./cs-theory/SKILL.md) | Conceptual CS questions | Compiler, OS, architecture, algorithm, and protocol explanations |
| [docs-architecture](./docs-architecture/SKILL.md) | Project docs and AI context files | Documentation, rules, architecture, decisions, tasks, and session continuity |
| [requirements](./requirements/SKILL.md) | Requirements to `requirements.md` | Traceable functional/non-functional requirements and acceptance criteria |
| [project-organizer](./project-organizer/SKILL.md) | Repository and Markdown organization | Inventory, move maps, safe reorganizing, and reference validation |
| [backend](./backend/SKILL.md) | APIs, persistence, or service communication | API/data-layer patterns and ingestion design |
| [frontend](./frontend/SKILL.md) | UI architecture, state, real-time UX, or accessibility | Components, client state, streams, and accessibility |
| [iot-embedded](./iot-embedded/SKILL.md) | Constrained firmware and OTA mechanics | RTOS, memory, power, sensors, actuators, and updates |
| [iot-protocols](./iot-protocols/SKILL.md) | IoT device-to-cloud communication | Protocol/QoS selection and lossy-network behavior |
| [iot-security](./iot-security/SKILL.md) | Device and fleet security | Device identity, secure boot, OTA integrity, and vulnerability response |

<instructions>
## How a Request Gets Routed

1. `global_router.md` is read first where a runtime supports repository-local routing; it classifies the request as conceptual, implementation, or mixed.
2. The router's Skill Index table is checked against the request's subject matter (design vs. code vs. security-sensitive vs. theory).
3. Every matching installed skill can be loaded — a request can trigger more than one skill (e.g., "design and implement an authenticated API" loads `architecture`, `polyglot-coder`, and `security`).
4. Global rules from `global_router.md` apply on top of whichever skill file(s) loaded; skill files never restate them.
</instructions>

## Legacy Files (superseded, not routed)

- `../GEMINI.md` — original monolithic prompt this folder was extracted from
- `../# 🤖 GEMINI GLOBAL CLI DIRECTIVES.txt` — condensed CLI variant of the same monolithic prompt

Neither is loaded by the router; they're kept for reference until retired (see the open question in the main README).

<examples>
<example>
<input>Design and implement an authenticated API.</input>
<output>Load `architecture`, `backend`, `polyglot-coder`, and `security` because the request spans boundaries, API behavior, code, and a trust boundary.</output>
</example>
<example>
<input>Add a universal retry rule to every skill file.</input>
<output>Do not duplicate the rule. Determine whether it belongs in `global_router.md` or the specific architecture skill that owns resiliency behavior.</output>
</example>
</examples>

<output_format>
When advising on skills, return `Selected skill files`, `Reason`, `Validation`, and any `Open question`. When adding or editing a skill, also report the changed paths and trigger coverage.
</output_format>
