---
name: principle-test-the-failure
description: Apply when fixing a bug or adding regression coverage. Write a test that fails on the broken code and passes on the fix, asserting observable behavior at real boundaries instead of mock choreography. Bridges principle-fix-root-cause and principle-prove-it-works.
disable-model-invocation: true
---

# Test the Failure

Prove the test actually catches the bug before trusting a green suite.

- Reproduce the bug in a regression test that fails on the base code and passes only with the fix.
- Assert observable behavior and state transitions at real boundaries, not internal call order or mock choreography.
- Mock only external boundaries you cannot run deterministically; keep the real logic under test.
- Cover the edge case that slipped through (lifecycle restart, empty/corrupt state, concurrency), not just the happy path.
- If a test still passes when the fix is reverted, it does not protect against the regression—rewrite it.
