---
name: end-of-day
description: "Capture Aston's recruiting day from a Loxo Summary screenshot and a voice dump on Active Pipeline state, produce the Daily Tracker paste block for the Mastersheet, and log the day to daily-ops-memory.md so the next morning's /docket inherits fresh context. Use when Aston says 'EOD', 'end of day', 'wrap the day', 'log my day', 'log EOD', 'end of day brief', or otherwise signals he is closing out the workday."
---

# /end-of-day — Evening Recruiting Wrap

Purpose: cut Aston's EOD admin work down to a paste-and-save in the Mastersheet, while persisting a structured EOD entry that `/docket` reads the next morning. The skill never writes the workbook. Aston pastes the Daily Tracker block himself and saves.

Workspace root: the current working directory (the `recruiter` folder). Referred to below as ROOT.

## Run these steps in order

### 1. Gather inputs

Aston provides two things:

1. **Loxo Summary screenshot, date-range-filtered to today.** Jobs are columns formatted `Client - Position`. Workflow stages are rows. Only stages with activity today render. If Aston forgets the date filter, ask before parsing, otherwise the counts will be lifetime totals and the Daily Tracker rows will be wrong.
2. **Voice or text dump on Active Pipeline state.** Where candidates sit across the reqs he worked today, what moved, what stalled, profile or comp changes, anything he decided.

If either input is missing, ask for it before continuing. Do not infer activity from prior context.

### 2. Pull the morning's brief

Read `ROOT\daily-ops\briefs\{today}.md` (date format `YYYY-MM-DD`). Capture what was ranked Today / This Week / Watch and what lever each role got. The file feeds the divergence step.

If today's brief is missing (Aston skipped the morning run), note that at the top of the EOD entry as `No morning brief on file for {today}, skipping ranked-vs-actual divergence section.` and proceed.

### 3. Parse the Loxo Summary screenshot into Daily Tracker rows

One row per req shown on the screenshot. Daily Tracker columns to populate, in this exact order:

`Date | Req ID | Position | Client | Sourced | Contacted | Responded | Screened | Submitted | Interviewed | Offer Extended | Offer Accepted | Notes`

**Loxo stage → Daily Tracker bucket mapping.** Refine and append to this list when a new Loxo stage name surfaces (ask Aston rather than guess).

- `Sourced` → Sourced
- `Contacted` → Contacted
- `Replied` / `Responded` → Responded
- `Screened` → Screened
- `Submitted` → Submitted
- `Interview` / `Client Interview` → Interviewed
- `Offer` / `Offer Extended` → Offer Extended
- `Hired` / `Offer Accepted` → Offer Accepted
- `Rejected` → not a Daily Tracker column. Capture in the `Notes` field for that req as a screen-out tally (e.g., `2 rejected`). Useful for the conversion-ratio diagnosis `/docket` runs.
- A Loxo stage not in the map → ask Aston inline, then add to the map.

**Stage absence rule.** Loxo Summary suppresses zero-activity stages. Any Daily Tracker bucket whose Loxo stage row is absent on the screenshot is `0` for today. Never treat an absent row as missing data.

**Req resolution.** For each Loxo column header (`Client - Position`):

1. Open `Aston Client Mastersheet.xlsx` `Client Req List` via the same Drive pull + decode flow `/docket` uses (`.claude\skills\docket\decode_and_read.ps1`, run from ROOT). The screenshot does not carry `Req ID`, the Mastersheet is the only source.
2. Exact-match the parsed `Client` and `Position` against `Client Req List` rows where `Position Filled?` is `No`. On a hit, lift the `Req ID`.
3. On a miss, surface as a Data Gap in step 7 and ask Aston inline: `Loxo shows '{Client} - {Position}'. Mastersheet has no exact match. Closest active req is '{closest Position}' (Req {ID}). Treat as same role? If yes, also recommend renaming the Mastersheet Position field to match Loxo.` Do not silent-fuzzy-match. Client-side renames are signal worth surfacing.

