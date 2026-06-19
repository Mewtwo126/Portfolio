# STATUS — What's in this repo, what isn't, and why

This repository is a **portfolio-safe export** of AI-OS, a system I run in production for live recruiting and content work. It is not the full working copy. Real client data, operational memory, and the code that holds live API keys never enter a public repo, so they are excluded by design (see `.gitignore`). This file draws that boundary in the open so nothing here reads as a claim I can't back.

Read it as the map between what the skill specs describe and what you can actually open in this export.

---

## 1. What runs in production today

These are in daily use in the live copy. The specs that drive them are committed here in full, so you can read exactly how each one works even where the data it runs against is held back.

- **The Recruiter agent** — full-cycle workflow across real client engagements. Routing, memory protocol, and voice gate are in `recruiter/CLAUDE.md`.
- **`/docket`** — the objective morning brief. Reads a live Google Drive Mastersheet through a deterministic OpenXML reader, ranks the book, and self-omits sections that have nothing new. Spec: `recruiter/.claude/skills/docket/SKILL.md`. The two PowerShell helpers it calls are committed.
- **`/research-analyst`** — the three-engine deep-research bake-off (Perplexity, OpenAI, Gemini) with a verification gate and a wisdom-of-crowds aggregation pass. Spec committed in full. The orchestrator code is excluded (see section 3).
- **The sourcing chain** — `/research-analyst` to `/competitor-pitch-strategist` and `/sourcing-strategy` to `/candidate-engagement-campaigns`. All four specs committed.
- **The Content Creator agent** — drafting loop, voice gate, ICP council. Three published LinkedIn posts are committed as real output under `content-creator/3_published/`.
- **The shared knowledge layer** — capture, retrieve, inventory, and gap analysis skills, routed from the root `CLAUDE.md`.

## 2. What is synthetic in this export

- **`recruiter/AcmeCorp/`** is a synthetic stand-in for a real engagement. It exists to show what each skill produces end to end without exposing a client. The structure, the outputs, and the landing page are representative of the real work. The names and numbers are invented. It is labeled here so it is never mistaken for a real placement.

## 3. What is excluded, and why

Everything below lives in the working copy and is held out of this export on purpose. The reason matters more than the list.

| Excluded | Why |
|---|---|
| Real client folders (AllianceHCM, Altumint, Brubacher, Carpenter, Deloitte, Peirce, Sanborn, National) | Client PII and live search context. These never belong in a public repo. |
| `recruiter/utilities/` (the Python: bake-off orchestrator, the per-engine deep-research legs, people-search, `md_to_docx`) | Holds live API keys and machine-specific paths. A sanitized exemplar is being prepared for this export (see section 4). |
| `recruiter/Memory.md`, `recruiter/daily-ops/`, `recruiter/market-intel/`, `recruiter/tooling-intel/`, `recruiter/experiment-log.md`, `recruiter/food-for-thought.md`, `recruiter/personal-cadence.md` | Operational memory carrying live client and search context. |
| `recruiter/agents/`, `recruiter/mcp-servers/` | Autonomous-agent configs and server wiring with credentials. |
| Binary trackers (`*.xlsx`, `*.csv`, `*.docx`, `*.pdf`) | The Mastersheet and the LinkedIn Post Tracker carry live data. |
| `content-creator/1_inbox/`, `content-creator/2_drafts/` | Drafts in progress. Published posts are included. |

The exclusion list is the point. A recruiter who pushes client PII to a public repo to look impressive is the wrong hire. The boundary is the signal.

## 4. What's being added to this export (in progress)

The work to make this export verifiable, tracked so the gap is honest:

- [ ] A sanitized utility exemplar (keys and paths stripped, real invocation, sample redacted output) so the bake-off and research code can be read and reasoned about, not just described.
- [ ] One anonymized real engagement with a single defensible outcome metric, sitting beside the synthetic AcmeCorp walkthrough.
- [ ] `DECISIONS.md` — the why behind the system's sharpest design choices.
- [ ] A top-level architecture diagram.

---

If you are reviewing this and want to see something specific that lives behind the export boundary, ask. I can walk you through the live copy or prepare a sanitized cut of any piece you want to inspect.
