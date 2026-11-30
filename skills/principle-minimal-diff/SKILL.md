---
name: principle-minimal-diff
description: Apply when editing code or config. Change only what the task requires; keep diffs small, focused, and easy to review or revert.
disable-model-invocation: true
---

# Minimal Diff

Change only what the task requires so every line in the diff earns its place.

- Leave untouched code, formatting, imports, and comments alone unless the task calls for changing them.
- Do not bundle drive-by refactors, opportunistic renames, or unrelated cleanups into a bug fix or feature change.
- Match the surrounding style instead of reformatting a whole file.
- If you spot a separate problem worth fixing, note it or handle it in its own commit rather than mixing scopes.
- Review `git diff` before finishing and drop any hunk that does not serve the stated goal.
