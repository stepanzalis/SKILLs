---
name: sim-proof
description: Prove a mobile bug fix with matching before/after simulator videos and screenshots on the base commit and the fix. Use when asked for before/after proof, Jira or PR media, or simulator verification of a fix, especially for restart, session-restore, or stateful bugs. Pair with sim-drive for device handling.
---

# Simulator Proof

Prove the bug reproduces on base.
Prove the same steps pass on the fix.

## Goal

Capture clean before/after evidence and catch untested edge cases before committing.

## Rules

- Follow `sim-drive` for device isolation, input, restarts, secrets, and cleanup.
- Run identical steps on the base commit and on the fix.
- Protect uncommitted fix changes when building base (use a worktree or stash).
- Save all media in a scratchpad outside tracked repo files.
- Name artifacts consistently: `before_*` and `after_*`.
- Run verification before committing, not after.
- Add a regression test before committing if live runs expose untested behavior.

## Flow

1. Prepare a dedicated or idle simulator.
2. Build base commit, record repro steps, and save `before_*` media.
3. Build the fix on the same simulator, repeat exact steps, and save `after_*` media.
4. Review every screenshot and video for exposed secrets.
5. Add a test for any gap revealed on simulator, then commit.
6. Close and clean up the simulator.

## Output

```md
## Simulator Proof

- Device: [simulator name]
- Steps: [steps run on both base and fix]
- Before: [broken behavior + `before_*` paths]
- After: [fixed behavior + `after_*` paths]
- Test gap: [added test or none]
- Cleanup: [closed / deleted / kept]
```
