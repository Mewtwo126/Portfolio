---
name: icp-council
description: "Audit a near-final LinkedIn draft for fit with Aston's real ICP using a three-model council (Grok, Gemini, OpenAI), with Claude as chairman and voice guardian. Use as the final audit step inside the LinkedIn drafting flow once a draft is candidate-final, or when Aston explicitly says 'run the council', 'audit this draft', 'what would the council say', or 'pressure-test this post'. The council judges DIRECTION FIT for senior TA/HR readers and a founder reading over their shoulder; it never rewrites and never grades voice. Not for post-analysis or non-LinkedIn work."
---

# /icp-council — Multi-model ICP audit of a LinkedIn draft

Purpose: before a candidate-final draft reaches Aston, get a cold fresh-reader verdict on whether
the *direction* lands with his real audience. Inspired by Karpathy's `llm-council`: three external
models each judge independently, Claude (chairman) tallies and adjudicates. The council is a smoke
detector, Aston is the fire chief. It does not rewrite, and it never overrides his judgment.

Workspace root: the `content-creator/` folder. Referred to as ROOT.

## When it runs

- **At the front end, during initial idea selection** — the idea-council funnel inside
  `/content-idea-generator` (idea altitude). This is where the council's input belongs (Aston,
  2026-06-13): a cold outside read sharpens which IDEA to pursue.
- On Aston's **explicit request only** ("run the council", "audit this", "what would the council say",
  "pressure-test this").
- **NOT as an automatic draft-stage gate.** Once Aston and Claude agree on a direction, drafting and
  revisions stay in-house, between them. Do not run the council on near-final drafts by default.
  Rationale (from how the 2026-06-13 talent-engineer post went): at draft stage the council pulls an
  agreed, intentionally-shaped post back toward generic consensus ("add your build / name the tool"),
  the exact homogenization this skill warns against. The front end is the cheap, correct place for the
  outside read.
- A council pass costs three external API calls. Do not spend them on interim edits.

## The seats

Three external seats vote on **direction**. Claude is chairman + voice guardian and does **not** cast
a direction vote.

