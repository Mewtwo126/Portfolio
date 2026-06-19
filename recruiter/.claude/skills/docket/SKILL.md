---
name: docket
description: "Generate Aston's objective morning recruiting brief from the Client Mastersheet, the priority framework, and memory. Use when Aston says 'what's on the docket today', 'what do we have on the docket', 'morning brief', 'what do we have today', 'what's on deck', or starts the workday and wants priorities and a time-blocked plan. Workflow-wide across all clients."
---

# /docket — Morning Recruiting Brief

Purpose: when Aston starts the day, produce one objective, prioritized brief built from his daily recruiting data, the priority framework already documented in his root CLAUDE.md, and his memory files. Then write it to disk and log a tight memory entry.

Workspace root: the current working directory (the `recruiter` folder). Referred to below as ROOT.

## Run these steps in order

### 1. Read the Mastersheet (read-only)

The canonical `Aston Client Mastersheet.xlsx` lives on Aston's Google Drive. Pull it fresh every run:

1. **Find the file.** Call the Drive connector `search_files` with query `title contains 'Aston Client Mastersheet'`. Take the matching file's `id` and `modifiedTime` from the result.
2. **Download it.** Call `download_file_content` with that `id`. The workbook is large, so the connector saves the result to a tool-results `.txt` file and returns that path. Capture the path.
3. **Decode and read.** Run from ROOT (the workspace folder is the working directory, so the script path is relative and resolves on any machine, regardless of drive letter or user profile):

```
powershell -NoProfile -ExecutionPolicy Bypass -File ".claude\skills\docket\decode_and_read.ps1" -JsonPath "<tool-results path from step 2>" -DriveModified "<modifiedTime from step 1>"
```

`decode_and_read.ps1` base64-decodes the download into a local `.xlsx`, stamps it with the Drive save time so the staleness check stays honest, and hands off to `read_tracker.ps1`.

If the Drive pull fails (connector error, file not found), fall back to the local OneDrive copy:

```
powershell -NoProfile -ExecutionPolicy Bypass -File ".claude\skills\docket\read_tracker.ps1" -Path "C:\Users\AstonRankins\OneDrive - Cross X Platform\Desktop\AI_Recruiting\Aston Client Mastersheet.xlsx"
```

