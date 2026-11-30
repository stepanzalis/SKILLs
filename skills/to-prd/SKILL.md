---
name: to-prd
description: Turn rough notes, tickets, transcripts, or feature ideas into a crisp Product Requirements Document with problem, scope, requirements, acceptance criteria, and open questions. Use when asked to spec a feature, write a PRD, or structure messy requirements. Pair with answer-open-questions to resolve ambiguities.
---

# To PRD

Turn raw ideas into clear, buildable requirements.
Expose gaps instead of guessing.

## Goal

Produce a short, unambiguous spec engineering and product can align on.

## Rules

- Separate facts given by the user from assumptions.
- State explicit non-goals so scope stays bounded.
- Write testable acceptance criteria, not vague wishes.
- Do not invent missing product decisions; list them under Open Questions.
- Keep language concrete and free of filler.

## Flow

1. Extract the core user problem and desired outcome.
2. Define in-scope and out-of-scope boundaries.
3. List functional requirements, edge cases, and constraints.
4. Write clear, verifiable acceptance criteria.
5. Collect unresolved decisions as open questions.

## Output

```md
## Problem

[who is affected and what is broken or missing]

## Goal

- [measurable or observable outcome]

## Scope

In scope:
- [item]

Out of scope:
- [non-goal]

## Requirements

- [functional requirement or edge case]

## Acceptance Criteria

- [ ] [verifiable condition]

## Open Questions

- [decision needed or none]
```