| Seat / ICP lens | Model | MCP tool |
| --- | --- | --- |
| **Core TA/HR panel** (the 42%: three real-grounded archetypes A/B/C in `icp-profiles.md`) | Gemini | `mcp__gemini__gemini-query`, `model: flash` (the `pro` alias points to a retired model and 404s) |
| **Staffing/RPO owner-operator over the shoulder** (secondary; archetype D in `icp-profiles.md`) | OpenAI | `mcp__openai__ask` (system_prompt = brief, temperature 0.3) |
| **Market freshness / originality** (is the angle saturated or derivative — Aston's kill signal) | Grok | `mcp__grok__ask` (may set `search: true` to check saturation) |
| **Voice & execution guardian + Chairman** | Claude (in-session) | runs the `anti_word_guide.md` gate, never a direction vote |

The reader seats (Gemini, OpenAI) are grounded in real readers via `icp-profiles.md` in this skill
folder. Load it during brief assembly (Step 1). Grok takes no persona.

If a model exposes its single-shot tool under a different name than listed, use whatever ask/query
tool that server provides. Dispatch the three seats **in parallel** (one message, three tool calls).

**Why external models:** they are valuable *because they do not know Aston's voice* — they read the
draft cold, the way a stranger in the feed would. That is the judgment Claude cannot give. Voice
judgment stays in-house, with the ruleset.

## Run these steps in order

### 1. Assemble the council brief

Build one shared brief, then append the per-seat persona line. Send it as the `system_prompt`
(OpenAI) / leading instruction (Grok, Gemini). The brief is what stops the models defaulting to
generic LinkedIn advice — keep every clause.

```
You are auditing a LinkedIn post for a specific, narrow audience. You are NOT a general
LinkedIn coach. Hard rules:
- AUDIENCE: senior Talent Acquisition / HR leaders at HR-tech and staffing firms (the core
  reader), plus a staffing/RPO owner-operator reading over their shoulder (secondary). This is a niche,
  expert audience. "Too insider for recruiters" is a FEATURE, not a problem.
- VOICE IS FIXED AND NOT YOURS TO GRADE. Do not suggest hooks, calls-to-action, emojis, hashtags,
  "broaden the audience", shortening for virality, or any style/tone change. Ignore writing style
  entirely. If your instinct is a generic LinkedIn best-practice tip, suppress it.
- JUDGE ONE THING: does the post's DIRECTION/ANGLE land with MY assigned reader? Specifically:
  is the recruiting or systems payoff clear and leading? Is jargon translated to why-it-matters?
  Is the angle fresh, or derivative/already-saturated?
- The author's thesis is established (prompting era -> systems era; build a personal OS of AI).
  Posts should ADVANCE that build story, not re-explain the thesis.

Return EXACTLY this structure and nothing else:
VERDICT: ENDORSE or BLOCK   (BLOCK only if the DIRECTION will not land with my reader)
REASON: one sentence, from my reader's point of view
FLAGS: up to 3 short advisory notes (optional, direction-level only; omit if none)
```

**Load `icp-profiles.md` (this skill folder) and append the seat's profile to its brief.** This is
what grounds each seat in a real reader instead of a generic persona. Paste the profile text itself,
not a pointer (the external models cannot read the file).
- Gemini (core panel): paste the three TA/HR archetypes (A, B, C) verbatim, then append —
  `YOUR READERS: the three archetypes above, the real senior TA/HR audience. BLOCK if the direction
  would fail to land with at least two of the three.`
- OpenAI (secondary): paste archetype D verbatim, then append —
  `YOUR READER: the staffing/RPO owner-operator above, reading for business leverage and client value.`
- Grok: no persona. `YOUR LENS: the LinkedIn/X feed for this audience right now. Is this angle fresh,
  or has the feed already saturated it? You may search to check.`

Then append context the models need:
- **The spine** (one line, from `content-playbook.md`): the prompting→systems / build-your-personal-OS throughline.
- **Series context:** the titles of the last 3–5 posts in `ROOT/3_published/` (filenames carry date + topic), so a seat can flag a repeat.
- **The draft** itself, in full.

### 2. Dispatch the three seats in parallel

Call all three MCP tools in one message. Use a low temperature where supported (0.3) for consistent
judgment. For Grok's seat, `search: true` is allowed so it can check saturation.

### 3. Check quorum, then tally (chairman)

Count how many external seats **returned a usable verdict** (reachable).

- **Quorum met (≥2 reachable):** tally BLOCK votes.
  - **0 blocks → SHIP.** Present the draft to Aston. Flags are optional sharpenings.
  - **Exactly 1 block (lone dissent) → SHIP**, and file that dissent (Step 5). Do not act on it.
  - **2 or 3 blocks (majority) → BLOCKED.** Do not show the draft as final. Chairman synthesizes the
    blocking seats' reasons into a short consensus read plus 2–3 concrete re-angle options, and
    brings that to Aston. The decision is Aston's, not the council's.
- **Quorum NOT met (<2 reachable, e.g. a model is down):** run **advisory-only**. Report whatever
  feedback came back, **cannot block**, and tell Aston plainly: "Council ran short-handed (N of 3
  seats reachable) — treat this as advisory, not a verdict." Never stall the draft on an outage.

### 4. Run the voice gate (independent, in-house)

Separately, Claude runs the `anti_word_guide.md` gate + the five drafting-discipline checks from
`CLAUDE.md`. A voice failure is its own blocker, independent of the direction vote. The external
seats never touch this.

### 5. Record the outcome

- **Lone dissents** → append one line to `ROOT/1_inbox/_council-divergences.md`: date, post slug,
  which seat dissented, its one-line reason. These are parked as future idea fodder, not acted on.
- **Tracker log** → in `LinkedIn_Post_Tracker.xlsx` (Idea Pipeline / Post Archive), record the
  `Council Verdict` (SHIP / BLOCKED / ADVISORY), the dissenting seat(s) if any, and whether Aston
  overrode. This is how the council earns trust: later we compare its verdicts against actual post
  performance. Auditing the auditor.

## Output to Aston (chairman's summary)

Keep it tight and scannable:
- One-line **verdict** (SHIP / BLOCKED / ADVISORY-ran-short).
- Per-seat: one line each (ENDORSE/BLOCK + reason).
- If SHIP with flags: the optional sharpenings, clearly marked optional.
- If BLOCKED: the consensus read + 2–3 re-angle options, then ask Aston how he wants to proceed.

## Guardrails

- **The council advises, Aston decides.** A majority block kicks the call to Aston with options; it
  is not an automatic kill.
- **Never let an external seat grade voice.** If a seat returns a hook/CTA/“broaden it” suggestion,
  drop it — the brief told it not to, and Claude's voice gate governs voice.
- **Never homogenize.** The risk of any council is pushing toward safe, generic, consensus writing.
  Protect the specificity and edge that make Aston's posts land.
- **Cost discipline.** Three external calls per pass. Run on candidate-final or on request, not on
  every interim draft. Token usage comes back on each call — surface it if Aston asks.
- When Aston overrides a block and the post does well, that disagreement is a voice learning worth
  banking in `ROOT/Memory.md`.
