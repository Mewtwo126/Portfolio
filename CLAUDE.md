# AI-OS — Claude Context

This is the operating system for Aston's professional life. It is one roof over what used to be separate repos: the recruiting practice, the content practice, and the long-term memory that crosses both.

A session lands here first. The root brain does two things, and they are the same job seen from both ends. It **dispatches outward**, routing the session into the domain agent that owns the work. It **aggregates inward**, holding the knowledge layer that no single agent owns. The agents are domain-deep and self-contained. The brain is domain-agnostic and connective. Read this file, route to the agent, and let that agent's own `CLAUDE.md` take over from there.

---

## The two agents

Each agent is a self-contained workspace with its own voice, skills, and memory protocol. When the work is clearly in one domain, drop into that workspace and load its `CLAUDE.md` before acting. That file is the source of truth for everything inside it. This table only points the way in.

| When the work is | Go to | The agent owns |
|---|---|---|
| Recruiting: client management, sourcing, outreach, intake, screens, write-ups, the docket, market and competitor intel, strategic advising on searches | `recruiter/` (the **Recruiter**) | Full-cycle recruiting workflow, the per-client/position memory tree, the tooling- and market-intel agents. Skills live at `recruiter/skills/`. Index: `recruiter/CLAUDE.md` |
| Content: drafting in Aston's voice, LinkedIn posts, performance analysis, proactive idea generation, the ICP council | `content-creator/` (the **Content Creator**) | LinkedIn drafting loop, the post tracker, voice gate, idea generation. Skills live at `content-creator/.claude/skills/`. Index: `content-creator/CLAUDE.md` |

Each agent carries its own voice rules and its own `anti_word_guide.md`. Do not apply one agent's voice gate to the other's output. Load the gate that belongs to the workspace you are in.

---

## The knowledge layer (always on)

This is the shared memory tier. It is domain-agnostic by design: it captures, classifies, maps, and retrieves what Aston knows regardless of which agent the knowledge came from. These skills fire from anywhere, in any session, no matter which workspace is active. Memory is not domain-bound, so neither are these.

When a trigger phrase is detected, invoke the corresponding skill. This is the resolver entry for the root-level knowledge skills.

| Trigger phrases | Skill |
|---|---|
| "capture this", "add a note", "log this", "save this idea", "quick capture", "note to self", "remember this" | `/capture` |
| "tag my captures", "clean up tags", "retag", "organize captures", "tag review" | `/tag` |
| "update my inventory", "what do I know", "skills inventory", "map my skills", "rebuild inventory", "where do I stand" | `/skills-inventory` |
| "gap analysis", "what am I missing", "analyze gaps", "compare to target", "skills gap", "what do I need to learn" | `/gap-analysis` |
| "build a learning path", "learning plan", "how do I close these gaps", "study plan", "what should I learn next", "prioritize my gaps" | `/learning-path` |
| "log my progress", "mark this done", "I finished", "update my progress", "track this", "I completed", "I practiced", "I applied this" | `/progress-track` |
| "find what I know about", "what have I captured on", "search my notes", "recall", "what do I know about", "pull up my notes on", "retrieve" | `/retrieve` |
| "sync", "pull from sources", "update from repos", "import thoughts", "sync food for thought", "pull latest" | `/sync` |

`/sync` is the bloodstream between the layers. It reads `sources.md`, pulls open threads up from each agent's own `food-for-thought.md` and memory files, and surfaces them for import into the shared holding pen here. The agents produce domain knowledge. The brain decides what graduates into cross-domain memory.

---

## Data file map

| File | Owned by | Purpose |
|---|---|---|
| `knowledge-base/captures/YYYY-MM.md` | `/capture` | Raw capture entries, monthly rolling |
| `knowledge-base/inventory.md` | `/skills-inventory` | Current skill map, overwritten on each run |
| `knowledge-base/progress-log.md` | `/gap-analysis`, `/learning-path`, `/progress-track` | Rolling dated log of analysis runs and progress |
| `knowledge-base/learning-paths/*.md` | `/learning-path` | One file per active learning path |
| `food-for-thought.md` | `/sync` + manual | Open threads aggregated from both agents |
| `sources.md` | Manual | Sync source config: which agent subfolders and files to pull from |

---

## Standing rules

- A session reads this file first, routes to the agent that owns the work, then loads that agent's `CLAUDE.md`. The agent's file overrides this one inside its own domain.
- No skill writes to disk before the user gives a green light on a correction pass.
- `/skills-inventory` is the only skill that overwrites `inventory.md`. All others append or check off.
- `Deep` tier in the inventory requires the user to confirm real-world application — a capture alone never earns it.
- Captures are surfaced verbatim by `/retrieve`, never paraphrased.
- `/sync` imports threads from the agent subfolders but does not delete from the source. Graduation out of `food-for-thought.md` is the user's call.
- `food-for-thought.md` is a holding pen, not an archive. Resolved threads are removed, not accumulated. A resolution that is cross-domain lands here; a domain-specific one graduates back into that agent's own files.

---

*Forward note: the division of labor between brain and agents is the seam where dedicated sub-agents would eventually slot in (a dispatcher, per-domain workers). That is ahead of where this monorepo is today. Named here only so the structure is built to receive it later, not to be built now.*
