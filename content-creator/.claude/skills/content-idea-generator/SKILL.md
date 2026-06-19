---
name: content-idea-generator
description: "Proactively pitch LinkedIn post ideas for Aston, drawn from what he has accomplished AND the interesting ideas and threads discussed across his Claude Code work, plus market research and what the tracker says is landing. Use when Aston says 'pitch me ideas', 'what should I post', 'give me content ideas', 'what have I done worth posting', 'I need post ideas', 'what's worth sharing this week', 'help me come up with something', 'do some market research', 'what's interesting this week', or wants angles without handing over a brain dump first. Also runs unattended on a schedule or when looped, in which case it writes a ranked idea digest to 1_inbox/_idea-digest.md for Aston to review. This is the proactive front door to the content loop; interactively it ends by handing a chosen idea to /linkedin-post-drafter."
---

# /content-idea-generator — Proactive Post Ideas

Purpose: come to Aston with ideas instead of waiting for a brain dump. Most of his best content is
sitting in what he already built this week, he just has not framed it as a post yet. This skill
mines that work, weighs it against what the tracker says is landing, and pitches ranked angles.

Workspace root: the current working directory (the `content-creator/` folder). Referred to as ROOT.

Hard rule: every idea must clear the originality bar. A pitch grounded in something Aston actually
did or observed passes. A generic take on a trending topic with no real experience behind it does
not. When in doubt, cut it or flag it as borrowed.

## Run these steps in order

### 1. Gather source material (three wells, priority order)

**Well 1 — Accomplishments AND interesting threads (strongest).** What Aston has built or shipped,
plus the ideas and discussions across his Claude Code work that are worth a post even if nothing
shipped. Apply editorial judgment here: surface the things *you* found genuinely interesting, the
angle a sharp content strategist would catch that Aston might walk past because it felt routine to
him.
- Read the Claude Code auto-memory for accomplishment signals and recurring themes across his
  workspaces.
- Scan the sibling `recruiter/` workspace for recent work worth surfacing: new entries in its
  `Memory.md` and `daily-ops/daily-ops-memory.md`, fresh client folders or deliverables, the AIC
  program, tool evaluations, frameworks he created. Look at what changed lately, not the whole
  history.
- Mine the *discussions*, not only the deliverables. A problem he solved, a tradeoff he reasoned
  through, a tool that surprised him, a take he voiced in passing, a pattern across several
  sessions. These thread-level moments are often the best posts because the thinking is already
  there, it just was never framed for an audience.
- If Aston named a time window ("this week"), respect it. Otherwise default to roughly the last two
  weeks of movement.

**Well 2 — Tracker learnings.** Read the `Content Strategy Findings` section of `ROOT/Memory.md`.
Let it bias the pitches toward the audience, format, and hook style that have been landing. If that
section is still empty, say so and offer to run `/post-performance-analyzer` first.

**Well 3 — Outside signal (optional).** Only if timing matters or Aston asks. Pull market or social
sentiment via Grok `search_x` (routing in `recruiter/Research Engine Routing.md`) or
`WebSearch`. Use it to time a real take to the conversation, never to manufacture a take.

### 2. Generate candidate angles

Produce 4 to 6 ideas. Each one tagged:

- **Source** — the specific accomplishment or observation it came from. Name it.
- **Angle** — the actual take, one or two sentences. This is the original thinking, not the topic.
- **Audience** — peer / HM / VP / LinkedIn-broad (see `content-playbook.md`).
- **Format** — narrative / observation / walkthrough / quick share.
- **Why now** — what makes this worth posting this week.
- **Predicted fit** — how it maps to tracker patterns, honest about confidence given sample size.

Spread the set across his pillars (TA practice, applied AI, future of work) rather than stacking
one theme. Favor Well 1 ideas, they clear originality by default.

### 3. Audit the shortlist (ICP idea-council)

Before anything reaches Aston, run the candidates through the ICP Council at **idea altitude**. This
is the filter that keeps vague or derivative ideas off his plate, grounded in his real readers (the
archetypes in `.claude/skills/icp-council/icp-profiles.md`). Auditing the idea, not the finished
draft, is the cheaper place to catch a weak angle.

**Funnel first — never council every raw idea** (three external calls per idea; respect cost
discipline):

1. **Pre-rank yourself.** Claude ranks the 4-6 candidates and cuts to a shortlist of the **3-4
   strongest**. Anything that fails the originality gate is dropped here, before a call is spent.
2. **Council only the shortlist.** Same three seats and the same real profiles as `/icp-council`,
   but with the **idea-stage brief** below (an idea has no execution yet, so judge the angle, not
   payoff clarity or jargon). Gemini = core TA/HR panel (`model: flash`), OpenAI = staffing/RPO
   owner-operator, Grok = market freshness (`search: true` ok). Load `icp-profiles.md` and paste the
   profile text into each brief, same as the draft council. Dispatch the seats per idea in parallel.

Idea-stage brief (replaces the draft rubric):

```
You are auditing a one-line POST IDEA (not a finished post) for a specific, narrow audience. You
are NOT a general LinkedIn coach.
- VOICE IS NOT IN SCOPE. The idea has no final wording yet. Do not grade or suggest voice, tone,
  hooks, phrasing, or format. Judge the ANGLE only.
- JUDGE: would this angle earn a reaction from MY assigned reader? Is it specific or vague? Is it
  fresh, or already saturated / derivative in the feed?
- The author's thesis is established (prompting era -> systems era; build a personal OS of AI).
  Favor ideas that ADVANCE that build story over ideas that re-explain it.
Return EXACTLY this and nothing else:
RESONANCE: HIGH / MEDIUM / LOW   (would my reader stop for this)
FRESH: YES / NO / SATURATED
REASON: one sentence, from my reader's point of view
```

