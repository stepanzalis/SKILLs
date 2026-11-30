---
name: decompose
description: Break an overgrown file, component, widget, or function into focused, cohesive pieces along clean seams without changing behavior. Use when a module mixes multiple responsibilities, has deep trees, or is hard to test in isolation. For local cleanup without extraction use code-simplifier; for broader architectural restructuring use refactoring.
---

# Decompose

Split mixed responsibilities along clean seams.
Preserve external behavior.

## Goal

Turn one oversized unit into small, named pieces that are easy to read and test.

## Rules

- Preserve public APIs, outputs, side effects, and runtime behavior.
- Extract along real responsibility seams, not arbitrary line counts.
- Keep extracted pieces cohesive with clear, narrow inputs and outputs.
- Avoid wrapper layers or single-use helpers that add indirection without clarity.
- Co-locate private helpers near their owner; export only what has multiple callers.
- Verify behavior after each extraction.

## Flow

1. Read the target unit and list its distinct responsibilities.
2. Identify natural seams with minimal shared state.
3. Extract one cohesive piece at a time with clear names and contracts.
4. Remove dead plumbing left behind in the original unit.
5. Run relevant checks to confirm behavior is unchanged.

## Output

```md
## Extracted

- [new unit]: [single responsibility]

## Kept Together

- [what stayed and why]

## Verification

- [check run or reason not run]
```
