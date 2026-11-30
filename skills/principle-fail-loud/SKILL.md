---
name: principle-fail-loud
description: Apply when writing or reviewing error handling and state transitions. Prefer explicit errors, exhaustive states, and clear invariants over silent fallbacks or swallowed failures. Companion to principle-fix-root-cause.
disable-model-invocation: true
---

# Fail Loud

Surface broken invariants immediately instead of masking them with silent fallbacks.

- Prefer explicit errors, assertions, and exhaustive state handling over silent defaults or swallowed exceptions.
- Do not add defensive null-chaining, empty catches, or fallback values for states that should be impossible; make the failure visible and fix the source (`principle-fix-root-cause`).
- Keep fallbacks only for genuinely expected runtime conditions (e.g. optional user input, external network timeouts), and log or propagate context when they trigger.
- Include actionable context in error messages: what failed, which input or entity, and why.
- Use types and narrow contracts so invalid states fail at compile time or the boundary, not deep downstream.