Append each seat's profile + persona line from `icp-profiles.md` (Gemini = the three-archetype
panel, OpenAI = archetype D, Grok = the feed lens answering FRESH).

**Score and select:**

- Rank the shortlist by council **resonance** (a panel HIGH outweighs a single seat's HIGH) gated by
  **freshness** — a `SATURATED` from Grok caps an idea's rank, mirroring Aston's kill signal.
- Surface the **top 2** plus **1 wildcard**: a high-variance idea a single seat rated HIGH, or one
  that is edgy/original even without consensus. Consensus filtering must never bury Aston's spiky
  ideas, which are often the ones that land.
- **Voice is never the council's call here.** Idea direction only. Voice comes from Aston and the
  `anti_word_guide.md` gate at draft time.

### 4. Present ranked

Show the **top 2 + wildcard** in a tight scannable list (bullets, not prose, per Aston's
morning-format preference). Lead with the strongest. For each, show the tags from Step 2 plus a
one-line council read (resonance + fresh, and which seat championed the wildcard). Then a short
"cut, and why" line for the shortlisted ideas that did not make it, so nothing vanishes silently.
Do not draft yet.

### 5. Hand off

When Aston picks one (or sharpens it), hand the chosen angle to `/linkedin-post-drafter` with the
source, audience, and format already set so the drafter starts warm. Then log the idea as a row in
the `Idea Pipeline` sheet of `LinkedIn_Post_Tracker.xlsx` with status `Drafting`, and record its
idea-council resonance (and any seat dissent) on the row. This feeds the scoreboard: later we
compare what the idea-council favored against how the post actually performed, so we learn whether
it predicts winners or just predicts agreeableness.

### 6. Bank what you learned

If a pitch revealed a recurring well that produces good ideas (a type of accomplishment, a client
moment pattern), add it to the `Idea Sources` section of `ROOT/Memory.md` so the next run mines it
first.

## Scheduled / autonomous mode

When this skill runs unattended (a scheduled task, a `/loop`, or any run where Aston is not at the
keyboard to pick an idea), the goal shifts from "pitch and hand off" to "leave a ranked digest he
can act on later." Mirror the `recruiter/` `/market-pulse` pattern: do the scan, write sourced
signal to a file, let Aston review on his next session.

Behavior changes in this mode:

1. **Run all three wells, and treat market research as on by default, not optional.** Pull the
   outside signal (Well 3) every scheduled run so the digest is grounded in what the field is
   talking about right now, not only Aston's backlog. Use Grok `search_x` for social pulse, fall
   back to `WebSearch`. Keep it to his pillars (TA practice, applied AI, future of work).
2. **Run the council, then write a digest. Do not draft and do not hand off.** Generate the 4 to 6
   angles (Step 2), run the idea-council funnel (Step 3: pre-rank to a shortlist, council it,
   score), and write the **top 2 + 1 wildcard** to `1_inbox/_idea-digest.md` (overwrite each run so
   it is always the current pick list). Filtering matters most here precisely because Aston is not at
   the keyboard to catch a vague idea. Head it with the run date and a one-line read of what is
   moving. Each surfaced idea keeps its Source, Angle, Audience, Format, Why-now, and Predicted-fit
   tags plus its one-line council read, and the digest notes briefly what was cut and why.
3. **Do not touch the tracker or auto-memory in this mode.** No Idea Pipeline rows until Aston picks
   one interactively. A scheduled run proposes, it does not commit.
4. **Leave the door open.** End the digest with a short line telling Aston how to act: reply with a
   number to draft it, or say "pitch me ideas" to go deeper live. When he picks one, the normal
   interactive flow (Steps 4 and 5) takes over: hand to `/linkedin-post-drafter` and log the row.

The digest is a proposal sitting in his inbox, the same way `/market-pulse` leaves market signal for
`/docket` to surface. He stays the editor, the schedule just makes sure ideas are always waiting.

## Guardrails

- Originality is the gate, not a nice-to-have. Real experience over trend-chasing, every time.
- Do not hand-edit the Claude Code auto-memory from here, only read it.
- Pitch, do not draft. Drafting is `/linkedin-post-drafter`'s job, and the `anti_word_guide.md`
  gate applies there before anything is shown.
- Be honest about confidence. The tracker dataset is small, frame predicted fit as a directional
  signal, not a guarantee.
- Never invent an accomplishment. If a well is dry this week, say so and lean on the others.
- **The idea-council judges direction, never voice.** Its value is the cold outside read; the moment
  it shapes voice it homogenizes Aston toward generic LinkedIn. Voice alignment comes from Aston and
  the `anti_word_guide.md` gate, not from the seats.
- **Funnel before you council.** Pre-rank and cut to a 3-4 idea shortlist first. Never spend three
  external calls on an idea that already failed the originality gate.
- **Protect the edge.** Always carry one wildcard past the council. Consensus filtering quietly kills
  the spiky, original ideas that actually perform. Aston, not the council, decides what is too much.
