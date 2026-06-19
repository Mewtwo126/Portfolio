---
name: competitor-pitch-strategist
description: Aston's ORS-local pitch strategist (ARM 1, the message). Turns the research foundation into urgency-tiered targets and an outreach hook library. Use when Aston says "turn this research into pitch angles," "build a competitor strategy," "tier these companies," "create an angle matrix," "we're recruiting against [Competitor]," "I need outreach hooks for these companies," "score these competitors by urgency," or pastes competitor research. Also runs the single-company quick-hook re-entry: "I found [Company] while sourcing, give me the hook," "hook for [Company] on this search," "add [Company] to the pitch." Consumes the environment-transfer thesis and Tier 1 from /research-analyst, owns Tier 1-3 tiering and the hooks, hands off to /candidate-engagement-campaigns. Forked from the anthropic-skills stock skill and extended for Aston's chain.
---

# Competitor Pitch Strategist (ARM 1, the message)

This is the local ORS fork of the stock `competitor-pitch-strategist`, git-tracked
on Aston's sync spine. It is one of two operational arms hanging off the research
foundation. This arm owns **the message**: which companies to target, in what
order, and the hook that turns each one's pain into a reason to move. The sibling
arm, `/sourcing-strategy`, owns **the find** (Boolean, channels, boards). Both
read the same foundation from `/research-analyst`. This arm hands off to
`/candidate-engagement-campaigns` for full multi-touch outreach.

## Two ways in

**Mode 1, full strategy.** Aston brings a research report (or its key sections)
and wants the tiered target map plus the hook library built from scratch.

**Mode 2, single-company quick-hook (the cheap re-entry).** Aston is mid-sourcing,
turned up a company the report never named, and wants a hook for it now without
re-running anything. This is the loop that stops sourcing discoveries from
stranding. Jump to the "Single-company quick-hook" section.

## Required inputs (Mode 1)

The strategy is only as good as the foundation feeding it. Pull these from the
`/research-analyst` output for this role:

### 1. The environment and transfer thesis (the spine)
- The **source environments** that feed this role (e.g. metal, heavy industrial,
  power distribution for the Carpenter EE).
- The **shared competency substrate**: why a candidate from one of those
  environments transfers to this seat. This is what lets you tier a company you
  have never sourced before, so protect it.

### 2. Tier 1 direct competitors with pain points
For each (default 5 from research), the foundation should carry:
- Recent layoffs or workforce reductions, with dates
- Leadership changes (CEO, VP-level departures)
- M&A or restructuring activity
- Compensation or equity signals (pay cuts, RSU decline, comp gap)
- Culture sentiment themes (Glassdoor, Reddit, Blind, Indeed)
- Financial signals if public (stock decline, missed earnings, slowdown)
- Source citations and the date the research was pulled

### 3. Client differentiators
2 to 3 things that make the client distinct from the competitor set (product,
culture, ownership structure, comp philosophy).

### 4. Industry context
3 to 4 macro trends moving talent in this sector right now.

### Input check (run first)
- [ ] The environment thesis is present and names the Tier 2 buckets
- [ ] At least 3 Tier 1 competitors with named pain points
- [ ] Research date within the last 90 days
- [ ] Source citations for the top urgency claims (layoffs, leadership, M&A)
- [ ] Client differentiators clearly stated

If the thesis is missing, stop and ask Aston to run or surface `/research-analyst`
first. Without the thesis there is nothing to tier Tier 2 and 3 against, and the
strategy collapses back into a flat list. Thin inputs produce unreliable angles.

## Workflow (Mode 1)

### Step 1: Categorize pain points
For each Tier 1 competitor, sort the research into six buckets, noting the source
for each finding. Leave a bucket blank rather than inventing a finding.
1. **Culture**: autonomy, micromanagement, grind, peer environment
2. **Compensation**: OTE gap, equity decline, RSU risk, below-market cash
3. **Leadership**: instability, turnover, trust
4. **Job Security**: layoffs, headcount reduction, WARN filings
5. **Product Friction**: known customer complaints, support gaps
6. **M&A / Restructuring**: integration chaos, identity uncertainty, clash

### Step 2: Tier the target map (1-3)
This is the new core of the arm. Build the tiered map against the thesis.

- **Tier 1, direct competitors.** The named-from-research set. Same business,
  same role, highest pitch precision because you have their specific pain.
- **Tier 2, same-environment adjacents.** Companies that sit inside the thesis's
  source environments without being direct competitors (for the EE: a steel mill
  or a power utility, not another specialty-alloys producer). Populate these
  against the environment buckets the research named. A few obvious anchors per
  bucket is enough, the long tail comes in through sourcing and the quick-hook
  re-entry.
- **Tier 3, broader transferable.** Environments one step further out where the
  competency substrate still holds but the transfer is a longer argument. Name
  the bucket, flag the transfer case, do not over-invest until Tier 1 and 2 are
  worked.

For Tier 2 and 3 companies you do not have specific pain research on, the angle
leans on the **environment-level** switch motivator from the thesis, not a
company-specific event. Say so honestly in the matrix (environment angle vs
event angle) so Aston knows which hooks are evidence-backed and which are
thesis-backed.

### Step 3: Assign urgency
Score each company on evidence in hand:
- 🔴 **HIGH**: active or recent event within 90 days (layoffs, live M&A, CEO exit,
  sharp stock decline)
- 🟡 **MEDIUM-HIGH**: chronic issues without an acute trigger (cultural erosion,
  comp compression, sustained management instability)
