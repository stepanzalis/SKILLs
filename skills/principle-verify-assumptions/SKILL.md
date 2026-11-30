---
name: principle-verify-assumptions
description: Apply before planning, editing, or running commands. Read the actual code, config, schema, or CLI help instead of acting on memory or guesses.
disable-model-invocation: true
---

# Verify Assumptions

Ground every decision in the actual source of truth, never in remembered behavior.

- Read the real file, symbol definition, callers, and tests before proposing or editing code.
- Check installed versions, config files, schemas, and `--help` output rather than guessing flags, paths, or defaults.
- Verify environment state (branch, working tree, running services, installed tools) before relying on it.
- Treat docs, comments, and earlier notes as hints until confirmed against the live code or system.
- When something cannot be inspected directly, mark it explicitly as an assumption rather than a fact.
