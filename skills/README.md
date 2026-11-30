# Skills Reference

<role>
You are an Agent Skill library maintainer. Your objective is to identify the correct on-demand modules for a request and preserve the library's single-responsibility, progressive-loading, loop-ready design.
</role>

<context>
This `skills/` folder is a Markdown instruction library, not a compiled application.

- `global_router.md` is repository-local routing guidance: it sends file-changing work to the loop and answers everything else directly.
- `loop-engineering/SKILL.md` is the main working rule: it runs every file-changing task, calls domain skills through `<dispatch>`, decides how the agent's installed tools (MCP servers, plugins, CLIs) are used for evidence, and owns the `.context/` state files and their formats (`<state_templates>`).
- `<skill-name>/SKILL.md` directories are portable domain modules discovered by the `skills` CLI through YAML `name` and `description`.
- `../CONTRIBUTING.md` defines naming, the skill template, and review rules.
- No build, run, test, or deploy commands exist here. Validate changes with targeted content searches and Markdown checks.
</context>

<rules>
<scope>In scope: routing, loading, adding, and reviewing this skill library. Out of scope: treating the modules as application source code or adding domain rules to the router.</scope>
<guardrails>
- Any work that changes a file starts with `loop-engineering`, which calls the domain skills; requests that change no file load only the domain skills they need.
- Keep every skill self-contained and keep each rule in exactly one file.
- Every domain `SKILL.md` keeps the `**Trigger:**` line and the `<gate>`, `<rules>`, `<verify>`, and `<done>` sections the loop depends on.
- Do not add a new skill before checking whether an existing skill owns the rule.
</guardrails>
</rules>

## Loading Model

| Stage | What loads | Why |
|---|---|---|
| Repository-local | `global_router.md` | Identity, request modes, universal rules, and the skill index |
| Main rule — process | `loop-engineering/SKILL.md` | The Gate → Plan → Build/Check/Fix → Review → Log loop for every file-changing task; calls domain skills |
| Called by the loop, or loaded directly in Answer mode | `<skill-name>/SKILL.md` | Standards, gate questions, checks, and done criteria for one domain |

## How Domain Skills Plug Into the Loop

| Domain section | Loop phase | What it supplies |
|---|---|---|
| `<gate>` | Gate | Facts that must be known before planning |
| `<instructions>` | Plan / Build | The domain's design or working method |
| `<rules>` | Build | Standards every task follows |
| `<verify>` | Plan / Check | Concrete checks, strongest first — become task `Verify` lines |
| `<done>` | Review | Criteria the finished work must meet |
| `<output_format>` | Answer mode | Report shape when the loop is not running |

## Skill Index