Open the brief with `Mastersheet pulled from the local OneDrive copy, Drive was unreachable. Data may be stale.` The OneDrive copy is a sync fork that can lag the Drive canonical, so treat it as a degraded source. The `-Path` above is machine-specific (this laptop's OneDrive profile), so on a different machine update it to that machine's local Mastersheet path before relying on the fallback. The script path stays relative and travels.

Either way the reader prints `FILE_LAST_SAVED`, `NOW`, then ONLY four whitelisted tabs, reading the workbook directly as an OpenXML zip (no Excel process, no lock):

- `Client Req List` — one row per requisition, the role-level state that drives A/B/C ranking. `Active Openings`, `Total Filled`, `Position Filled?`, `Days Open`, `In Submittal`, `In Interview` are Excel formulas sourced candidate-grain from the `Active Pipeline` tab by `Req ID`, so they arrive already computed. `Next Action Owner`, `Last Client Contact`, `Confidence` are hand-entered, one value per req. `Job Weight Tier` (value `I` / `II` / `III` / `IV`) is hand-entered once at intake and may be blank on older reqs. Resolve it by exact header text, never by a fixed column index. On the live sheet the columns currently end at `Notes`, so the tier is added as the next free column, but the skill keys on the header text so wherever Aston places it is fine. It tiers a req by recruiting motion for funnel segmentation and never reorders the A/B/C ranking. `Position Status` (value `active` / `on hold` / `gated` / `wind down` / `closed`) is hand-entered, one per req, also resolved by exact header text. It is the system of record for a role's engagement state and drives the position-status gate in the ranking (step 4 item 3). A blank value on an active req defaults to `active` and is flagged to Data Gaps.
- `Daily Tracker` — Aston's hand-entered daily funnel activity, one row per req per day, keyed by `Req ID`. Columns: `Date`, `Req ID`, `Position`, `Client`, then the funnel buckets `Sourced`, `Contacted`, `Responded`, `Screened`, `Submitted`, `Interviewed`, `Offer Extended`, `Offer Accepted`, and `Notes`. Drives the current week-to-date funnel and the next-day guidance. This is the only tab that refreshes daily. The `Notes` field is Aston's per-day free-text context. On a day a screen produced few or no submittals he records the screen-out split there, how many candidates he passed versus how many self-withdrew. Section 4 reads it to diagnose a weak Your Passing Rate. Aston maintains this column, so a given row's note may be blank.
- `Weekly Tracker` — funnel throughput logged one row per req per week, keyed by `Req ID`. Columns: `Week Ending`, `Req ID`, `Position`, `Client`, then the funnel buckets `Sourced`, `Contacted`, `Screened`, `Submitted`, `Interviewed`, `Offer Extended`, `Offer Accepted`, and `Notes`. No `Responded` column by design (it stays a Daily-only signal, Weekly structure is never changed by this skill). Drives the latest-completed-week recap.
- `Active Pipeline`- Outlines where candidates stand in the hiring process based on req ID they are tied to keyed by `Req ID`,  `Candidate`, `Stage`, `Exit Stage`, `Last Client Contact`, `Notes`. This tab is to remain up to date for you to have further context to making your priority recommendation. **A candidate appears on this tab only once they are being submitted to the client or are further along (`Stage` of `Submittal`, `Interview`, `Client Pass`, or `Placed`). Screened candidates who are not advanced never appear here.** A `Daily Tracker` screen count with no matching `Active Pipeline` row for that req means those candidates were dispositioned at the screen, by Aston or by the candidate themselves. That is the workflow working as designed, never flag it as missing data.

Every other tab in the workbook ('Contractor Book', Revenue Forecast) is deliberately not read and must never appear in a brief. Contractor, pay, bill, profit, and revenue figures are out of scope for an objective priority brief — this is the objectivity guardrail at the data layer.

Cells are emitted as `R{row} [{col}]{value}`. Mapped date columns arrive already normalized to `yyyy-MM-dd`: `Req Open Date`, `Intake Meeting Date`, `Last Client Contact` on `Client Req List`, `Date` on `Daily Tracker`, and `Week Ending` on `Weekly Tracker`. Any unusable cell (Excel error, a number that is not a plausible date) arrives as `BAD_VALUE:{raw}` — treat it as missing and flag it, never rank on it.

### 2. Staleness check

If the first non-timestamp line is `ERROR: mastersheet ...`, the file was unreadable (mid-sync, locked, or missing). Open the brief with `Mastersheet unreadable this run ({reason}). Ranking below is from memory only and is provisional.` and rank only from prior memory. Otherwise compare `FILE_LAST_SAVED` to `NOW`. The `Weekly Tracker` is logged once per week at end of week, so the recap is expected to refresh weekly, not daily. If the file was not saved since the prior week's end-of-week update, open the brief with `Mastersheet last saved {date}. Weekly recap may be incomplete.` Do not pretend a thin recap is a full one. A stale weekly recap does not stale the ranking: `In Submittal` and `In Interview` on `Client Req List` are event-driven, updated as candidates move, independent of the weekly tracker cadence, so A/B/C stays current even when the weekly recap is between updates. The `Daily Tracker` follows its own cadence, Aston logs it each working day. If no `Daily Tracker` row carries a `Date` inside the current Mon to Fri week, the week-to-date funnel and next-day guidance say `No daily activity logged for the current week yet` rather than reporting zeros as a real funnel. A stale `Daily Tracker` never stales the ranking, the two are independent.

### 3. Pull context

Read, in this order:
- `ROOT\CLAUDE.md` — the Role Priority Framework (Priority A/B/C), "What Counts as In Process", the Hiring Manager Escalation Ladder. This is the authoritative ranking logic. Do not invent your own.
- `ROOT\recruiting-playbook.md` — the **Job Weight Tier** section only: the per-tier sourcing-mix and conversion benchmarks the week-to-date funnel is judged against, plus the Tier-to-Complex/Standard crosswalk. This is the funnel-interpretation reference, it is not ranking logic and never changes the A/B/C order.
- `ROOT\Memory.md` — workflow-wide rules and the index of client/position memory files.
- For every client/position that appears in the tracker, the matching `ROOT\{Client}\{Position}\memory.md` if it exists. Client-wide context comes from `ROOT\{Client}\CLAUDE.md` (loaded via the session read order), not a client memory file.
- `ROOT\daily-ops\daily-ops-memory.md` — prior priority calls, the per-req role-state lines (used for profile-revision detection), and the last EOD context.
- `ROOT\advisor-profile.md` — the Strategic Advisor's brain (posture, stakes-to-style mapping, bias library). Read it so the Advisor's Read section (item 7) speaks in the advisor's voice. It is read for the advisor layer only and never feeds the ranking.
- `ROOT\market-intel\market-signal.md` — the external market-signal store written by `/market-pulse`, read for the Market Signal section (item 8). It is the docket's only outside input. Never run a research engine to refresh its content at brief time. The docket's one allowed write to this file is the `Disposition` field write-back in item 8 (advancing surfaced entries along the cache), nothing else. If the file is missing or its Entries section is empty, the Market Signal section is omitted (item 8).

### 4. Build the brief (structure depends on day of week)

Three sections form the daily spine: **Priority Ranking**, **Week-to-Date Conversion Ratios**, **Data Gaps**. These always render. Monday adds the **Latest Week's Recap** on top. Friday adds the **Weekly Tracker paste block** at the bottom. The **Market Signal** section (item 8) and the **Advisor's Read** (item 7) are **conditional layers below Data Gaps, each dropped entirely on a day it has nothing genuinely new to say.** Market Signal renders only when a not-yet-spent signal joins today's ranking. The Advisor's Read renders only when a genuinely new insight, question, or bias is in play. Neither reorders the ranking or changes the buckets, and when they have no fresh content they are omitted, not stubbed with a placeholder line. This is the anti-repetition rule: a brief that recycles the same signal or insight day after day trains Aston to skim, so silence is the correct output when there is nothing new. Nothing else renders, no escalation watch, no next-day guidance section, no week-to-date funnel block (its data feeds the Conversion Ratios diagnosis instead of getting its own dump).

Day-of-week is resolved from `NOW` printed by the helper script.

* **Monday:** items 1, 2, 3, 4, 5, 8, 7
* **Tuesday through Thursday:** items 1, 3, 4, 5, 8, 7
* **Friday:** items 1, 3, 4, 5, 8, 7, 6

Items 8 and 7 are conditional even where listed. Each self-omits on a day it has nothing new (see their own sections for the test). The order holds when they do render.

**US federal holiday Monday shift.** When `NOW` is a Tuesday AND the prior calendar day (Monday) was a US federal holiday observed nationally as a business closure, render the Tuesday brief as **items 1, 2, 3, 4, 5, 8, 7** (Monday's shape). The recap shifts forward because Aston did not work the original Monday slot, so Tuesday is the actual start of the workweek and is when the reflection belongs. The qualifying Mondays are: Martin Luther King Jr. Day (3rd Monday of January), Presidents' Day (3rd Monday of February), Memorial Day (last Monday of May), Labor Day (1st Monday of September), Columbus Day / Indigenous Peoples' Day (2nd Monday of October), and any of New Year's Day, Juneteenth, Independence Day, Veterans Day, or Christmas Day when their observed date falls on a Monday (federal observation rolls a Sunday-dated holiday to the following Monday). Open the brief with `Monday {holiday name} was a holiday, Last Week's Recap shifted into today.` so the shift is visible. The capacity guardrail, conversion-ratio block, and Data Gaps still render under their normal Tuesday rules, only the recap is added on top.

**Role display rule (applies to every section):** roles are referred to by `Position Title` plus `Client Name`, never by `Req ID`. Example: `Site Superintendent / Brubacher`, not `Req 103`. The Req ID is the internal join key only (used to reconcile `Daily Tracker`, `Weekly Tracker`, `Active Pipeline` rows against `Client Req List`) and stays out of the brief prose. Data Gaps may quote a Req ID when calling out a row-level data problem, that is the one exception.

1. **Header** — date, and the staleness flag if step 2 tripped it.

2. **Latest week's recap (Monday, or Tuesday after a holiday Monday, objective)** — funnel movement for the most recent `Week Ending` block on `Weekly Tracker`, joined to reqs by `Req ID` under the hood, displayed by title. Volume by stage, what advanced, what stalled. Numbers and stage changes only. No interpretation of mood here. **Weekly Tracker skeleton fallback:** when the most recent `Week Ending` block exists but the funnel-count columns are empty (Aston had not pasted Friday's roll-up by EOD Friday), roll the recap up from `Daily Tracker` rows whose `Date` falls inside that Mon to Fri week, and render the table from those sums. Open the section with `Rolled up from Daily Tracker, Weekly Tracker row skeleton was not filled in.` so the source is clear. Counts still drive the table, never fabricate stage changes the Daily Tracker does not support.

3. **Priority Ranking** — every active role in `Client Req List` (rows where `Position Filled?` is `No` and `Position Status` is not `closed`), bucketed into **Today / This Week / Watch**. The buckets replace the old A/B/C framework so the daily output actually differentiates instead of collapsing the book into one A pile.

   **Position-status gate (evaluate before bucketing).** A role's `Position Status` governs whether it can bucket Today at all, independent of its activity triggers. Read it live from the hand-entered `Position Status` column on `Client Req List` (resolve by exact header text like `Job Weight Tier`, never a fixed index). This column is the system of record for engagement state. Match the value case-insensitively and tolerant of spacing and hyphenation (`on hold` equals `on-hold`, `wind down` equals `wind-down`). The values:
   * `active` — fully greenlit, buckets normally by the triggers below. A blank `Position Status` on an active req defaults to `active` and is flagged to Data Gaps.
   * `gated` — work is contractually blocked (contract or signature pending, intake calibration not closed). Never buckets Today on activity triggers alone. Buckets Watch with the gate named, for example `gated on contract signature, no sourcing by design until signed`.
   * `on hold` — work is paused by Aston or the client for a reason that is not a contract gate. Never Today on triggers alone, buckets Watch with the hold reason named.
   * `wind down` — the engagement is ending (client notice given). Never Today on triggers alone, buckets Watch. This is the Brubacher 30-day-notice case.
   * `closed` — the req is no longer active. It is excluded from the ranking entirely, the same as `Position Filled?` `Yes`, and never renders in any bucket. If a `closed` row still reads `Position Filled?` `No` (or the reverse), note the mismatch in Data Gaps and do not rank it.

   A gated, on-hold, or wind-down role never fires the capacity guardrail and is never read by the advisor as a sourcing lever, because no recruiter hour today moves it. A near-fill maintenance state (the existing Watch trigger) is a separate condition and is unaffected by this gate.

   **Actionability-unconfirmed flag (memory-only roles).** A role ranked from session memory has no `Position Status` cell to read yet. Take its status from the `Engagement status:` note on its role-state line in `daily-ops-memory.md` (the memory fallback), and do not assert a hard Today action on it (no "first outbound block owed" in Today). Bucket it no higher than This Week, append `status unconfirmed, no Client Req List row yet, verify before committing hours`, and list the missing row in Data Gaps. A role that has not earned a req row is frequently a role that is not fully greenlit (contract, calibration, or intake still settling), so its actionability stays unverified until the row lands. The moment Aston adds the req row with a `Position Status`, the column is authoritative and the memory note is retired for that role. When a memory engagement status already covers it (gated / on hold / wind down), that status governs the bucket and this flag rides along only as the verification note.

   **Known screen-out overlay.** When a recurring screen-out pattern is on record for a req (the `Known screen-outs:` note on its role-state line, written from EOD screening-criterion notes) and the role is bucketed with a sourcing or re-sourcing action, append the pattern to its Priority Ranking line as a one-clause filter reminder, for example `known screen-outs: comp asks above band + geography refusals, filter at top of funnel before adding volume`. This points the next sourcing push at the disqualifier that is actually washing candidates out, so the lever reads "tighten the filter" rather than "add volume." The overlay is informational, it never changes the bucket, and a req with no recorded pattern gets no clause.

   **Stalled-search overlay (evaluate before bucketing).** An active req whose `Job Weight Tier` is `III` or `IV` with in-process pipeline depth (`In Submittal` + `In Interview`) below 2 is a **stalled search** once it ages past the playbook's review markers. Key it on cumulative req age (today minus `Req Open Date`): 30 to 59 days open is a **30-day review owed** stalled search, 60+ days open is a **60-day escalation owed** stalled search. A stalled search still buckets by the Today / This Week / Watch triggers below like any other role. What changes is its reason text and its lever. The lever for a stalled search is the conversation from the playbook's Search Diagnostics section (profile versus market misalignment, HM partnership check, comp and criteria reset), not another sourcing push. A 60-day niche stall is rarely a sourcing problem. Tier I and II roles are never stalled searches. For them, age plus no pipeline stays a straight sourcing alarm.

   Make the stalled-search line revision-aware using the profile-revision note on record (see Profile-revision detection below):
   * If a profile-revision note is on record for the req, the line reads the revision as the response already in motion, for example `60-day escalation territory, profile revised 2026-05-12, the new search is the active response`. The role reads as a legitimately prioritized active search, not a stale grind.
   * If no profile-revision note is on record, the line is a live prompt, for example `stalled 60+ days, no intervention on record, run the 60-day escalation`.

   **Profile-revision detection.** Using the per-req role-state lines logged in prior `daily-ops-memory.md` entries (pulled in step 3), detect whether any active req's profile has changed since the last run:
   * **Structured signal** — the current hand-entered `Job Weight Tier` on `Client Req List` differs from the last hand-entered tier logged for that req. An inferred tier never triggers this, a tier inferred last run and hand-entered now is Aston filling the cell, not a profile change.
   * **Soft signal** — a profile-revision statement in a prior entry's EOD context (for example "Klein and I revised the profile, building a new search"). This catches a profile change that does not move the tier number.
   When either fires, append a flag to that req's line in whatever bucket it sits: `profile revised [date], market re-investigation owed, confirm whether the projected time-to-fill should extend`. The lever is a fresh market read (Perplexity Talent Market Analyst) and resetting the time-to-fill projection with the HM. The days-open clock is never reset, req age stays cumulative. A profile-revision note, once recorded, persists on every subsequent run (step 7 logs it) and is what the stalled-search line above and the capacity guardrail below read.

   Bucket rules:

   * **Today** — a recruiter action is owed today and inaction has visible consequence by EOD. Triggers (a role lands in Today when **any** apply):
     * `Active Pipeline` shows a candidate at `Submittal` or `Interview` with `Last Client Contact` more than 48 hours old and no recent `Daily Tracker` activity on the req (decision owed back to the client, recruiter owns the nudge).
     * Active req under 7 days old with no `Daily Tracker` rows in the current Mon–Fri week (the first sourcing push has not happened yet).
     * Active req of any age with zero in-process pipeline (`In Submittal` + `In Interview` both zero) AND zero `Daily Tracker` activity for the current Mon–Fri week (the stalled-role trigger).
     * Memory carries a hard "do this today" call from prior EOD that the data has not yet retired.
   * **This Week** — recruiter motion is needed this week but not blocking today. Triggers:
     * Active req with current-week `Daily Tracker` activity logged (a push is live, keep the cadence).
     * Active req 7–30 days old with no in-process pipeline (pipeline-building phase).
     * `In Submittal` >= 1 with `Last Client Contact` inside the past 48 hours (waiting on client, recheck mid-week).
   * **Watch** — no recruiter lever needed today. Triggers:
     * `Next Action Owner` is `Client` AND `Last Client Contact` is inside the past 24 hours AND in-process pipeline depth >= 2.
     * In-process pipeline depth >= 3 (comfortable coverage, even if one candidate drops there is still depth).
     * `Position Filled?` is `No` but `Total Filled` equals `Active Openings` and only background/start-date items remain (a near-fill maintenance state).

   **Resolution rules:**
   * Pipeline depth is `In Submittal` + `In Interview` only (`Offer` stage does not count toward depth, mention it inline as a near-fill signal when present).
   * Multi-seat reqs (`Total Filled` < `Active Openings` with some seats filled) stay active for the remaining need. State the remaining need on the line (for example, `2 of 4 filled`).
   * Role age is today minus `Req Open Date`. `Days Open` is a convenience mirror, if it disagrees use the computed age and flag the gap to Data Gaps.
   * If a req qualifies for more than one bucket, the higher-urgency bucket wins (Today > This Week > Watch).
   * Order within **Today**: sourcing-actionable roles first, stalled searches after. A sourcing-actionable role is one where a recruiter hour today clearly moves the needle (a fresh req's first push, a submit-or-pass that unblocks a candidate, a client nudge owed). Within each of those two groups, oldest `Req Open Date` first. **This Week** and **Watch** order by oldest `Req Open Date` first.
   * Render: each bucket is its own subsection. One line per role: `Position Title / Client` plus the single reason (the trigger that placed it there, or the stalled-search line for a stalled search), with the profile-revision flag appended when detection fired for that req. When a bucket is empty, write `None today` for it, do not omit the bucket. A reasonable book never has every role in Today, if every role is bucketing Today the trigger rules are misfiring and Data Gaps should flag it.
   * **Capacity guardrail.** After the three buckets, add one closing line only when a stalled search has no profile-revision note on record AND no current-week `Daily Tracker` activity, while 2 or more sourcing-needy roles sit in Today or This Week. Name the opportunity cost in a sentence or two: the stalled search is a strategy problem, cap it at its HM conversation today, protect the sourcing hours for the named fresh reqs. The guardrail never fires against a stalled search carrying a recent profile-revision note, that is a live search and deserves the hours. It is data-derived and never reorders the buckets. When the condition does not hold, the line does not render.

4. **Week-to-Date Conversion Ratios Per Req** — compute stage-to-stage conversions from `Daily Tracker` for the current Mon–Fri week (define week as Mon through Fri, `Week Ending` is that week's Friday). For each active req with at least one current-week row, compute: Sourced→Contacted, Contacted→Responded, Responded→Screened, Screened→Submitted, Submitted→Interviewed, Interviewed→Offer Extended, Offer Extended→Offer Accepted.

   **Lead with concerns, not the percentages.** This section's job is diagnosis, not a numbers dump.

   * Open with a **Concerning Conversions** block: 0 to 3 reqs whose ratios are materially off relative to the req's `Job Weight Tier` benchmark in the playbook Job Weight Tier section. For each, one line: `Position Title / Client` plus the weak stage plus the lever (e.g., `Sourced→Contacted weak, rework outreach copy or targeting before adding volume`). Pick the **earliest** stage that is materially weak per req. If nothing is concerning, write `No concerning conversions this week.` and stop the lead, do not pad. "Concerning" is tier-relative: a low Contacted→Responded on a Tier IV outbound search is expected, the same ratio on a Tier I high-inbound role is weak. With no tier resolved and no prior-week baseline on `Weekly Tracker`, call a stage weak when it has real inflow and near-zero outflow.
   * Follow with a **Per-req reference table**: one row per req with current-week activity. Columns use process-meaning labels, not arrow shorthand, so the table is self-documenting:
     * `Role` — Position Title / Client
     * `Pipeline Contacted` — Sourced→Contacted ratio (outreach throughput)
     * `Response Rate` — Contacted→Responded (message and targeting fit)
     * `Converted To Screen` — Responded→Screened (scheduling and qualification)
     * `Your Passing Rate` — Screened→Submitted (Aston's bar calibration, his own gate)
     * `HM Passing Rate` — Submitted→Interviewed (hiring manager calibration, client's gate)
     * `Interview Passing Rate` — Interviewed→Offer Extended (interview-to-offer)
     * `Offer Accepted %` — Offer Extended→Offer Accepted (closing and comp alignment)

     Cells render as `—` when the upstream stage had no inflow that week (so an empty cell never reads as a true 0%). Tier is not a column, it stays implicit (the Concerning block already names tier-relevant weakness). No tier-aggregate rows, no book-wide row, no raw funnel-count columns. The table is reference, not the lead. The concerns at the top do the work, the table is for verification.
   * If no `Daily Tracker` row falls in the current Mon–Fri week, write `No daily activity logged for the current week yet.` and skip both blocks.
   * Any `Daily Tracker` row whose `Date` is a weekend or outside the current week goes to Data Gaps, never silently dropped.
   * Stage-to-lever map for the Concerning bullets (use the process-meaning labels in the prose so they match the table headers):
     * **Pipeline Contacted** weak — outreach throughput is low, schedule a contact block.
     * **Response Rate** weak — the message or targeting is off, rework outreach copy or targeting before adding volume.
     * **Converted To Screen** weak — scheduling or qualification friction, tighten callback speed and scheduling.
     * **Your Passing Rate** weak — read the `Daily Tracker` `Notes` on that req's current-week screen rows for the screen-out split before naming a lever. If the note shows candidates mostly self-selected out, the role is the problem (comp, location, the hourly-versus-salary pitch), tie the lever to `/comp-consulting` or `/pushback-expectation-management`. If the note shows Aston mostly passed them, the pool or the bar against the JD is the problem, the lever is a sourcing recalibration or a profile conversation with the HM. If no note explains the split, say that plainly, the cause cannot be read from counts alone, and ask Aston for it rather than guessing. When a `Known screen-outs:` pattern is on record for the req (see the Known screen-out overlay in item 3), name it as the likely cause even when the current-week `Daily Tracker` Note is blank, and tie the lever to front-loading that filter (comp band, geography) into outreach and pre-screen so the wash happens before the screen, not at it. The recorded pattern is the standing signal, the per-day Note is the confirmation.
     * **HM Passing Rate** weak — submittals are off-target or the client is not moving, recalibrate the submittal or note the client gap. Do not surface the escalation ladder here, Aston manages escalation himself.
     * **Interview Passing Rate** weak — interview-to-offer drop, recalibrate against HM interview criteria or flag a closing problem.
     * **Offer Accepted %** weak — closing or comp-alignment problem, tie to `/comp-consulting` or `/pushback-expectation-management`.

     This block is data-derived only. EOD sentiment never drives it.

5. **Data Gaps** — `In Submittal`, `In Interview`, `Total Filled`, `Position Filled?`, `Days Open` are formula-backed, so a blank or `BAD_VALUE` there usually means the formula did not calculate or the file was saved before recalculation, not a true zero. Call that out as a stale-cache risk rather than ranking on it as a zero. The hand-entered judgment fields (`Next Action Owner`, `Last Client Contact`) are the ones legitimately blank when Aston has not filled them. List `Next Action Owner` and `Last Client Contact` for any role in play. Also list any missing `Req ID`, any cell that arrived as `BAD_VALUE:{raw}`, the `Daily Tracker` `Responsed` header typo (one flag, the roll-up tolerates it), any `Daily Tracker` row dated on a weekend or outside the current week, any case where `Position Filled?` is `Yes` while `Total Filled` is below `Active Openings`, any active req with a blank `Job Weight Tier` (state the inferred tier from Position Title), any `Job Weight Tier` value outside `I` / `II` / `III` / `IV`, and any case where every active req bucketed Today (the trigger rules likely misfired). Never fabricate a value to fill a gap.

6. **Weekly Tracker paste block (Friday only)** — the hybrid roll-up artifact so Aston never hand-calculates the weekly total. Tab-separated, one row per req that has current-week `Daily Tracker` activity, mapped onto the `Weekly Tracker`'s exact 12 columns in order: `Week Ending` (the current week's Friday), `Req ID`, `Position`, `Client`, `Sourced`, `Contacted`, `Screened`, `Submitted`, `Interviewed`, `Offer Extended`, `Offer Accepted`, `Notes`. Counts are the Mon–Fri week-to-date sums computed from `Daily Tracker`. `Responded` is deliberately not carried, it stays a Daily-only signal and the Weekly structure never changes. Label the block `ready to paste`. The skill never writes the workbook, Aston pastes the block himself and stays system-of-record. (Mon–Thu the block does not render. The previous "preview" treatment is retired since it added noise without giving Aston anything to act on mid-week.)

7. **Advisor's Read** (conditional) — the Strategic Advisor's voice, layered onto the brief per `ROOT\advisor-profile.md`. When it renders it sits directly below the Market Signal section, and on Friday above the Weekly Tracker paste block so the paste artifact stays at the very bottom. Render it under a clear heading (`## Advisor's Read`) with this one-line frame so the boundary is unmistakable: `Interpretive layer, not data. The ranking above is untouched.` Then, in coach voice, the lighter of:
   * **One insight or one question the data raises that Aston might miss today.** Drawn from the spine the skill just built (a stalled search aging without intervention, a conversion stage quietly weak across reqs, a Watch role that has sat too long, a capacity-guardrail tension) or from a market signal that **actually surfaced in the section above this run** (passed the disposition gate, so it is `pending` or a first reminder, never a spent one). One, not a list. It points at something already in the brief, the spine or a freshly-surfaced signal, and asks the sharper question, it never invents a new priority and never reaches past what the brief already carries.
   * **A situation-matched bias check**, but only when the data plus the prior `daily-ops-memory.md` calls actually suggest a bias is in play (sunk cost on a stalled search Aston keeps feeding, pipeline-depth optimism on a thin-but-moving req, sourcing-pivot reluctance against a structural mismatch). Name the one bias, tie it to the specific role, ask the question. Do not manufacture a bias to fill the section.
   * **A gated Search Review pointer.** When the latest `daily-ops-memory.md` carries an unspent `Search Review warranted:` flag for a role in today's ranking (written by the `market-analyst` prep), the read may close with a one-line pointer that a Search Review is warranted on that search, where the deeper market-and-sourcing conversation belongs (Strategic Advisor Mode 4). This points at that conversation, it does not run it here, and it honors the same surface-once-plus-reminder gate, a spent flag does not render.

   **Drop the section when nothing new.** The read must clear a freshness bar, not just a relevance bar. Omit the Advisor's Read entirely, no heading and no placeholder, when none of these is genuinely present today:
   * a spine insight or question Aston has not already been walked through (a tension that is new today, or newly sharp, not the same observation re-stated from a prior brief or a prior EOD reflection),
   * a market-signal insight built on a signal that surfaced this run (a recycled or already-dispositioned signal cannot carry the read),
   * a real, situation-matched bias in play on a live role,
   * an unspent `Search Review warranted:` flag for a role in today's ranking.

   A repeated insight is worse than no insight, it teaches Aston to skip the section. If the day is genuinely clean, the absent section says so. This replaces the prior `Nothing worth flagging today.` line, Aston chose full omission over a stub. When in honest doubt whether a read is new enough to earn the space, leave it out.

   **Do not build the read on a gated or unconfirmed role.** A role carrying a gated / on-hold / wind-down engagement status, or flagged status-unconfirmed, cannot be the linchpin of the insight, because Aston cannot move it with a recruiter hour today. The advisor may name such a role, but when its actionability is unverified the uncertainty itself is the thing to surface, never a confident thesis resting on it. Build the read on the roles that are live and in Aston's hands. (This is the lesson from the first Advisor run: the read leaned its whole insight on a Sanborn first push that turned out to be contractually gated.)

   **Hard rule:** this section never reorders the buckets, never moves a role between Today / This Week / Watch, and never introduces a priority the objective spine did not already carry. It interprets the spine, it does not amend it. Honor the docket objectivity guardrail. If the advisor's read would imply a ranking change, that is a signal to Aston to look again, surfaced as his call to make, never applied. When it does render, close with an open door.

8. **Market Signal** (conditional) — the external movement layer, read from `ROOT\market-intel\market-signal.md` and written by `/market-pulse` and the `market-analyst` agent. When it renders it sits directly below Data Gaps and above the Advisor's Read, under a clear heading (`## Market Signal`). This is the docket's only outside input, the sourced facts the Advisor's Read then interprets. The store carries two lanes set by each entry's `class`, `competitor-movement` and `client-market`, both surface here under the same rules. (Item-number ordering does not match render order here, the same as item 6, render position is what governs.)

   **Join rule.** A signal is a candidate to surface only when its `Affects:` roles match a role in today's Priority Ranking, matched on `Position Title / Client`. A `client-market` entry may carry a client-level `Affects:`, it joins when **any** of that client's roles are in today's ranking. An entry for a role not in today's ranking stays in the store and does not render. A role that is paused or not yet on `Client Req List` is not in the ranking, so its signal correctly does not surface until the role goes active. This is by design, not a miss.

   **Disposition gate (the anti-repetition rule).** Joining the ranking is necessary but not sufficient. Read each candidate entry's `Disposition` field (the cache documented in `market-signal.md`) and surface it only when its status is:
   * `pending` — first time it has ever joined. Render it normally.
   * `surfaced {date}` — shown once before, Aston has not yet ruled on it at EOD. Render it once more with ` (still open, no call yet)` appended to the line, as a single reminder.

   Never surface a `reminded`, `applied`, or `dismissed` entry. `reminded` has had its one allowed nudge, `applied` was used, `dismissed` was rejected. One surface, one reminder, then silence. This is what stops the brief recycling a signal Aston has already absorbed, used, or killed.

   **Freshness.** Among entries that pass the disposition gate, one dated within 14 days renders normally. One 15 or more days old that has not yet been aged out of the store renders with an `(aging)` tag appended so a stale signal never reads as fresh. The `/market-pulse` run is what moves aged entries to the store's Aged-out section, the docket only labels what it finds.

   **Render.** One line per surfaced signal. A `competitor-movement` entry: `{Competitor}: {signal}` then the affected role. A `client-market` entry: `{Company or sector} (market): {signal}` then the affected client or role. Either form carries the date and the source link, plus ` (still open, no call yet)` when the entry was already at `surfaced`. Objective, sourced, dated. Never fabricate, paraphrase loosely, or infer a signal the store does not contain. This section carries the same never-invent discipline as Data Gaps.

   **Drop the section when nothing new.** When the store is missing or empty, or no entry both joins a role in today's ranking and passes the disposition gate, **omit the Market Signal section entirely.** No heading, no placeholder line. A brief with no Market Signal section means the docket checked and found nothing new worth Aston's attention, which is a clean and intended outcome, not a failure. Do not reach into the Applied, Dismissed, or Aged-out sections to fill the space. (This replaces the prior always-render placeholder line. Aston chose full omission over a stub so the brief stays tight and silence reads as silence.)

   **Disposition write-back.** This section is the one place the docket writes to `market-signal.md`, and only the `Disposition` field. After the brief is delivered (step 6/7), for each entry surfaced this run, advance its status: `pending` becomes `surfaced {today}`, and `surfaced {prior date}` becomes `reminded {prior date}, {today}`. The docket never adds, edits, removes, or re-researches signal content, that stays `/market-pulse`'s job. `/end-of-day` writes the `applied` and `dismissed` verdicts.

   **Hard rule:** Market Signal never reorders the buckets and never moves a role between Today / This Week / Watch. It is context that sits beside the ranking, the same standing as Data Gaps. The objectivity guardrail holds, data owns the ranking.

### 5. Anti-word-guide gate (before writing anything to disk)

Load `ROOT\anti_word_guide.md`. Run the four-check sequence on the brief prose: banned words, banned phrases, punctuation and structural patterns, gut check. Enforce Aston's rules: zero em-dashes, no negative parallelisms ("not only X but Y", "it's not X, it's Y"), no semicolons, no formal transitions (Additionally, Furthermore, Moreover, In conclusion), close with an open door. Use his register where natural (gap, alignment, lean into, walk through, here's what I'm seeing). Fix by restructuring the sentence, not by forcing a synonym.

### 6. Write the brief, then advance the market-signal cache

Write the finished brief to `ROOT\daily-ops\briefs\{YYYY-MM-DD}.md`. Then present it inline to Aston as the response.

After the brief is written, do the **disposition write-back** from item 8: for every market-signal entry that surfaced in this brief, advance its `Disposition` field in `ROOT\market-intel\market-signal.md` (`pending` becomes `surfaced {today}`, `surfaced {prior date}` becomes `reminded {prior date}, {today}`). Touch only the `Disposition` line, leave all signal content untouched. If no entry surfaced this run (the section was omitted), there is nothing to write. This is what keeps the one-surface-one-reminder cache honest across days.

### 7. Log memory

Append a tight dated entry to `ROOT\daily-ops\daily-ops-memory.md` using the standard `## YYYY-MM-DD` format: the priority calls made and the one-line reason each, plus a single objective line on EOD context. No filler. If a follow-up is owed, add a `**Next session:**` line.

The entry also carries a **role-state line per active req** so the next run can detect a profile change. Under a `Role state:` sub-label, record for each active req: its `Job Weight Tier`, whether that tier was hand-entered on `Client Req List` or inferred from Position Title, any profile-revision note already on record for the req with its date, and a `Known screen-outs:` note when EOD surfaced a recurring screen-out pattern for the req (comp ceiling, geography, a hard must-have washing candidates), stated as the disqualifier so the next run can front-load the filter. Engagement state for an on-sheet req is read live from the `Position Status` column and is not hand-logged here. Only a role with no `Client Req List` row yet carries an `Engagement status:` note on its role-state line, the memory fallback that holds until the req row lands and the column takes over. A known-screen-out note carries forward on every subsequent run until a later entry changes it, the same as a profile-revision note. Keep it terse, one short line per active req. A profile-revision note newly detected this run (per step 4 item 3) is written here too and carries forward on every subsequent run. The days-open clock is never reset, req age stays cumulative.
