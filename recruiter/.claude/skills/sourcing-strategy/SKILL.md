---
name: sourcing-strategy
description: Aston's sourcing strategist (ARM 2, the find). Turns a role into the operational search kit: Boolean strings, social channels, job boards, and talent-profile targeting. Use when Aston says "build me a sourcing strategy," "give me Boolean for this role," "where do I source this," "what channels and boards for [role]," "calibrate my search," "I'm starting to source [role]," or "refine my sourcing, I found [Company]/[a new title]." Runs a fast day-one pass off the JD alone (ungated) and a calibrated pass once the /research-analyst thesis and the /competitor-pitch-strategist tier map exist. Sibling to /competitor-pitch-strategist (the message). It owns the find.
---

# Sourcing Strategy (ARM 2, the find)

This is one of two operational arms hanging off the research foundation. This arm
owns **the find**: the Boolean strings, the channels, the boards, and the
talent-profile translation that put real candidates in front of Aston. The
sibling arm, `/competitor-pitch-strategist`, owns **the message** (tiering and
hooks). Both read the same foundation from `/research-analyst`.

The job this arm exists to do: sourcing strategy built on a thin report stub is a
false economy, so this arm leverages the full picture when it has it, and gives
Aston a usable rough kit immediately when it does not.

## Two modes (the two clocks)

Sourcing happens on two clocks, and this arm serves both.

**Day-one pass (ungated, fast, rough on purpose).** Aston needs to start sourcing
in Loxo (or MetaView) the moment a role lands, while the bake-off is still
running. This pass builds from the **JD and the obvious title taxonomy alone**. No
thesis required, no tier map required. It is deliberately a first cut, labeled as
such, so nothing blocks the start of the search.

**Calibrated pass (the real kit).** Once `/research-analyst` has produced the
environment thesis and `/competitor-pitch-strategist` has produced the tier map,
this pass rebuilds the kit off the full picture: the source environments, the
tiered companies, the comp bands (for filtering), and the supply/demand read (for
where the pool is thin and how hard to push). This is the strategy Aston actually
runs the search on.

Confirm which mode at the front door. If Aston says "I just got the role" with no
research yet, run day-one. If the research and pitch artifacts exist, run
calibrated.

## Inputs

**Day-one needs only:** the JD (or role title + a one-line description) and the
client. Pull the role's `{Client}/CLAUDE.md` for any standing screen rules.

**Calibrated also reads:**
- The **environment thesis** from `/research-analyst` (the source environments and
  the transfer logic). This is what makes Boolean reach beyond direct competitors.
- The **tier map** from `{Client}/{Position}/pitch-strategy/` (Tier 1-3 companies).
  These become the company-name clauses in the Boolean strings.
- **Comp bands and supply/demand** from the research, to set filters and calibrate
  how aggressively to source.

## What this arm produces

1. **Talent-profile translation.** The target titles, their synonyms across
   industries (predecessor and successor titles), the must-have signal terms, and
   the explicit screen-out filters (for the EE: light commercial / commercial-only
   is a screen-out, so it goes in the NOT clause). Pull known screen-outs from the
   client CLAUDE.md so they are baked in from the first string.
2. **Boolean strings**, built in layers:
   - A **title + skill core** string (titles OR synonyms, ANDed to must-have
     signals, screen-outs in NOT).
   - **Per-tier company strings**, naming Tier 1 directly and seeding Tier 2
     environment anchors, so Aston can run a company-targeted sweep and an
     open-market sweep.
   - Platform variants where syntax differs (LinkedIn vs a board vs a general
     web/X search).
3. **Channel selection.** Where this specific talent actually congregates
   (professional associations, trade communities, the right social platforms),
   ranked by likely yield for this role, not a generic list.
4. **Job board targeting.** Which boards actually index this profile (niche/trade
   boards often beat the big aggregators for heavy-industrial and trade talent),
   with a one-line reason each.

## Live probing (the only thing that hits the web)

Boolean construction is Claude reasoning over the JD, the thesis, and the tier
map. It does not need the web. The only questions that justify a live call are
"where does this talent actually hang out" and "which board indexes them." For
those, per `Research Engine Routing.md`:
- Channel and board discovery: Perplexity `ask` or `search`, low context.
- Live social read on where a niche talent pool is active: Grok `search_x`.

Keep probing scoped. Build this as an in-thread skill. If the channel/board
probing ever grows into wide parallel fan-out (testing many boards and
communities at once), that is the point to spawn a narrow probe subagent, not
before. Do not open with a subagent, it would cold-start and re-derive the
foundation this arm already has in front of it.

## Refine-from-calibration (the cheap re-entry)

Trigger: "refine my sourcing, I found [Company]" or "add [a new title] to the
strings."

When Aston surfaces a new adjacent during calibration (Loxo is his primary
profile source, MetaView Sourcing is under evaluation, stay source-agnostic), do
not rebuild from scratch:
1. Slot the new company or title against the existing thesis environments.
2. Fold it into the relevant Boolean string and, if it points to a new pool, the
   channel and board lists.
3. **Append** the updated strings to the role's `sourcing-strategy` file with a
   date and a note that it came in through calibration, so the kit grows in one
   place instead of stranding as a one-off search.

This is the mirror of the pitch arm's single-company quick-hook. Same principle:
the foundation is built once, every new discovery is a cheap slot-in.

## Output, voice, standards
- **Save to `{Client}/{Position}/sourcing-strategy/sourcing-strategy-{YYYY-MM-DD}.md`.**
  Create the folder if it does not exist.
- **Day-one output is labeled "Day-one rough pass"** at the top so it is never
  mistaken for the calibrated kit. The calibrated pass supersedes it in the same
  folder.
- **Refine re-entries append** to the latest file for the role.
- **Always display the full output in the chat reply.**
- **Voice:** the always-on rules apply to all prose (no em-dashes, no semicolons,
  no negative parallelism, no formal transitions, close with an open door).
  Boolean strings and platform syntax are technical artifacts and are exempt from
  the word-style rules, write them in correct search syntax.
- Name what is inference. If a channel or board is a best-guess rather than a
  verified index, say so.

## Anti-patterns
- ❌ Gating the day-one pass on research. Its whole job is to unblock the start.
- ❌ Building Boolean that only names Tier 1. The thesis exists so the strings
  reach the same-environment adjacents Aston would otherwise miss.
- ❌ A generic channel/board list. Rank for this role or do not include it.
- ❌ Rebuilding the whole kit when one new company surfaces. Use the re-entry.
- ❌ Spawning a subagent for a single scoped channel lookup.
- ❌ Forgetting the client's known screen-outs in the NOT clause.
