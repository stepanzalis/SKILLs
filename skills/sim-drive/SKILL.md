---
name: sim-drive
description: Operate an iOS Simulator or Android Emulator reliably without hijacking other sessions, dropping text input, leaking credentials, or rebuilding on slow cold starts. Use whenever launching, testing, logging into, restarting, or capturing screenshots or video on a simulator. For base-vs-fix evidence, pair with sim-proof.
---

# Simulator Drive

Operate a simulator cleanly.
Avoid flaky input, busy devices, and leaked secrets.

## Goal

Keep simulator runs isolated, reliable, and safe to share.

## Rules

- Call `device_list` before opening any device; never take over another session's simulator.
- Create a ticket-named simulator if suitable devices are busy (e.g. `TICKET-123 iPad`).
- Slim newly created iOS simulators with `simslim on <udid>` when `simslim` is installed.
- Open devices via `device_open` and close via `device_close`.
- Wait ~60s if the first launch hangs on splash; startup fetches often time out and recover.
- Test restarts with full app kill and cold relaunch, never hot restart.
- Enter text via `fill @ref --text-stdin` using a `@ref` from a fresh snapshot; avoid `type` (drops characters) and coordinate taps (keyboard shifts layout).
- Inspect every screenshot before sharing; never expose visible passwords or tokens.

## Flow

1. Select an idle simulator or create and slim a dedicated one, then call `device_open`.
2. Launch the app and wait out cold-start splash timeouts.
3. Drive interactions via fresh snapshots and `fill @ref --text-stdin`, using full kill + relaunch for restarts.
4. Audit captured media for secrets, close via `device_close`, and delete temporary devices (or ask first).
