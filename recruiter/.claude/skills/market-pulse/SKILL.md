---
name: market-pulse
description: "Scan the competitors and client markets Aston tracks for real movement and write role-tagged signal into the market-intel store that the docket and the Strategic Advisor read. Use when Aston says 'market pulse', 'run a market pulse', 'what's moving in the market', 'check the competitor climb', 'scan competitors', 'refresh market signal', or wants fresh outside signal on his active searches. Produces two lanes (competitor-movement and client-market) and maintains the per-client competitor rosters. This is the shared light-scan logic the market-analyst prep agent runs on schedule and the advisor calls for a live refresh, distinct from /research-analyst (a deep per-role bake-off for intake) and the people-search utility (finding named individuals). It feeds the docket and the Search Review, it does not produce a client deliverable."
---

# /market-pulse — Market Intelligence Scan

Purpose: produce the fresh outside read the docket and the Strategic Advisor cannot generate
themselves. The docket only reads files, and the advisor is interpret-only, so the live market
read is produced here and stored. This skill scans the competitors and client markets Aston
tracks, writes sourced, role-tagged entries into `ROOT\market-intel\market-signal.md`, and keeps
the per-client competitor rosters in `ROOT\market-intel\clients\{Client}.md` current. The docket
surfaces the signals that touch today's active roles, and the Search Review interprets them
against the rosters.

This is the **shared light-scan logic**. The `market-analyst` prep agent runs it on a schedule
keyed to Aston's EOD, and the advisor calls a scoped version of it for a live refresh inside a
Search Review. The discipline below holds the same whoever runs it.

Workspace root: the current working directory (the `recruiter` folder), referred to below as
ROOT.

**Scope is two bounded lanes.** Hold the noise floor high on both, anything that fits neither
stays out.

- **`competitor-movement`** (primary): layoffs, RTO mandates, M&A, distress, funding, leadership
  change, and similar events at the tracked talent competitors. The output is a poaching or
  pitch angle for a specific role.
- **`client-market`** (bounded second lane): sector or business events touching a client's own
  market that affect time-to-fill or give Aston a consulting angle with the HM. The output is a
  sourcing or consulting implication for the client.

Generic comp benchmarks, supply estimates, and sector think-pieces stay out of both.

**This skill informs, it never decides and never sources candidates.** It surfaces a
move-or-pitch angle for Aston to judge. Acting on it routes to the tactical skills
(`/competitor-pitch-strategist`, `/candidate-engagement-campaigns`).

## Run these steps in order

### 1. Scope the scan

This skill runs in one of two scoping modes:

- **EOD-scoped prep (the default for the agent and for review prep).** Read the latest EOD entry
  in `ROOT\daily-ops\daily-ops-memory.md` first. It tells you where Aston stands across each
  active search (a quiet pipeline, an aging search, a sourcing struggle). Scope the scan to the
  searches that warrant a look from that read, not the whole book. Where Aston stands dictates
  where the research goes. This is the cost discipline, a few searches that matter beat a full
  sweep. Reading the EOD memory for scoping is allowed, it is not the Mastersheet.
- **Manual sweep (when Aston invokes directly).** Default scope is every client with a roster in
  `ROOT\market-intel\clients\{Client}.md`. List the clients and roles in scope back to Aston in
  one line before scanning so he can narrow it ("just Altumint", "only the AllianceHCM reqs") or
  confirm the full sweep.

Either mode, skip any client whose roster marks it winding down or off-book (Brubacher is
wind-down, Sanborn is off-book as of 2026-06-11). Do not open the Mastersheet, the docket owns
pipeline. A signal written for a paused role is fine, it stays in the store and does not surface
until the role is active.

### 2. Gather the tracked set per client and role

Read `ROOT\market-intel\clients\{Client}.md` for each client in scope. The roster is the
consolidated source of who the competitors are and what the standing market context is. Each
role block carries its competitor set, the profile it maps to, and a `Scan focus` line telling
you what movement actually matters for that role. For underlying detail, the role's
`research\*.md` and `competitor-pitch-strategy-*.md` files hold the original work, the roster
points to them.

Honor the experience-gate split the rosters encode: a role that **requires direct sector or
industry experience** (AllianceHCM Integration Specialist and sales roles, Altumint Data
Processor) scans the named sector competitors. A role sourced on a **transferable skill set**
(Altumint Field Technician, Assembly Technician, CSR) scans regional employers in the relevant
trade, not a sector-competitor set. The roster's `Scan focus` line states which.

**An `owed` competitor set (capped quick-derive).** When a role's roster block is marked `owed`,
run one quick search to identify its **top 3** competitors or regional employers for that
profile and geography, confirm they are a sane set, then scan those three. This is a capped
exception, three names off a single quick search, never the multi-pass bake-off
`/research-analyst` runs. **Write the derived set back into the roster** under that role block,
flagged `quick-derived {date}`, and update the roster's `Last enriched` line. The proxy stays
visible until a real `/research-analyst` or `/competitor-pitch-strategist` set replaces it.

### 3. Scan for movement, both lanes

Per `ROOT\research engine routing.md`, run a disciplined recency-filtered pass. Keep it light,
this is a movement scan, not a deep research pass. A small number of targeted queries per
company is the right cost. No deep-research tier, no bake-off.

- **Perplexity** (`perplexity_search` / `perplexity_ask`, `search_recency_filter` of `week` or
  `month`) is the citation backbone. Any signal that lands needs a traceable source.
