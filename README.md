# AI-OS

**Aston Rankins** · Senior Talent Consultant, ORS Partners

An operating system for a recruiting practice. One monorepo, two domain agents, a shared knowledge layer. The system runs full-cycle recruiting across multiple client engagements, manages a LinkedIn content practice, and maintains a self-updating skill inventory, all through natural language routed by a root brain into the agent that owns the work.

---

## Start here

This repository is a **portfolio-safe export**. Real client data, operational memory, and code holding live keys are excluded by design. Three files map what's here against what runs in production:

- **[STATUS.md](STATUS.md)** — what runs today, what's synthetic, what's excluded and why.
- **[ARCHITECTURE.md](ARCHITECTURE.md)** — the system at a glance: routing, the sourcing chain, the daily loop, the export boundary.
- **[DECISIONS.md](DECISIONS.md)** — the design calls behind the system and the trade-offs each one accepted.

---

## Architecture

```
AI-OS/
│
├── CLAUDE.md                        Root brain — routing contract + knowledge layer
│
├── recruiter/                       Recruiter agent
│   ├── CLAUDE.md                    Agent brain: trigger map, memory protocol, voice gate
│   ├── .claude/skills/              13 skills (see below)
│   ├── recruiting-playbook.md       Full-cycle process, priority framework, role taxonomy
│   ├── Research Engine Routing.md   Multi-model research routing (Perplexity / Grok / Gemini)
│   ├── advisor-profile.md           Strategic advisor posture + bias library
│   ├── decision-heuristics.md       Decision frameworks, gut-check guardrails
│   ├── anti_word_guide.md           Voice gate: banned words, patterns, pre-output checks
│   └── AcmeCorp/                    Example client engagement ↓
│       └── Senior Software Engineer/
│           ├── memory.md                    Position-level memory
│           ├── research/research-2026-05-16.md   /research-analyst output
│           ├── outreach campaigns/               /candidate-engagement-campaigns output
│           └── Candidate Landing Page/index.html  /candidate-landing-page output
│
├── content-creator/                 Content Creator agent
│   ├── CLAUDE.md                    Agent brain: voice gate, ICP calibration, drafting loop
│   ├── .claude/skills/              4 skills (see below)
│   ├── content-playbook.md          Content strategy + publishing workflow
│   ├── voice-calibration.md         Voice calibration reference
│   ├── anti_word_guide.md           Voice gate (stricter than recruiter version)
│   └── 3_published/                 Published LinkedIn posts — real output
│
└── knowledge-base/                  Shared memory layer (domain-agnostic)
    ├── captures/                    Monthly rolling capture files
    ├── inventory.md                 Skill map, depth-tiered, rebuilt per run
    └── learning-paths/              One file per active learning path
```

---

## Skills

Skills are Claude Code slash commands — defined, documented workflows that trigger on natural language from inside each agent's workspace. Not prompts. The judgment, sequencing, and guardrails that turn a voice-dump into a deliverable.

### Recruiter (`recruiter/.claude/skills/`)

| Skill | Purpose |
|---|---|
| `/research-analyst` | Multi-model market research. Bake-off across Perplexity, Grok, Gemini. Outputs: comp benchmarks, supply/demand signal, environment-transfer thesis. Feeds intake, pitch, and outreach. |
| `/intake-prep-advisor` | Pre-intake consulting brief. Converts research output into a strategy for the HM meeting — market expert posture, not order-taker. |
| `/competitor-pitch-strategist` | Competitor tiering by urgency (RTO, freeze, distress, funding). Builds the hook library. Message arm of the sourcing chain. |
| `/sourcing-strategy` | Boolean, channels, boards, talent-profile targeting off the research thesis. Find arm of the sourcing chain. |
| `/candidate-engagement-campaigns` | Multi-channel outreach (InMail, Indeed, email) using HOOK → BRIDGE → VALUE → CTA. Pulls angles from the pitch matrix. Personalization swap table per competitor pool. |
| `/candidate-landing-page` | Self-contained HTML candidate page. Lifts company visual design from a URL or screenshot, writes copy in recruiter voice, outputs a deployable `index.html`. |
| `/candidate-writeups` | Candidate submittals in Standard or Complex format, calibrated to the JD's critical qualifiers. |
| `/screen-prep` | Pre-screen brief: what to probe, what to validate, what signals to watch for. |
| `/docket` | Morning brief from the Mastersheet and memory. Objective priority ranking — data only, no sentiment. Time-blocked day plan. |
| `/end-of-day` | EOD capture from ATS screenshot + voice dump. Produces the Daily Tracker paste block, logs to memory for the next docket. |
| `/strategic-advisor` | Advisor mode. Proactively fires on hard-to-reverse calls. Surfaces biases, reads stakes, hands the call back. |
| `/market-pulse` | Light competitive scan: layoffs, RTO moves, funding, leadership changes. Two lanes: competitor movement and client market. Feeds docket and Strategic Advisor. |
| `/memory-sweep` | Weekly cleanup. Classifies memory entries as keep / archive / ask, moves stale context out. |

