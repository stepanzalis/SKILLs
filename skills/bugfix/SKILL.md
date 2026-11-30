---
name: bugfix
description: Diagnose, fix, test, and verify a bug end-to-end without masking symptoms or widening scope. Use when asked to fix a bug, debug a crash, investigate broken behavior, or resolve a regression. Composes principle-verify-assumptions, principle-fix-root-cause, principle-fail-loud, principle-test-the-failure, principle-minimal-diff, principle-prove-it-works, and sim-proof.
---

# Bugfix

Reproduce the failure.
Fix the root cause.
Prove it works before committing.

## Goal

Ship a minimal, tested, verified fix that eliminates the real fault rather than hiding its symptoms.

## Rules

- Do not edit code before reproducing the bug and reading the real source (`principle-verify-assumptions`).
- Fix the first wrong decision, not where the symptom surfaced; fix every sibling instance (`principle-fix-root-cause`).
- Prefer explicit errors and valid states over silent fallbacks or defensive guards (`principle-fail-loud`).
- Add a regression test that fails on base and passes only with the fix (`principle-test-the-failure`).
- Keep the diff tightly scoped with no drive-by formatting or unrelated refactors (`principle-minimal-diff`).
- Verify the real behavior and inspect `git diff` before committing (`principle-prove-it-works`).
- For mobile, UI, or lifecycle/restart bugs, capture before/after evidence with `sim-proof` before committing.

## Flow

1. Reproduce the bug on base and inspect the actual code and state.
2. Trace to the root cause and check for other places with the same pattern.
3. Write a failing regression test that captures the bug.
4. Implement the smallest fix that resolves the root cause.
5. Verify against the real artifact (run tests, exercise the feature, or run `sim-proof`).
6. Inspect `git diff` to confirm minimal scope, then report.

## Output

```md
## Bugfix

- Root cause: [first wrong decision and location]
- Fix: [what changed and any sibling instances updated]
- Regression test: [test added and confirmation it failed before / passed after]
- Verification: [real check run and observed result]
```
