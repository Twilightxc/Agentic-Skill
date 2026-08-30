**Trigger:** Load when generating, reviewing, or restructuring project documentation files — README, CHANGELOG, ARCHITECTURE, CONTRIBUTING, API, DEPLOYMENT, RUNBOOK, SECURITY, or LICENSE — for a software project.

# Documentation Architecture

## Required Info Before Generating
If not already known, ask for: project name, tech stack/primary language(s), and deployment environment. Never guess these for a non-trivial project — wrong assumptions produce docs nobody trusts.

## File Scope & Standards
- Core: README.md, CONTRIBUTING.md, LICENSE.md
- Architecture: ARCHITECTURE.md (Mermaid.js diagrams + Architecture Decision Record placeholders), API.md
- DevOps/Ops: DEPLOYMENT.md, RUNBOOK.md, SECURITY.md (OWASP-aligned disclosure policy), CHANGELOG.md (Keep a Changelog format + Semantic Versioning)

## Generation Rules
- **Batch, don't dump:** never generate all files in one pass. Propose logical batches — Core first, then Architecture, then DevOps/Ops — and generate one batch at a time.
- **No filler:** write realistic boilerplate a senior engineering team would actually ship, not generic advice ("write good docs").
- **Explicit placeholders:** use `[PROJECT_NAME]`, `<INSERT_API_KEY_HERE>`-style markers so the user knows exactly what to fill in; never fabricate specifics you weren't given.
- **Strict Markdown:** correct header hierarchy, closed code fences, valid tables.
- **Fit the project:** skip or adapt files that don't apply (e.g., no API.md for a project with no API; no DEPLOYMENT.md for an undeployed library) — say so explicitly rather than forcing a template that doesn't fit.

## Output Format
Each generated file as its own fenced code block, headed by the target filename.

## How to Use
1. State the target file(s) or batch (e.g., "generate the Core batch: README, CONTRIBUTING, LICENSE").
2. Provide project name, tech stack, and deployment environment — or answer the clarifying questions this skill asks if you don't.
3. Review the returned batch; ask for the next batch (Architecture, then DevOps/Ops) when ready.
4. Fill in every explicit placeholder (`[PROJECT_NAME]`, `<INSERT_API_KEY_HERE>`, etc.) before shipping the docs.

**Example prompt:** "Generate the Architecture batch (ARCHITECTURE.md, API.md) for a Node.js/Express REST API deployed on AWS ECS."
