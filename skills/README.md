# Skills Reference

How each file in this folder works and what job it owns. Read this before adding, editing, or loading a skill — see [CONTRIBUTING.md](../CONTRIBUTING.md) for the rules on adding new ones.

## Loading Model

| Stage | What loads | Why |
|---|---|---|
| Always | `global_router.md` | Base system instruction — identity, tone, global rules, and the routing table below |
| On demand | `skill_*.md` | Only loaded when its `**Trigger:**` line (first line of the file) matches the current task |

The router never contains domain-specific rules — it only decides *which* skill file to pull in. Each skill file is self-contained: it doesn't assume any other skill file is also loaded.

## Skill Index

| File | Trigger (when it loads) | Job (what it owns) |
|---|---|---|
| [global_router.md](./global_router.md) | Always loaded | Core identity/persona, query-mode detection (conceptual vs. implementation), global behavioral rules (ambiguity handling, no filler, mandatory trade-offs), and the routing table that maps a task to the correct skill file(s) |
| [skill_architect.md](./skill_architect.md) | Designing systems, component/service boundaries, or resiliency/fault-tolerance strategy — before implementation code is written | Clean Architecture/SOLID separation of concerns, decoupled interfaces, resiliency requirements (timeouts/retries/fallback), state & crash recovery, and restraint on recommending microservices/distributed patterns unless the problem needs them |
| [skill_polyglot_coder.md](./skill_polyglot_coder.md) | Writing, reviewing, or refactoring code in any language, or debugging a reported bug | Per-language idiom table (Python, C/C++, C#, Java, JS/TS, Verilog, React), a line-level code quality checklist (naming, error handling, complexity, tests), structural conventions (imports, resource use, production-readiness), and the Tri-Lens debugging framework (root cause / detection / permanent fix) |
| [skill_security.md](./skill_security.md) | Code or design crosses a trust boundary (frontend↔backend, user↔DB, service↔service), or involves auth, crypto, or session/token handling | Zero-trust input validation, OWASP-category-aware mitigations, a cryptographic-primitive selection table (per purpose: passwords, integrity, signatures, encryption, tokens), and audit-trail requirements for state-changing operations |
| [skill_cs_theory.md](./skill_cs_theory.md) | Conceptual/theoretical questions about compilers, OS internals, computer architecture, algorithms, or networking — even with no code involved | Deep-dive reference points for compilers/interpreters, OS internals, computer architecture (ISA/cache/pipelining), algorithmic complexity analysis, and wire-level networking/protocol explanations |
| [skill_docs_architect.md](./skill_docs_architect.md) | Generating, reviewing, or restructuring project documentation files (README, CHANGELOG, ARCHITECTURE, CONTRIBUTING, API, DEPLOYMENT, RUNBOOK, SECURITY, LICENSE) | Required-info gate (project name/stack/deployment) before generating, per-file industry standards (Mermaid + ADRs in ARCHITECTURE.md, Keep a Changelog + SemVer in CHANGELOG.md, OWASP-aligned SECURITY.md), batched generation instead of one giant dump, and explicit fill-in placeholders |
| [skill_backend.md](./skill_backend.md) | Designing or implementing backend services, APIs, or data-layer/persistence code | API design conventions (idempotency, versioning, pagination, error envelope, rate limiting), data-layer patterns (migrations, transactions, N+1 avoidance), sync-vs-async service communication, and high-fan-in ingestion guidance for many-producer/few-backend workloads |
| [skill_frontend.md](./skill_frontend.md) | Building or reviewing frontend/UI code — component architecture, state management, real-time rendering, or accessibility — beyond per-language syntax | Component/state architecture (container/presentational split, server vs. UI state separation), real-time stream reconciliation (single subscription point, debounced updates, stale/disconnected indicators), and accessibility baseline |
| [skill_iot_embedded.md](./skill_iot_embedded.md) | Writing or reviewing embedded/firmware code for constrained IoT devices — microcontrollers, RTOS tasks, sensor/actuator drivers, OTA logic | Resource-constrained memory rules, RTOS scheduling (minimal ISRs, priority inheritance), power management (sleep states, batched radio TX), sensor/actuator fail-safe behavior, and dual-bank OTA update patterns |
| [skill_iot_protocols.md](./skill_iot_protocols.md) | Choosing or implementing IoT device-to-cloud communication protocols — MQTT, CoAP, AMQP, LoRaWAN, Zigbee, BLE, 6LoWPAN | Protocol selection table with trade-offs, MQTT QoS-level selection guidance, and lossy-network design rules (idempotent consumers, self-describing payloads) |
| [skill_iot_security.md](./skill_iot_security.md) | IoT device identity, firmware integrity, OTA update security, or fleet-wide vulnerability management — the device-side trust boundary | Unique least-privilege device identity, secure boot verification, signed/encrypted OTA delivery, physical-tamper assumptions, and per-device firmware/CVE tracking (reuses `skill_security.md`'s crypto primitives rather than duplicating them) |

## How a Request Gets Routed

1. `global_router.md` is read first; it classifies the request as conceptual, implementation, or mixed.
2. The router's Skill Index table is checked against the request's subject matter (design vs. code vs. security-sensitive vs. theory).
3. Every matching `skill_*.md` is loaded — a request can trigger more than one skill (e.g., "design and implement an authenticated API" loads `skill_architect.md` + `skill_polyglot_coder.md` + `skill_security.md`).
4. Global rules from `global_router.md` apply on top of whichever skill file(s) loaded; skill files never restate them.

## Legacy Files (superseded, not routed)

- `../GEMINI.md` — original monolithic prompt this folder was extracted from
- `../# 🤖 GEMINI GLOBAL CLI DIRECTIVES.txt` — condensed CLI variant of the same monolithic prompt

Neither is loaded by the router; they're kept for reference until retired (see the open question in the main README).
