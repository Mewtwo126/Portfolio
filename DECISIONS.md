# DECISIONS — why the system is built the way it is

A running record of the design calls that shaped AI-OS, written so the reasoning survives the choice. Each entry is a decision I actually made while building the live system, captured here so the trade-off is legible and not just the result. Dates mark when the decision was made where I have it, or when it was recorded here where I don't.

The point of this file is the why. A spec tells you what the system does. This tells you what I rejected to get there.

---

## Read the Mastersheet as an OpenXML zip, not through Excel

**Decision.** `/docket` pulls the live Mastersheet from Google Drive, then reads it with a PowerShell helper that treats the `.xlsx` as the OpenXML zip it is, parsing the sheet XML directly. No Excel process, no COM automation.

**Why.** Driving Excel means a running process and a file lock. On a workbook that syncs from Drive and OneDrive at the same time, that is a race waiting to corrupt a read or block the sync. Reading the zip directly is stateless, takes no lock, and runs the same on any machine. It also forced a clean discipline: the reader emits only four whitelisted tabs as plain `R{row} [{col}]{value}` cells, so the skill can never accidentally rank on a tab it should not see.

**Trade-off accepted.** I gave up Excel's formula evaluation. Formula-backed cells can arrive stale if the file was saved before recalculation, so the docket treats a blank or bad formula cell as a stale-cache risk and flags it rather than ranking on it as a real zero.

---

## Keep the ICP council at the idea stage, never at the draft stage

**Decision (2026-06-13).** The three-model ICP council runs when an idea is being selected, not when a draft is near final. Once a direction is agreed, drafting and revision stay between me and Claude with no council.

**Why.** I shaped the "talent engineer" post deliberately, with a point of view that was mine and a little against consensus. When I ran the council at draft stage, it pulled the post back toward generic agreement. A committee is good at picking a direction and bad at protecting a voice. So the council judges direction on the front end and is locked out of the back end, where its instinct to smooth toward consensus does damage.

**Trade-off accepted.** I lose a second opinion at the moment of final polish. I would rather protect the voice than sand it down, and the published post is the evidence the call was right.

---

## Exclude money from the morning brief at the data layer

**Decision.** `/docket` never reads the Contractor Book or Revenue Forecast tabs. The exclusion is enforced in the reader, not left to the model's judgment.

**Why.** Priority should follow recruiting state, not revenue. If the model can see what a req is worth, that number leaks into the ranking even when no one asks it to. Cutting the data off at the reader means the bias cannot enter, rather than asking the model to ignore a number it has already seen. An objectivity guardrail you enforce at the source beats one you hope holds at the output.

---

## File-backed Python utilities for deep research, not the MCP tools

**Decision.** The research bake-off runs each engine through a file-backed Python leg that writes its full output to disk. It does not use the in-context MCP research tools for the deliverable path.

**Why.** Two failures drove this. The MCP Perplexity research call returns a payload large enough to truncate in context, with no file to recover the lost tail, so a long report came back clipped with no way to retrieve the rest. And the MCP OpenAI tools run on chat completions with no web grounding and no citations, which makes them useless for a leg whose whole job is grounded, verifiable sourcing. Writing each engine's result to a file makes the output complete, auditable, and cost-logged. The MCP versions stay for cheap internal lookups where truncation and grounding do not matter.

**Trade-off accepted.** More plumbing and a speed hit versus a single in-context call. For a client deliverable, accuracy and verifiability win over speed, which is the two-of-three rule the routing doc enforces.

---

## Split the sourcing work into two arms off one shared thesis

**Decision (2026-06-13 redesign).** `/research-analyst` builds one durable artifact, the environment-transfer thesis plus the Tier 1 competitors. Two operational arms hang off it: `/competitor-pitch-strategist` owns the message, `/sourcing-strategy` owns the find. Each carries a cheap re-entry loop so a company found mid-search folds back into the strategy instead of stranding.

**Why.** The first version regenerated hooks and targeting every time a new company surfaced, which was slow and produced drift. Separating the message from the find, both reading the same thesis, means the expensive thinking happens once and every new company after that is a cheap slot-in. The thesis is the asset. Everything downstream is a calibrated reuse of it.

---

## Two-tier memory, scoped by grain, with client standing context kept separate

**Decision.** Memory splits into workflow-wide (`Memory.md`) and position-grain (`{Client}/{Position}/memory.md`). Client-wide standing context lives in `{Client}/CLAUDE.md`, not a memory file.

**Why.** One flat memory file forces a session to load everything to find anything, and it blurs what is a standing rule against what is live search state. Scoping by grain lets a session read only the exact file the task needs. Keeping client standing context in a `CLAUDE.md` rather than a memory file marks the difference between what is true about the client always against what is true about a search right now.

---

## One surface, one reminder, then silence on market signal

**Decision.** A market signal in the docket renders once when it first joins the ranking, once more as a single reminder if I have not acted on it, then never again. A small disposition cache tracks the state.

**Why.** A brief that recycles the same signal every morning trains me to skim the brief. The value of a daily brief is that everything in it is worth reading, so a signal I have already absorbed, used, or killed has to fall silent. Silence is the correct output when there is nothing new, which is why several sections self-omit entirely rather than print a placeholder.

---

## The skill informs, the human decides, and the boundary is enforced

**Decision.** No skill makes the judgment call. `/research-analyst` presents and challenges but never decides. `/docket` ranks on data and never lets end-of-day sentiment reorder it. The skills never write the Mastersheet. I stay system of record.

**Why.** The leverage in recruiting is judgment, reading a market, knowing when to push back on a comp band, calling a search structurally broken before the client does. If the system makes those calls, it removes the exact thing that has to stay with the person who carries the context. So the architecture is opinionated about process and silent on outcome. It surfaces bias, including its own, and hands the call back.

---

If a decision here raises a question, that is the file working as intended. Ask and I will walk you through what I tried before I landed on it.
