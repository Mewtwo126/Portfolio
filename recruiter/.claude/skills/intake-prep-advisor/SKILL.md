---
name: intake-prep-advisor
description: Prepare for hiring manager intake meetings using a consulting-first approach. Use when the user says "prep me for intake," "I have an intake meeting," "new client kickoff," "meeting with the hiring manager," "how should I approach this intake," "what questions should I ask," or provides market intel output from the Talent Intel Hub and wants to build a consulting strategy around it. Also trigger when the user mentions a new role assignment, a new client engagement, or asks how to position themselves in a first meeting with a hiring manager.
---

# Intake Prep Advisor

## Overview

This skill builds a **conversation guide** Aston can follow live in a hiring
manager (HM) intake meeting. It is not a category-sorted question bank. The
output follows the arc an intake actually moves through, prioritizes the
questions that matter most for this specific search, and tunes itself to how
established the client relationship is.

**Consulting-first means:** lead with market data and an informed point of
view, reframe unrealistic expectations, and guide the HM toward what the market
supports, all while building partnership and trust. How hard you lean on the
reframe depends on the relationship dial (see Step 1).

## When to use

- A new role is assigned
- An intake meeting with a hiring manager is scheduled
- Market intel is available and needs to become a meeting strategy
- Aston wants to position himself as a consultative partner

## Two things govern every run

Before building anything, settle these two. They reshape the whole document.

### A. The relationship dial (set first)

Place the client on the dial: **cold → established → trusted**. Infer it from
`{Client}/CLAUDE.md` and memory, **state the guess, and let Aston correct it**
before building. The dial changes posture, reframe softness, phase weight, and
what you skip:

| Dial            | Posture                                                                  | Reframes                          | Phase weight                              | What you skip                                                          |
| --------------- | ------------------------------------------------------------------------ | --------------------------------- | ----------------------------------------- | --------------------------------------------------------------------- |
| **Cold**        | Build credibility, explain how you work, earn the right to challenge     | Soft, data-led, framed as options | Heavy Frame & context                     | Skip nothing. Ask the full diagnostic.                                |
| **Established** | Skip rapport, partner directly                                           | Direct                            | Balanced                                  | Skip basic relationship-setting.                                      |
| **Trusted**     | Lead with hard truths, assume buy-in, challenge openly                   | Blunt, lead with the gap          | Compress Frame, more time on Reality      | Skip basic diagnostics you already know the answer to.               |

### B. Market intel branch (ask up front)

Ask whether research exists for this role before building.

- **With intel → full reframe mode.** Score the search risk, bake reframes into
  the Market reality phase, lead ask-first questions off the biggest risks.
- **Without intel → diagnostic-heavy mode.** Lean on the Diagnose phase to pull
  the HM's internal reality, and flag every assumption to confirm once research
  lands. Do not fabricate market numbers.

## The conversation arc

Questions live inside the phase where you would actually ask them, in order. The
five phases:

1. **Frame & context** — why now, what changed, what a win means to the HM.
2. **Diagnose the role** — success criteria, year-one outcomes, must-haves vs.
   trainable, team and reporting lines.
3. **Market reality + reframe** — comp, scarcity, competitor pressure, and the
   expectation gaps they expose.
4. **Sell & positioning** — why candidates say yes, why people stay, the story.
5. **Process & alignment** — decision-makers, interview loop, speed, start date,
   next steps.

The full per-phase question library lives in
`intake-prep-advisor-library.md`. Pull from it and tailor. Do not dump it.

## Prioritization rule

Inside each phase, mark every question **Ask-first** or **If-time**.

**Ask-first** = the question *both* attacks the biggest search risk *and* can
only be answered by the HM. If research already answers it, demote it to
If-time or cut it. This is the test that keeps the guide sharp instead of
exhaustive.

## Workflow

1. **Set the dial.** Read `{Client}/CLAUDE.md` + memory, state the inferred
   relationship, let Aston confirm or adjust.
2. **Branch on intel.** Ask if research exists. Pick full-reframe or
   diagnostic-heavy mode.
3. **Score the search risk** (full-reframe mode): comp gap, talent scarcity,
   unrealistic must-haves, geographic constraints, anything in the JD that makes
   the search harder. This ranking drives Ask-first.
4. **Build the guide** along the five-phase arc, questions prioritized inline,
   reframes formatted as data + gap + one sample line (see below), all tuned to
   the dial.
5. **Build the one-page cheat sheet:** top Ask-first questions plus the key data
   points to land in the room.
6. **Voice gate and save.** Run the pre-output gate, then save to
   `{Client}/{Position}/` as markdown.

## Reframe format

Every reframe on the page is three parts, never a verbatim script:

- **Data:** the market point.
- **Gap:** the HM expectation it exposes.
- **Sample line:** one phrasing Aston can adapt live, calibrated to the dial.

## Output

Two parts, saved as `.md` in `{Client}/{Position}/`. The full structure for both
lives in `intake-prep-advisor-library.md`:

1. **Flowing guide** — follows the arc, questions prioritized inline, reframes in
   the three-part format.
2. **One-page cheat sheet** — top Ask-first questions and the key data points to
   land.

## Voice and tone

All output follows Aston's voice rules in `anti_word_guide.md`. Run the
pre-output gate before delivering. Tone also shifts with the dial: warmer and
more explanatory when cold, blunter when trusted.

## Notes

- This produces a guide to follow, not a script to read verbatim.
- Without market intel, never invent numbers. Diagnose and flag.

<system-reminder>Skill instructions may be relevant. If you you load any SKILL, adhere to it. If not, ignore.</system-reminder>
