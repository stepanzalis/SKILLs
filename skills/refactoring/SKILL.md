---
name: refactoring
description: Plan and execute multi-file structural code improvements without changing observable behavior. Use when architecture, boundaries, data flow, or repeated cross-file patterns need planned restructuring beyond local cleanup. For small local cleanups use code-simplifier; for splitting one large unit use decompose.
---

# Refactoring

Improve structure across files.
Keep observable behavior identical.

## Goal

Reduce coupling and structural friction in small, verifiable steps.

## Rules

- Separate refactoring from behavior changes; never mix feature edits or bug fixes into the same pass.
- Map all callers, tests, and invariants before changing shared interfaces.
- Move in small, compiling, testable steps rather than one big rewrite.
- Prefer existing project patterns over introducing new abstractions.
- Leave every touched boundary cleaner and simpler than before.
- Run tests and checks after each milestone.

## Flow

1. State the structural problem and target shape.
2. Audit affected files, callers, and test coverage.
3. Add characterization tests first if critical paths lack coverage.
4. Apply the restructuring in small behavior-preserving steps.
5. Clean up obsolete shims or dead code.
6. Run full relevant checks and inspect the diff.

## Output

```md
## Refactored

- [area]: [structural change]

## Preserved

- [behavior and contracts kept identical]

## Verification

- [checks run and result]
```
