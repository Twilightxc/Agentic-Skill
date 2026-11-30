# Contributing to Agentic-Skill

## Scope

This repo hosts portable Agent Skill directories (`skills/<skill-name>/SKILL.md`), the main working rule `loop-engineering`, and repository-local routing guidance (`skills/global_router.md`). `loop-engineering` runs all file-changing work and calls domain skills; contributions must preserve that direction, single responsibility, one fact per file, and the loop sections every domain skill exposes.

## Before You Add or Change a Skill

1. **Does this rule already exist in another skill?** If yes, edit that skill instead of duplicating it.
2. **Is it a process rule or a domain rule?** How work is run (gating, which skills to call, which tools — MCP servers, plugins, CLIs — to use, task status, evidence, checkpoints, stop conditions, `.context/` files) belongs in `loop-engineering`. What good work looks like in one subject belongs in that subject's skill. Rules that apply to every request regardless of mode belong in `global_router.md`.
3. **Can the trigger be stated in one sentence?** If not, the scope is too broad — split it.
4. **Can every `<verify>` item actually be run or observed?** If a check cannot produce evidence, rewrite it until it can.

If any answer is unclear, open a discussion before writing the file.

## File Naming & Structure

- Skill directories: `skills/<skill-name>/SKILL.md`; `<skill-name>` is lowercase, hyphenated, and matches the YAML `name`.
- Keep everything a skill needs at run time inside its `SKILL.md`. Not every installer copies extra files from a skill directory, so a separate template or reference file can silently go missing. Use a supporting file only for optional material, linked one level deep.
- Router: `skills/global_router.md` — exactly one. It holds no domain rules.
- Every domain `SKILL.md` keeps the XML-tag sections below in this order.

## Domain Skill Template

```markdown
---
name: <lowercase-hyphenated-skill-name>
description: "Use when <specific user task and trigger phrases>."
---

**Trigger:** Load when <one sentence: when should this skill load>

# <Skill Title>

<role>You are a <role>. Your objective is <outcome>.</role>

<context>What this skill owns, which skills it complements, what to discover from the target project. **`loop-engineering` is the main working rule and calls this skill for any work that creates or edits a file; if this skill is loaded first for such work, start `loop-engineering` before writing anything.** It supplies the loop's `<gate>`, `<rules>`, `<verify>`, and `<done>`.</context>

<gate>
Know before <designing / building>: **Ask the user about every item not stated in the request or the project files before building. Never pick a default, even a reasonable one, and never infer an item from data that could mean more than one thing.**
- <fact that must be known; the loop asks it if missing>
</gate>

<instructions>
1. <domain working method — no "ask a question" or "validate" steps; the gate and verify sections cover those>
</instructions>

<rules>
<scope>In scope: … Out of scope: …</scope>
<guardrails>
- <standard>
</guardrails>
</rules>

<verify>
Strongest first:
- <executable or observable check>
</verify>

<done>
- <criterion the finished work must meet>
</done>

<examples>
<example><input>…</input><output>…</output></example>
</examples>

<output_format>Report shape for Answer mode (no file changes).</output_format>
```

## Quality Checklist (required before merging)

- [ ] YAML `name` matches the directory; `description` contains recognizable trigger phrases
- [ ] `**Trigger:**` follows the frontmatter and is unambiguous
- [ ] `<gate>`, `<instructions>`, `<rules>`, `<verify>`, `<done>`, `<examples>`, and `<output_format>` are present, and every tag is closed
- [ ] Every `<verify>` item can be run or observed, ordered strongest first
- [ ] `<verify>` items name a capability (a browser, a database client), not a specific MCP server, plugin, or vendor tool — the loop picks the installed tool
- [ ] Every `<done>` item can be judged pass / fail
- [ ] No rule duplicated in another `SKILL.md`, in `loop-engineering`, or in `global_router.md`
- [ ] No "ask one question" or "validate when available" step inside `<instructions>` — the loop owns those
- [ ] The skill has a row in `loop-engineering`'s `<dispatch>` table (unless it never changes files, like `cs-theory`)
- [ ] The skill is listed in `skills/global_router.md`, `skills/README.md`, and the main `README.md` structure
- [ ] The `description` names what the skill owns and points to the neighboring skill for what it does not, so two skills never claim the same request
- [ ] [evals/routing.md](evals/routing.md) has at least one case that must load the skill and one close case that must not; the eval was re-run after any `name`, `description`, `**Trigger:**`, or `<dispatch>` change and the result recorded
- [ ] Markdown renders: tables, header levels, closed code fences

## Pull Request Process

1. Branch: `skill/<skill-name>`
2. One skill per PR unless files are tightly coupled and reviewed together
3. The PR description states the `Trigger`, which loop sections the skill supplies, and the rule(s) it replaces or extends
4. One reviewer confirms the Quality Checklist

## Reporting Issues

Use the issue tracker at https://github.com/Twilightxc/Agentic-Skill/issues. Include the affected skill and the specific rule in question.
