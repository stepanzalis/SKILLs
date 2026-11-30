---
name: summarize-branch
description: Draft a concise PR or MR description from the current branch's git diff and commits. Use when asked to summarize a branch, write a PR/MR description, or prepare changes for review. Do not use for individual commit messages; use conventional-commit.
---

# Summarize Branch

Summarize what the branch changes and why.
Ground every claim in the actual diff.

## Goal

Give reviewers a fast, accurate overview of intent, scope, verification, and risk.

## Rules

- Read the actual diff against the base branch (`git diff <base>...HEAD`) and commit log before writing.
- Explain why the change exists, not a line-by-line file tour.
- Group related changes by behavior or concern.
- List only checks and tests actually run; never invent verification.
- Call out breaking changes, migrations, config updates, or risky areas explicitly.
- Keep it short and scannable.

## Flow

1. Identify the base branch and inspect `git diff <base>...HEAD` and `git log <base>..HEAD`.
2. Extract the user-visible or system-level change and motivation.
3. Group key edits into concise bullets.
4. Note verification actually performed and any known gaps or risks.

## Output

```md
## Summary

- [what changed and why]

## Changes

- [grouped change]

## Verification

- [check run and result, or not run]

## Risks / Notes

- [migration, follow-up, or none]
```