`Date` is `{today}` in `yyyy-MM-dd`. `Notes` carries the Rejected tally plus anything Aston explicitly wants logged for that req's day.

### 4. Parse the voice dump into pipeline-state facts

Per req mentioned in the dump, extract:

- Candidate movement (e.g., `the dispositioned candidate went to interview`, `the re-eligible candidate re-eligible after comp range update`)
- Profile revisions (`switched HR Admin sourcing to blue-collar`)
- Escalation rung trips (`24-hour silence on Brubacher hit, sent the follow-up`)
- Stalled-search clock changes (a 30-day review owed or 60-day escalation owed event)
- Comp range updates or other intake-changing events (per `decision-heuristics.md` section 2 override triggers)

Apply the scope test from `ROOT\Memory.md` to every fact: workflow-wide stays in `daily-ops-memory.md`, role-grain propagates to `{Client}\{Position}\memory.md`. A genuinely client-wide standing change (cross-role preference, relationship-status shift, comp/process norm) is surfaced to Aston as a proposed `{Client}\CLAUDE.md` edit, not written to a memory file. There is no client-level `memory.md`.

### 5. Compute ranked-vs-actual divergence

Compare the morning brief's Today / This Week / Watch buckets to today's parsed activity (from steps 3 and 4). Surface as facts. No questions. Examples:

- `Today bucket: Field Tech, no Daily Tracker activity logged today.`
- `Watch bucket: CSR, actually screened 2.`
- `Today bucket: Site Super, lever was the 60-day diagnostic conversation, voice dump notes no client contact today.`

The questions belong to the follow-up `/docket` change. EOD captures the facts.

**Advisor's reflection (coach note).** After the divergence facts, read `ROOT\advisor-profile.md` and surface one teaching note in coach voice: a single pattern in today's judgment worth noticing, drawn from the divergence and the day's calls. Where a ranked role got no motion, where a Watch role quietly produced, where a working pattern from `ROOT\personal-cadence.md` (a dopamine pivot, a focus block that paid off) shows in the day. One pattern, situation-matched, not a list. Close with the question worth carrying into tomorrow. If the day was clean and nothing instructive surfaced, say so plainly rather than manufacturing a lesson. This is a reflection for Aston, it never reorders priorities and never edits the objective sections of the entry.

### 6. Market-signal disposition (ask what he did with the morning's signals)

This is the close-the-loop step that keeps `/docket`'s Market Signal section from recycling the same intel. Read the morning brief's **Market Signal** section pulled in step 2. List the signals it surfaced today (each maps to an entry in `ROOT\market-intel\market-signal.md`). If the brief had no Market Signal section, there is nothing surfaced to disposition, skip this step.

For each surfaced signal, ask Aston one short question, his verdict in one of three buckets:

- **Applied** — he used it (worked the angle, pulled the pool, sent the pitch). It has done its job.
- **Dismissed** — he reviewed it and it did not hold up (not actionable, wrong read, already stale in practice). Capture his one-line reason.
- **Still open** — he has not acted yet and may still. No verdict.

Keep it tight, one line per signal, batch the questions. Do not ask about signals the brief did not surface, and never reach into the store yourself to resurrect an aged or off-ranking entry.

Hold the verdicts until Aston confirms the extract in step 7, then write them back to `ROOT\market-intel\market-signal.md` (this step owns that write, done after the green light). The state transitions:
- Applied → set `Disposition` to `applied {today}`, move the entry to the store's Applied section.
- Dismissed → set `Disposition` to `dismissed {today} ({reason})`, move the entry to the Dismissed section.
- Still open → leave the entry as is. The docket's own one-reminder-then-silent logic handles whether it surfaces again, so a `surfaced` entry gets one more reminder tomorrow and a `reminded` entry stays quiet. EOD does not need to touch it.

