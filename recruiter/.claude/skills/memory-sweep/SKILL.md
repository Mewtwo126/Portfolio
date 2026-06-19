---
name: memory-sweep
description: "Weekly review of Aston's memory system to keep it lean. Reviews root, client, and role memory files, classifies each entry as keep, archive, or ask, and on Aston's approval moves stale or duplicate entries to the memory archive. Use when Aston says 'memory sweep', 'weekly memory cleanup', 'clean up memory', 'review memory', 'let's do memory cleanup', 'memory review', or runs the Friday memory cleanup."
---

# /memory-sweep — Weekly Memory Cleanup

Purpose: keep Aston's active memory lean and current. Active memory loads on every session, so stale or duplicated entries cost tokens and risk misdirecting work. This skill reads the memory system, classifies what should stay versus what should be archived, and on Aston's approval moves the approved entries to the archive.

Two hard rules. Nothing is ever deleted, archiving is the only removal path. Nothing is archived without Aston's explicit approval on that specific item. The skill classifies and recommends, Aston decides.

Cadence: an Aston-invoked review, run weekly on Friday afternoon alongside the Friday `/docket` routine.

Workspace root: the current working directory (the `recruiter` folder). Referred to below as ROOT.

## Run these steps in order

### 1. Read the full memory system

Read every active memory file:

- `ROOT/Memory.md` — root scope: standing rules, the scope test, the memory index.
- `ROOT/daily-ops/daily-ops-memory.md` — the rolling daily-ops log.
- Every `ROOT/{Client}/{Position}/memory.md` — role scope.
- Every `ROOT/{Client}/CLAUDE.md` — client-wide standing context. Reviewed for stale facts, rarely archived. (There is no client-level `memory.md`; client-wide facts live here.)

Also read `ROOT/archive/memory-archive.md` if it exists, so the same entry is never archived twice.

Scope note: this skill covers the project memory system only. The Claude Code auto-memory has its own routine (`/consolidate-memory`). Do not touch it here.

### 2. Classify every entry

Walk each dated entry and each standing section. Assign one of three labels using these guardrails.

**Keep in active memory:**

- Standing rules and protocols: voice rules, output paths, the scope test, the memory index.
- Client-relationship and role-profile facts that are still true: HM dynamics, disqualifiers, comp norms, geography, contract dates, interview formats.
- The most recent dated entry for each scope.
- Any entry with a live, unconsumed "Next session" pointer.
- Anything that changes how future work is done.

**Archive (stale or duplicate):**

- Dated session logs whose "Next session" pointer has been consumed or superseded by a later entry in the same file.
- Entries explicitly flagged stale in a brief or in a later memory entry.
- Duplicates: a fact already carried in a higher scope, a standing block, or a skill.
- Completed one-time project work, once its outcome is live in the actual files.

**Ask Aston (do not decide alone):**

- Borderline session logs under about two weeks old on an active role.
- Entries with an unresolved "Next session" pointer and no superseding entry.
- A standing section that looks like a skill duplicate but may carry Aston-specific overrides. Verify against the skill before calling it. If it carries live overrides the skill lacks, it stays.
- The daily-ops log. Treat its entries as Ask Aston unless he has set a standing retention rule.

### 3. Present the review

Show Aston one organized review, grouped:

- **Recommend archive** — the clean stale or duplicate set. For each: source file, the entry header and date, a one-line reason, and the verbatim content so Aston can see exactly what would move.
- **Need your call** — the borderline set, same detail, with the specific question for each.
- **Keeping** — a short list of what stays and why, so the review is complete and Aston can challenge a keep too.

Do not archive anything yet. Wait for Aston to confirm which item numbers go.

### 4. Archive the approved entries

For each approved item:

- Append it to `ROOT/archive/memory-archive.md`, verbatim, under a heading naming its source file. Tag the block with its original date, the archive date (today), and the reason.
- Remove the entry from its source file.
- If a stale entry carried a still-valid rule (for example a correct rule with a stale path), do not drop the rule. Leave a corrected, slimmed version in the active file and archive the old one.

Create `ROOT/archive/memory-archive.md` with an explanatory header if it does not exist. The header states that the file is long-term reference, content is verbatim, and it is not part of the normal session read order.

### 5. Update the index and confirm

- If a position memory file became empty or a scope changed, reconcile the Memory Index in `ROOT/Memory.md`.
- Summarize for Aston: what moved, what stayed, what is still open, and anything worth watching next week.

## Guardrails

- Never delete. Archiving is the only removal path.
- Never archive without Aston's explicit approval on that specific item.
- Preserve archived content verbatim. The archive is a historical record.
- When unsure, classify as Ask Aston, never as Archive.
- A standing rule is not stale just because it is old. Age retires session logs, not rules.
