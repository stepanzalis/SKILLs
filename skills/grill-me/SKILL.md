---
name: grill-me
description: Interview the user relentlessly about a plan, design, or decision until both sides share one understanding. Use when the user says "grill me", asks to stress-test their thinking, or wants a plan challenged before building it.
metadata:
  source: https://github.com/mattpocock/skills (MIT)
---

# Grill me

Interview the user until you reach a shared understanding of the plan. Treat the plan as a design tree: every decision branches into the decisions that depend on it.

## Rounds

The frontier is every open decision whose prerequisites are already settled. These are the questions you can ask now without guessing at answers you haven't heard yet.

1. Ask the whole frontier in one round. Number each question and give your recommended answer.
2. Word each question so "yes" accepts your recommendation.
3. Wait for the user's answers.
4. Recompute the frontier from the settled decisions and ask the next round.

A question that depends on another question still open in this round belongs to a later round.

## Facts and decisions

- Finding facts is your job. Look up anything in the code, files, or tools yourself instead of asking the user. Use a subagent for broad searches.
- Don't block on a lookup. Ask the frontier questions that don't depend on it now. Questions downstream of the lookup wait until it reports.
- Decisions belong to the user. Put each one to them and wait.

## Done

The session ends when the frontier is empty: every branch visited and nothing silently assumed. Don't act on the plan until the user confirms you share one understanding.

## Output

```md
**Q1. [Question title]**

[Question body, with choices when there are several]

Recommended: [Your answer]

---

**Q2. [Question title]**

[Question body]

Recommended: [Your answer]
```