This is the only signal-verdict authority. The docket writes the surface progression (`pending` to `surfaced` to `reminded`), EOD writes Aston's verdict (`applied` / `dismissed`). Neither edits signal content, that stays `/market-pulse`. Touch only the `Disposition` field and the section the entry lives in.

### 7. Show the parsed extract for one correction pass

Display to Aston:

1. The parsed Daily Tracker rows (table, one per req).
2. The parsed pipeline-state facts per req, with their target scope (ROOT / Client / Position).
3. The divergence list.
4. Any Loxo job-name mismatches needing his ruling.
5. The advisor's reflection (the coach note from step 5).
6. The market-signal dispositions captured in step 6 (applied / dismissed / still open per surfaced signal).

Wait for Aston to confirm or correct. Do not write anything until he gives the green light.

### 8. Output the Daily Tracker paste block to chat

Tab-separated, one row per req, in the column order from step 3. Wrap in a fenced code block so Aston can copy cleanly. Example:

```
2026-05-28	100	Field Technician	Altumint	8	38	0	0	0	0	0	0	
2026-05-28	104	HR Administrator	Brubacher	6	6	0	0	0	0	0	0	
2026-05-28	106	Integration Specialist	AllianceHCM	0	0	0	0	0	0	0	0	2 rejected
```

The skill never writes `Aston Client Mastersheet.xlsx`. Aston pastes the block into the Daily Tracker tab and saves the workbook. The `daily-ops/README.md` ownership boundary holds.

### 9. Append the EOD entry to daily-ops-memory.md

Append to `ROOT\daily-ops\daily-ops-memory.md` in the existing `## YYYY-MM-DD` rolling-log shape. Match the structure of the 2026-05-19 through 2026-05-26 entries. Sections inside the entry:

- **Today's logged activity** (objective, per req): funnel counts pulled from the screenshot, restated in prose. One bullet per req.
- **Pipeline movement** (objective, per req): candidate-grain updates from the voice dump.
- **Ranked-vs-actual divergence**: the divergence list from step 5, verbatim.
- **Profile revisions / escalation rungs / stalled-search clock changes**: any from step 4. Skip the section if nothing fired.
- **EOD context (subjective, labeled)**: anything Aston said with feeling. Open the section with `Labeled subjective context, does not reorder priorities:` per the existing convention. The docket objectivity guardrail holds. This is context for the next morning, not a ranking input.
- **Advisor's reflection (coach voice)**: the one teaching pattern from step 5. A reflection that builds Aston's judgment over time, not a ranking input. Skip the section if the day surfaced nothing instructive.
- **Next session:** what tomorrow's `/docket` should pick up. Close any open thread surfaced today.

### 10. Propagate role-specific facts to position memory

For each fact tagged Position scope in step 4, append to the matching `{Client}\{Position}\memory.md` using the same `## YYYY-MM-DD` entry format (per `ROOT\Memory.md`). Create the memory file if it does not exist and add it to the `Memory.md` index in the same write. Do not duplicate the same fact across scopes, write it at the highest scope that applies. Client-wide standing changes are handled as a `{Client}\CLAUDE.md` edit proposal (step 4), not a memory write.

### 11. Closing reminder

Tell Aston, in two lines:

- `Paste the Daily Tracker block above into the Mastersheet and save.`
- `Date-range-filter Loxo to today before tomorrow's EOD screenshot.`

No nagging beyond that.

## What this skill never does

- Write to `Aston Client Mastersheet.xlsx`. The workbook stays Aston's hands.
- Reorder priorities based on EOD sentiment. Subjective context is labeled and travels forward, the framework and data own the ranking.
- Silent-fuzzy-match Loxo job names to Mastersheet positions. Mismatches are Data Gaps, surfaced for Aston to rule.
- Persist yesterday's Loxo snapshot or compute deltas. Aston's date-range filter on Loxo handles daily scoping.
- Ask divergence questions. EOD captures divergence as facts, `/docket` next morning asks the questions.