- 🟢 **MEDIUM**: general openness, no triggering event (most Tier 2/3 environment
  plays land here until an event surfaces)

Higher urgency sequences earlier. Cite the evidence behind every score.

### Step 4: Match differentiators to pain
For each company, pick the ONE client differentiator that most directly answers
its primary pain (or, for Tier 2/3, the environment switch motivator). Specific
beats generic every time. "20-year private ownership, no PE exit pressure" beats
"better culture."

### Step 5: Build the report
Produce the markdown report in the format below and save it (see Output). If a
`pitch-strategy` file already exists for this role, update it in place rather than
spawning a second one.

```
# [Client] Talent Targeting Strategy
*Prepared: [Date] | Role: [Role] | Industry: [Industry]*

## Environment & Transfer Thesis
[The source environments and the competency substrate, carried from research. This
is the reference every Tier 2/3 angle and every quick-hook re-entry leans on.]

## Executive Summary
[3 to 4 sentences. Market window, most-disrupted targets, why now.]

## Industry Context
### [Trend 1] ... [Trend 2] ... [Trend 3]
[2 to 3 sentences each with source]

## Tiered Target Map
### Tier 1, direct competitors
### Tier 2, same-environment adjacents ([buckets from the thesis])
### Tier 3, broader transferable
[Per company: tier, urgency, angle basis (event vs environment)]

## Competitor Pain Point Analysis
### [Company]
**Urgency: 🔴/🟡/🟢** | **Tier: 1/2/3** | **Angle basis: event / environment**
*Evidence basis: [what drives the score]*
- **Culture / Compensation / Leadership / Job Security / Financial / M&A:** [finding + source. Omit a bucket with no data.]

## Pitch Angle Matrix
| Company | Tier | Primary Pain / Switch Motivator | Urgency | Recommended Angle |
|---|---|---|---|---|
[Sorted by urgency, highest first]

## Priority Targeting Sequence
Week 1-2: [highest urgency] | Week 3-4: [medium-high] | Week 5+: [medium]

## Outreach Hook Library
[Per company, 2 to 3 hook lines under 25 words. Empathy + pivot openers, not full
messages. Never name a competitor disparagingly, let the implicit contrast carry.]
### [Company]
- "[Hook variant 1]"
- "[Hook variant 2]"

## Data Gaps and Limitations
[Thin-research companies, single-source findings, stale data, and every Tier 2/3
angle that is thesis-backed rather than event-backed. Be honest about confidence.]
```

## Single-company quick-hook (Mode 2, the cheap re-entry)

Trigger: "I found [Company] sourcing, give me the hook," "hook for [Company],"
"add [Company] to the pitch."

This is the bounded exception to the stock skill's no-research rule. Here is the
contract:

1. **Load the thesis.** Read this role's `pitch-strategy` file (and the research
   thesis if needed). The thesis is what makes this cheap, the company just gets
   slotted against an environment that already exists.
2. **One scoped grounded lookup, no bake-off.** Per `Research Engine Routing.md`,
   run a single Perplexity `ask` or `search` (low context) on just that one named
   company to pull its move-truth: a recent event, a comp or culture signal, or a
   confirmation that it sits in one of the thesis environments. Escalate context
   only if the answer comes back too thin to use. This is one company, one call.
   It is not a license to research the market.
3. **Tier and slot it.** Place it in Tier 1, 2, or 3 against the thesis, assign
   urgency, mark angle basis (event vs environment).
4. **Emit hooks** in the same hook-library format, 2 to 3 lines.
5. **Append, do not replace.** Add the company's pain-point block, matrix row, and
   hook block to the existing `pitch-strategy` file so the search's target map
   grows in one place. Note the date and that it came in through sourcing re-entry.

If the lookup says the company does not fit any thesis environment, say so and
recommend against spending outreach on it rather than forcing a hook.

## Handoff to outreach
Do not draft full multi-touch outreach here (Indeed, email drips, follow-ups).
Recommend `/candidate-engagement-campaigns` next, feeding it the pitch angle
matrix, the matched differentiator per company, and the role type and channel
preference. This arm builds the strategy, that skill builds the campaign.

## Output, voice, standards
- **Save to `{Client}/{Position}/pitch-strategy/pitch-strategy-{YYYY-MM-DD}.md`.**
  Create the folder if it does not exist. Never write to `/mnt/user-data/outputs/`.
- **Quick-hook re-entries append** to the latest existing file for the role.
- **Always display the full output in the chat reply**, not only in the saved file.
- **Voice gate.** Hook copy is outreach-adjacent, so run the `anti_word_guide.md`
  gate on the report before saving and confirm in the chat reply that it ran. The
  always-on rules hold throughout (no em-dashes, no semicolons, no negative
  parallelism, no formal transitions, close with an open door).
- Every claim cites its source from the input research or the single lookup. No
  exceptions. Single-review findings are flagged low-confidence.
- Do not score every company 🔴. Most Tier 2/3 land 🟡 or 🟢.
- Surface data gaps openly rather than padding with assumptions.

## Anti-patterns
- ❌ Building Tier 2/3 with no thesis to anchor them. Stop and get the thesis.
- ❌ Treating a thesis-backed environment angle as if it were event-backed. Mark
  the basis honestly.
- ❌ Turning the quick-hook into a full research pass. One company, one call.
- ❌ Generic angles ("better culture," "more growth"). Specificity wins.
- ❌ Drafting full outreach messages here. Hand off to engagement campaigns.
- ❌ Writing to the stock `/mnt/user-data/outputs/` path.