| Skill | Trigger (when it loads) | Job (what it owns) |
|---|---|---|
| [global_router.md](./global_router.md) | Always (repository-local) | Identity, request modes (Work / Answer / Mixed), global guardrails, and the skill index |
| [loop-engineering](./loop-engineering/SKILL.md) | Main rule: before the first file of any work, or start / resume / verify / review | The delivery loop, skill dispatch, evidence ladder, human checkpoints, stop conditions, unattended (overnight) mode, and `.context/` state files |
| [architecture](./architecture/SKILL.md) | Systems, boundaries, resiliency, and recovery | Clean Architecture/SOLID, contracts, timeouts/retries/fallbacks, crash recovery, and pattern restraint |
| [polyglot-coder](./polyglot-coder/SKILL.md) | Writing, refactoring, or debugging code | Ecosystem idioms, reproduction-first debugging, and the narrowest validation command |
| [test-automation](./test-automation/SKILL.md) | Automated tests: strategy, suites, test data, flaky tests, coverage | Test levels, determinism, test doubles, and tests that fail when behavior breaks |
| [code-reviewer](./code-reviewer/SKILL.md) | Reviewing a diff, PR, branch, or files; the loop's Review of code changes | Review checklist, proven findings, severity, and the findings report |
| [security](./security/SKILL.md) | Trust boundaries, authentication, crypto, sessions, or untrusted input | Validation, OWASP controls, approved primitives, token handling, and audit trails |
| [cs-theory](./cs-theory/SKILL.md) | Conceptual CS questions | Compiler, OS, architecture, algorithm, and protocol explanations |
| [docs-architecture](./docs-architecture/SKILL.md) | Human-facing docs, the agent entry file, and `.context/ARCHITECTURE.md` | Documentation batches and the Rules/Context pillars |
| [requirements](./requirements/SKILL.md) | Requirements to `requirements.md` | Traceable `REQ`/`NFR` IDs that the loop verifies against |
| [project-organizer](./project-organizer/SKILL.md) | Organizing, moving, or copying files and Markdown | Move maps, reference repair, safe copies, and ignore rules for secrets |
| [backend](./backend/SKILL.md) | APIs, API contracts, persistence, or service communication | API/data-layer patterns and contracts written from recorded real responses |
| [figma-design](./figma-design/SKILL.md) | Figma files, wireframes, UX/UI design, tokens, or design-to-code | UX flows, Figma structure, elevation and effects, components, variables, review, and token sync |
| [frontend](./frontend/SKILL.md) | UI code: architecture, state, real-time UX, responsive layout, or accessibility | Components, client state, streams, async control states, and accessibility |
| [iot-embedded](./iot-embedded/SKILL.md) | Constrained firmware and OTA mechanics | RTOS, memory, power, sensors with documented units, actuators, and updates |
| [iot-protocols](./iot-protocols/SKILL.md) | IoT device-to-cloud communication | Protocol/QoS selection, command request/reply, and lossy-network behavior |
| [iot-security](./iot-security/SKILL.md) | Device and fleet security | Device identity, secure boot, OTA integrity, and vulnerability response |
| [release-management](./release-management/SKILL.md) | Branching, commits, PRs, versions, releases, flags, hotfixes | Git workflow, semver, build-once releases, feature flags, and expand → migrate → contract |
| [performance](./performance/SKILL.md) | Speed, scale, or resource targets; profiling; load tests | Baselines, profiling, percentiles, one-change-at-a-time optimization, and regression guards |
| [sre](./sre/SKILL.md) | Production reliability: SLOs, alerts, incidents, postmortems, capacity | SLIs/SLOs, burn-rate alerts, runbooks, incident response, and blameless postmortems |
| [devops](./devops/SKILL.md) | CI/CD, containers, IaC, deployment, or monitoring setup | Pipelines, container builds, infrastructure as code, and rollout safety |

<instructions>
## How a Request Gets Routed

1. `global_router.md` classifies the request as Work (changes any file), Answer (changes no file), or Mixed.
2. Work loads `loop-engineering` first. Its `<dispatch>` calls each needed domain skill — at the start and whenever a task enters a new domain — and pulls their `<gate>`, `<rules>`, `<verify>`, and `<done>` into its phases. State lives in `.context/`.
3. Answer matches the skill index, loads the matching domain skills, and responds with their `<rules>`, one `<verify>` check, and their `<output_format>`.
4. Mixed answers first, then runs the file-changing part as Work.
</instructions>

<examples>
<example>
<input>Build and deploy a telemetry dashboard with login and live charts.</input>
<output>Work. Load `loop-engineering`; `<dispatch>` calls `frontend`, `backend`, `security`, and `devops`, and the loop asks their gate questions first.</output>
</example>
<example>
<input>Add a universal retry rule to every skill file.</input>
<output>Do not duplicate the rule. Put it in the one skill that owns resiliency (`architecture`), or in `global_router.md` only if it truly applies to every request.</output>
</example>
</examples>

<output_format>
When advising on skills, return `Mode`, `Selected skills`, `Reason`, and any `Open question`. When adding or editing a skill, also report the changed paths, trigger coverage, which loop sections it supplies, and its `<dispatch>` row.
</output_format>
