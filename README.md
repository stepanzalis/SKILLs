# SKILLs

Personal skills and engineering principles for Claude Code. Skills are mine or stolen from multiple sources. 

## Install

Pick individual skills:

```sh
npx skills add stepanzalis/sz-skills
```

Install every skill in the repo:

```sh
npx skills add stepanzalis/sz-skills --all
```

## Usage

Skills fall into two groups:

- **Workflow skills** load automatically when your request matches their `description`, or can be called explicitly as `/<skill-name>` (for example `/summarize-branch` or `/sim-proof`).
- **Principles (`principle-*`)** set `disable-model-invocation: true`, so they do not clutter context automatically. Invoke them when you want a specific discipline applied — e.g. `/principle-fix-root-cause` while debugging, `/principle-minimal-diff` before editing, or `/principle-prove-it-works` before wrapping up.

### Common pairings

- **Bug fix end-to-end:** `bugfix` (composes the `principle-*` skills + `sim-proof` for mobile) → `conventional-commit` → `summarize-branch`
- **Cleaning up code:** `code-simplifier` for local touched code, `decompose` to split one oversized unit, `refactoring` for multi-file restructuring
- **Shaping a feature:** `to-prd` to draft the spec → `answer-open-questions` to resolve ambiguities

## Skills

### Code & Git

| Skill | When to use |
| --- | --- |
| [`bugfix`](skills/bugfix/SKILL.md) | Diagnose, fix, test, and verify a bug end-to-end (reproduce → root cause → failing test → minimal fix → real proof). |
| [`code-simplifier`](skills/code-simplifier/SKILL.md) | Simplify recently changed code without altering behavior (guard clauses, clarity, less nesting). |
| [`decompose`](skills/decompose/SKILL.md) | Split an overgrown file, component, or function along clean responsibility seams. |
| [`refactoring`](skills/refactoring/SKILL.md) | Plan and execute multi-file structural changes in small, behavior-preserving steps. |
| [`conventional-commit`](skills/conventional-commit/SKILL.md) | Draft or review Conventional Commits messages (`type`, scope, body, breaking changes). |
| [`summarize-branch`](skills/summarize-branch/SKILL.md) | Draft a concise PR/MR description grounded in `git diff` and branch commits. |

### Mobile & Simulators

| Skill | When to use |
| --- | --- |
| [`sim-drive`](skills/sim-drive/SKILL.md) | Operate an iOS Simulator or Android Emulator safely (device isolation, `simslim`, `fill @ref --text-stdin`, full kill + cold launch, splash wait, secret checks). |
| [`sim-proof`](skills/sim-proof/SKILL.md) | Capture matching `before_*` / `after_*` simulator videos and screenshots on base vs. fix before committing. |

### Specs, Prompts & Learning

| Skill | When to use |
| --- | --- |
| [`to-prd`](skills/to-prd/SKILL.md) | Turn rough notes, tickets, or transcripts into a crisp PRD with acceptance criteria and open questions. |
| [`answer-open-questions`](skills/answer-open-questions/SKILL.md) | Answer a list of open questions with 1–3 distinct options and one clear recommendation each. |
| [`prompt-simplifier`](skills/prompt-simplifier/SKILL.md) | Simplify complex prompts, rules, or workflows while preserving behavior and flagging ambiguity. |
| [`grill-me`](skills/grill-me/SKILL.md) | Stress-test a plan or design through rounds of numbered questions, each with a recommended answer. |
| [`learn`](skills/learn/SKILL.md) | Extract one reusable pattern from the current session and draft a new skill after confirmation. |

### Principles (manual `/principle-*`)

| Skill | Focus |
| --- | --- |
| [`principle-fix-root-cause`](skills/principle-fix-root-cause/SKILL.md) | Trace symptoms to the first wrong decision instead of hiding bugs behind guards or retries. |
| [`principle-prove-it-works`](skills/principle-prove-it-works/SKILL.md) | Verify against the real artifact directly (run, read, inspect diff) rather than proxies or "it compiles". |
| [`principle-test-the-failure`](skills/principle-test-the-failure/SKILL.md) | Write a regression test that fails on base and passes on the fix at real boundaries, not mock choreography. |
| [`principle-fail-loud`](skills/principle-fail-loud/SKILL.md) | Prefer explicit errors, exhaustive states, and invariants over silent fallbacks or swallowed exceptions. |
| [`principle-minimal-diff`](skills/principle-minimal-diff/SKILL.md) | Touch only what the task requires; no drive-by formatting, renames, or bundled refactors. |
| [`principle-verify-assumptions`](skills/principle-verify-assumptions/SKILL.md) | Read actual code, configs, schemas, and `--help` before acting instead of relying on memory. |
| [`principle-check-blast-radius`](skills/principle-check-blast-radius/SKILL.md) | Verify the exact target and rollback path before destructive, shared, or stateful actions. |

## Layout

```
skills/
  <skill-name>/
    SKILL.md            Required. Frontmatter plus instructions
    references/         Optional. Long docs Claude loads on demand
    scripts/            Optional. Helper code the skill runs
template/
  SKILL.template.md     Starting point for new skills
scripts/
  new-skill.sh          Create a skill from the template
  link.sh               Symlink skills into ~/.claude/skills for local testing
  validate.sh           Check frontmatter in every skill
```

## Add a skill

```sh
./scripts/new-skill.sh my-skill
```

Edit `skills/my-skill/SKILL.md`. The `name` field must match the folder name. Claude reads `description` to decide when to load a skill, so include concrete tasks and trigger phrases.

Validate before committing:

```sh
./scripts/validate.sh
```

## Test locally before pushing

```sh
./scripts/link.sh
```

Symlinks each skill into `~/.claude/skills` and any other `~/.claude-*/skills` profiles so edits in this repo apply immediately across all accounts without reinstalling. Existing entries with the same name are skipped. Set `CLAUDE_SKILLS_DIR` to target a single custom directory.
