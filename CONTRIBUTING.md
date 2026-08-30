# Contributing to Agentic-Skill

## Scope

This repo hosts modular Agent Skill files (`skills/*.md`) plus a legacy monolithic router being phased out (`GEMINI.md`, `# 🤖 GEMINI GLOBAL CLI DIRECTIVES.txt`). Contributions must preserve the Single-Responsibility principle — no new monolithic files, no restoring rules to the legacy files.

## Before You Add a Skill

Answer these before writing anything:

1. **Does this rule already exist in another skill file?** If yes, edit that file instead of duplicating it.
2. **Is this rule general enough for `global_router.md`, or specific enough to need its own `skill_*.md`?** General = applies to every task regardless of domain. Specific = only relevant when a particular domain trigger fires.
3. **Can the trigger condition be stated in one sentence?** If you can't state it in one sentence, the skill's scope is probably too broad — split it.

If any answer is unclear, open a discussion before writing the file.

## File Naming & Structure

- Skill files: `skill_<domain>.md`, lowercase, underscore-separated (e.g., `skill_data_engineering.md`).
- Router file: `global_router.md` — exactly one per repo. Only add to it if the rule applies to every task regardless of domain.
- Every skill file's **first line** must be a `**Trigger:**` statement describing exactly when to load it.

## Skill File Template

```markdown
**Trigger:** <one sentence: when should this file load>

# <Skill Title>

- <rule>
- <rule>
```

## Quality Checklist (required before merging)

- [ ] `**Trigger:**` statement is the first line and is unambiguous
- [ ] No rule duplicated in another `skill_*.md` or in `global_router.md`
- [ ] Content is compressed — no filler, no restated rationale already covered elsewhere
- [ ] New skill file is added to the Skill Index table in `skills/global_router.md`
- [ ] Markdown syntax validated (tables render, header levels are correct, code fences close)

## Pull Request Process

1. Branch: `skill/<domain-name>`
2. One skill file per PR unless the files are tightly coupled and reviewed together
3. PR description states the `Trigger` and links to the rule(s) it replaces or extends
4. Requires one reviewer sign-off confirming the Quality Checklist above

## Reporting Issues

Use the issue tracker at <INSERT_REPO_URL>/issues. Include which skill file is affected and the specific rule in question.
