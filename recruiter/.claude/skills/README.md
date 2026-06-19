# skills

Workflow skills Claude Code loads as project skills for the Recruiter agent.
Each skill is a directory holding a `SKILL.md` (YAML frontmatter `name` +
`description`, then the skill body) plus any helper scripts.

**Single committed location.** Skills live here, at `recruiter/.claude/skills/`,
the project-level path Claude Code auto-discovers. The `.gitignore` carves this
folder out of the otherwise-ignored `.claude/` so the skills travel with the
repo and load after a fresh clone. There is no longer a separate `skills/`
mirror to hand-sync. Add or edit a skill here and it loads. (History: this
folder used to be a git-tracked mirror of a per-machine `.claude/skills/` active
copy, and the two drifting out of sync is what stranded `research-analyst`,
`new-client-report`, and `screen-prep` in May. The monorepo collapsed the two
into this one committed location.)

Note on `candidate-writeups`: the copy here is the full skill. When the
`anthropic-skills:candidate-writeups` plugin is installed it provides the same
capability, so treat the plugin as the source of truth and this copy as the
fallback rather than running both.

## Installed skills

| Skill | What it does |
|---|---|
| `docket/` | Aston's objective morning recruiting brief from the Mastersheet, priority framework, and memory. Includes `read_tracker.ps1` / `decode_and_read.ps1` helpers. Now reads `market-intel/market-signal.md` for its Market Signal section. |
| `market-pulse/` | Scans the competitors Aston already tracks for real market movement (layoffs, RTO, M&A, distress, funding, leadership) and writes sourced, role-tagged signal into `market-intel/market-signal.md` for the docket to surface. Movement scan, distinct from the deep per-role `research-analyst` bake-off. |
| `memory-sweep/` | Weekly review of the memory system, classifies entries keep/archive/ask. |
| `candidate-writeups/` | Short-name alias that forwards to the `anthropic-skills:candidate-writeups` plugin skill. |
| `new-client-report/` | Creates a standardized full-funnel MetaView report for a client, scoped to Aston's own conversations. |
| `screen-prep/` | Builds 5–7 targeted phone-screen questions from the Metaview intake, the Active Jobs JD, and the candidate's resume. |
| `research-analyst/` | On-demand Research Analyst. Disciplined, sourced, multi-pass market/role research with a Research Director brief front-door, 3-point verification, and a challenge function. Builds the environment-transfer thesis + Tier 1 that feed the two operational arms below. |
| `competitor-pitch-strategist/` | ARM 1, the message. Local fork of the `anthropic-skills` skill, extended for Aston's chain. Consumes the research thesis + Tier 1, tiers target companies 1-3, builds the hook library, and runs a single-company quick-hook re-entry for companies found mid-sourcing. Saves to `{Client}/{Position}/pitch-strategy/`. |
| `sourcing-strategy/` | ARM 2, the find. Turns a role into Boolean strings, social channels, job boards, and talent-profile targeting. Day-one ungated pass off the JD, calibrated pass off the thesis + tier map, refine re-entry. Saves to `{Client}/{Position}/sourcing-strategy/`. |
| `candidate-engagement-campaigns/` | The line. Local fork of the `anthropic-skills` skill, extended for Aston's chain and voice. Mode 1, pool campaign off the pitch matrix (HOOK to BRIDGE to VALUE to CTA body, role-calibrated subjects, one tight highlights list, competitor-pool swap table). Mode 2, per-individual re-entry for a one-off candidate not on the target list, gated by a 1-5 signal-strength read. Runs the full `anti_word_guide` voice gate. Saves to `{Client}/{Position}/candidate-engagement-campaign-{date}.md`. |
| `strategic-advisor/` | Trusted advisor and coach. Reads the stakes to set its mode, surfaces biases (Aston's and the model's), and hands the call back. Runs a pre-decision ritual on hard-to-reverse candidate calls and client commitments, plus layered weekly/monthly reviews. Layers into `/docket` and `/end-of-day`. Consults `advisor-profile.md` and `decision-heuristics.md`. |
| `candidate-landing-page/` | Turns a JD + a design reference (company screenshot or URL) into a single self-contained `index.html` candidate landing page: hero hook → About the company → About the role → Who's a fit → Comp/benefits → Apply CTA, with the company's visual design system lifted from the reference. Multi-role pages get a dropdown selector. Ships with `template.html` (the design-tokenized scaffold). First built on Altumint, 2026-06-14. |

## Conventions

- One directory per skill, named to match the frontmatter `name`.
- Helper scripts sit alongside the `SKILL.md` that calls them.
- Unbuilt skill drafts live in `Archive/` until they are promoted into a full
  skill directory here.
