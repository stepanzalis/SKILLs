---
name: principle-check-blast-radius
description: Apply before destructive, shared, or stateful actions such as force-pushes, migrations, deletions, or shared config edits. Verify the exact target and prefer reversible steps.
disable-model-invocation: true
---

# Check Blast Radius

Before changing shared state or running anything hard to undo, verify what will be affected.

- Identify the exact target (repo, branch, host, database, environment, device ID) and read its current state before acting.
- Distinguish local, reversible steps from shared or irreversible ones (force-push, schema drops, deleting branches/simulators, editing production or shared infra).
- Prefer dry runs, plans, backups, or isolated sandboxes before touching the real target.
- Never overwrite or discard uncommitted work or another session's active resources without explicit confirmation.
- Know the rollback path before running the command, and pause to confirm when impact is broad or irreversible.
