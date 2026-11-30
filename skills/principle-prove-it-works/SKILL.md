---
name: principle-prove-it-works
description: Apply after completing a task, before declaring done. Verify against the real artifact (run the feature, read the actual value, inspect the diff), not a proxy, self-report, or "it compiles." For mobile before/after evidence, pair with sim-proof.
disable-model-invocation: true
---

# Prove It Works

Verify every output against the real thing directly before declaring done.

- Run the feature, read the actual value, and inspect the final diff. Proxies ("it compiles", file mtimes, cached output, self-reports) do not count.
- When a check fails, suspect the observation method before blaming the system.
- Script repeatable checks when possible; a deterministic rerun beats a one-time glance.
- Keep verification output visible to the user; commit it only when an audit trail is needed later.
- Never claim done with unverified paths; state plainly what was not checked.