### Content Creator (`content-creator/.claude/skills/`)

| Skill | Purpose |
|---|---|
| `/linkedin-post-drafter` | Drafts from a voice dump. Runs a full voice gate (banned words, rhythm, register) before any output. |
| `/content-idea-generator` | Proactive idea pitching from what I've actually built and shipped. Writes a ranked digest on schedule. |
| `/post-performance-analyzer` | Reads the Post Tracker, surfaces what topics, formats, and audiences are landing. Feeds the next draft. |
| `/icp-council` | Final audit. Three-model council (Grok, Gemini, OpenAI) chaired by Claude. Assesses direction fit for senior TA/HR readers. Judges direction, never rewrites. |

---

## Memory model

Two-tier everywhere, by design.

**Recruiter**
- `Memory.md` — workflow-wide: standing rules, calibration history, the canonical position index
- `{Client}/{Position}/memory.md` — position-grain: search calibration, pipeline state, competitor intelligence, HM feedback
- `{Client}/CLAUDE.md` — client-level: comp bands, submission rules, contacts, competitor roster

**Content Creator**
- `Memory.md` — curated: confirmed voice corrections, audience insights, format learnings
- `3_published/` — the post record, source of truth for `/post-performance-analyzer`

**Shared knowledge layer**
- Captures → tagged, rolled monthly
- Skill inventory — depth-tiered (Aware / Practiced / Deep), rebuilt per `/skills-inventory` run
- Learning paths — active study plans generated from gap analysis

The agents produce domain knowledge. The root brain decides what graduates into cross-domain memory.

---

## Autonomous agents

Three agents run on schedule without being invoked:

**`market-analyst`** — Keyed to EOD. Reads open searches, runs a `/market-pulse` scan, refreshes per-client competitor rosters, flags searches that warrant a Strategic Advisor review. Data producer only.

**`tmm` (Tech Monitoring Manager)** — Daily. Reads the session record, classifies friction as tooling / user / capability, reports up.

**`tpm` (Technical Product Manager)** — Weekly. Ingests feedback, spawns TMM live, scans market for tooling signal (MCP registry, GitHub, Perplexity, Grok), ships a propose-only report. Never installs or edits.

---

## The AcmeCorp engagement

`recruiter/AcmeCorp/` is a complete client engagement showing what each skill produces end-to-end:

- Position memory with search calibration log and competitor intelligence
- `/research-analyst` output: environment-transfer thesis, comp benchmarks, sourcing hypothesis
- `/candidate-engagement-campaigns` output: multi-channel campaign with competitor-pool personalization swap table
- `/candidate-landing-page` output: open `Candidate Landing Page/index.html` in a browser

---

## Why the architecture is built this way

Most AI implementations in recruiting automate the administrative layer: scheduling, ATS logging, job posting. That is not the leverage point.

The leverage is in judgment: reading a market correctly, building a sourcing thesis the HM hasn't seen before, knowing when to push back on a comp band, recognizing when a search is structurally broken before the client does. That is where a recruiter either adds value or doesn't.

This system handles the analytical scaffolding — research synthesis, competitor tiering, outreach structuring, voice gate enforcement — so the judgment calls stay with the person who has the context to make them. The system is opinionated about process. It is silent on outcome. It informs, surfaces bias, and hands the call back.

---

aston.rankins@gmail.com