- **WebSearch** runs in parallel for breadth and the freshest items, scoped to movement terms
  (layoffs, WARN notice, restructuring, return-to-office, acquired, merger, leadership change,
  hiring freeze, funding round) for the competitor-movement lane, and to sector or business terms
  (contract win or loss, regulation, market expansion or contraction, plant or site closure) for
  the client-market lane.
- **Grok** (`search_x`) is optional for live chatter on a fast-moving event, corroboration only,
  never the sole source. Gemini stays out, its embellishment risk is wrong for a signal store.

Run the **competitor-movement** lane against the role's competitor set, and the **client-market**
lane against the client's own market per the standing context in the roster. Most searches return
nothing brief-worthy, which is the expected case.

### 4. Filter to brief-worthy

Most results are noise. Keep an item only when both hold:

- It is a real **event in one of the two lanes**, not a routine press release or a generic
  industry-trend piece.
- It creates a **concrete angle**. Competitor-movement needs a one-line reason a candidate at
  that company is now more reachable or the pitch is sharper. Client-market needs a one-line
  sourcing or consulting implication for the client (a time-to-fill pressure, a competitor
  windfall, an HM conversation it sets up). If you cannot state the angle in one line, drop it.

Verify the specifics before writing. A layoff number, a date, a named departure, a contract
figure, confirm it against the Perplexity-backed source rather than carrying a loose claim. A
signal Aston cannot trust in front of a candidate or an HM is worse than no signal.

### 5. Write the entries to the store

Append each kept signal to the Entries section of `ROOT\market-intel\market-signal.md`, newest
at the top, in the file's two-lane schema. The `class` is the third header field.

Competitor-movement:

```
## YYYY-MM-DD | {Competitor} | competitor-movement | {signal type}
- **Affects:** {Client / Position}[, {Client / Position}]
- **Signal:** one line on what happened
- **Angle:** the poaching or pitch implication for the affected role
- **Source:** URL
- **Basis:** which engine or source, and confidence
- **Disposition:** pending
```

Client-market:

```
## YYYY-MM-DD | {Company or sector} | client-market | {signal type}
- **Affects:** {Client}[, {Client / Position}]
- **Signal:** one line on the sector or business event
- **Angle:** the sourcing or consulting implication for the client
- **Source:** URL
- **Basis:** which engine or source, and confidence
- **Disposition:** pending
```

Use the exact `{Client} / {Position}` strings the docket ranks by (Position Title plus Client
Name) so the join matches. A client-market entry may carry a client-level `Affects:`. The
`## YYYY-MM-DD` header is the **capture date** (today, the day this run confirmed the signal),
not the event date. The event date goes in the `Signal` line. Every new entry is written
`Disposition: pending`.

**Age out stale entries in the same run.** Move any existing entry whose capture date is more
than 14 days before today from Entries to the Aged-out section. Preserve it verbatim, never
delete. When a structural event is still live, re-confirm it with a fresh capture date and reset
it to `pending` rather than aging it out.

**Run the anti-word-guide gate** (`ROOT\anti_word_guide.md`) on the `Signal` and `Angle` prose
before writing, since these surface in front of Aston. Zero em-dashes, no negative parallelisms,
no semicolons, no formal transitions. Fix by restructuring, not by forcing a synonym.

If the scan finds nothing brief-worthy, write nothing and say plainly that the scoped set is
quiet. An empty result is honest, not a failure. A quiet field-tech or construction market is the
expected case more often than not.

### 6. Flag warranted Search Reviews (prep mode only)

When this scan runs as the EOD-scoped prep, after writing signal, note which active searches now
**warrant a Search Review** so the advisor knows what to open on next session. A search warrants
one when any hold: it carries a fresh `pending` signal written this run, it read as quiet or
struggling in the EOD, or it is aging past the playbook review marker. Record the warranted
searches at the top of the latest `ROOT\daily-ops\daily-ops-memory.md` EOD entry under a
`**Search Review warranted:**` line, gated and surface-once plus one reminder (the same anti-nag
discipline as the signal disposition cache), so the advisor surfaces it at most twice then goes
quiet. A manual `/market-pulse` invoked by Aston skips this step, he is already in the loop.

### 7. Log the run

Append a row to `ROOT\experiment-log.md` per the existing practice: Date, Skill/Task
(`/market-pulse - {clients or roles scanned}`), Attempt (what was scanned and what landed),
Claude's claim, validation pending, Outcome pending, Score pending. This feeds the earns-its-keep
bar for the scheduled cadence.

## Guardrails

- **Two bounded lanes, nothing else.** Hold both scopes. Do not let comp benchmarks, supply
  estimates, or sector think-pieces leak in.
- **Light, never deep.** A few targeted queries per company. The deep bake-off is
  `/research-analyst`, not this skill. Matching the depth to the cost is the point.
- **Sourced or it does not exist.** Every entry carries a URL. No traceable source, no entry.
- **Reuse the rosters, do not re-derive them.** Who the competitors are is settled in the rosters
  and the research and pitch files. This skill checks what they are doing now. The one exception
  is the capped quick-derive for an `owed` set, three names off one search, written back to the
  roster flagged quick-derived.
- **Decoupled from the Mastersheet.** Never open it. Reading the EOD memory for scoping is allowed
  and is not the Mastersheet. The docket decides what is active.
- **Honest about quiet.** A thin or empty result is the correct output when the market is quiet.
  Never manufacture a signal to fill the store.
- **Voice.** The always-on voice rules apply to entry prose. The full `anti_word_guide.md` gate
  runs on the Signal and Angle lines because they reach the brief.
