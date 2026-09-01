# Contributing to Agentic-Skill

## Scope

This repo hosts portable Agent Skill directories (`skills/<skill-name>/SKILL.md`) plus repository-local routing guidance and legacy files. Contributions must preserve the Single-Responsibility principle — no new monolithic files and no restoring rules to legacy files.

## Before You Add a Skill

Answer these before writing anything:

1. **Does this rule already exist in another skill file?** If yes, edit that file instead of duplicating it.
2. **Is this rule general enough for `global_router.md`, or specific enough to need its own `SKILL.md`?** General = applies to every task regardless of domain. Specific = only relevant when a particular domain trigger fires.
3. **Can the trigger condition be stated in one sentence?** If you can't state it in one sentence, the skill's scope is probably too broad — split it.

If any answer is unclear, open a discussion before writing the file.

## File Naming & Structure

- Skill directories: `skills/<skill-name>/SKILL.md`, where `<skill-name>` is lowercase, hyphenated, and matches the YAML `name` field (e.g., `skills/data-engineering/SKILL.md`).
- Router file: `global_router.md` — exactly one per repo. Only add to it if the rule applies to every task regardless of domain.
- Every `SKILL.md` begins with YAML frontmatter containing `name` and a trigger-rich `description`, followed by a `**Trigger:**` statement.

## Skill File Template

```markdown
---
name: <lowercase-hyphenated-skill-name>
description: "Use when <specific user task and trigger phrases>."
---

**Trigger:** Load when <one sentence: when should this skill load>

# <Skill Title>

- <rule>
- <rule>
```

## Quality Checklist (required before merging)

- [ ] YAML `name` matches the containing skill directory and `description` contains recognizable trigger phrases
- [ ] `**Trigger:**` is unambiguous and follows YAML frontmatter
- [ ] No rule duplicated in another `SKILL.md` or in `global_router.md`
- [ ] Content is compressed — no filler, no restated rationale already covered elsewhere
- [ ] New skill directory is added to the Skill Index table in `skills/global_router.md` and `skills/README.md`
- [ ] Markdown syntax validated (tables render, header levels are correct, code fences close)

## Pull Request Process

1. Branch: `skill/<domain-name>`
2. One skill file per PR unless the files are tightly coupled and reviewed together
3. PR description states the `Trigger` and links to the rule(s) it replaces or extends
4. Requires one reviewer sign-off confirming the Quality Checklist above

## Reporting Issues

Use the issue tracker at <INSERT_REPO_URL>/issues. Include which skill file is affected and the specific rule in question.
