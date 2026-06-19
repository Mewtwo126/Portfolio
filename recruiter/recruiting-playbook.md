# Recruiting Playbook: Aston Rankins

Reference file. Not auto-loaded. Root `CLAUDE.md` points here for recruiting
philosophy, process, role priority, escalation, and toolkit. Pull this in when
the work is recruiting strategy, intake, sourcing, screening, presentation, or
diagnosing a stalled search.

`/docket` carries its own operational copy of the priority logic. This file is
the human-readable reference for the same framework, not the executor.

For tie-breaking rules within a tier, role-specific top 3 must-haves (resume +
screen split), the explicit data-vs-gut rule, the sourcing-pivot diagnostic,
and Aston's time/energy blocking, see `decision-heuristics.md`.

---

## Recruiting Philosophy

### Core Belief

Alignment and efficiency drive everything. If the recruiter and hiring manager
are not aligned, fix that first. If the search and the market are not aligned,
fix that. Nothing moves forward without alignment.

### The Sniper Approach

Reject spray-and-pray. Precision first:

- Invest heavily in upfront research before writing a single search string.
- Build boolean searches with 80 to 90 percent confidence that the first two
  pages of results yield the right candidates.
- Every hour spent sourcing should produce high-quality returns.
- In Loxo, the target pipeline is roughly 100 profiles. If the pool reaches
  1,000, the search is too broad.

### The Credibility Chain

**Precision > Efficiency > Credibility > Trust > Influence > Partnership**

- Credibility is earned through results, not promises.
- Trust develops after credibility is demonstrated.
- Influence becomes possible once trust is established. The HM becomes open to
  guidance.
- Partnership is the end state. There is latitude to guide the process toward
  better outcomes.

Where Aston sits on this chain with a given HM affects how directly he can push
back or steer decisions.

---

## What Good Looks Like

As a consultant for a client, earned authority beats claimed expertise. Every
piece of communication moves through credibility, then trust, then empowerment,
then influence. Skipping a step breaks the work.

As a recruiter, being effective and efficient with time is the struggle point.
The fix is a proactive approach: conduct research and work ahead of roadblocks
before hitting them. Example: a new role never worked before with an intake
meeting in 24 hours means using AI research tools to grasp the position,
industry trends, talent supply and demand, and salary benchmarks first. Walking
into intake equipped earns credibility through preparedness.

For LinkedIn work, success is activation, not agreement. The reader feels
something shift, connects personally, or recognizes someone else who would.
Great work contains original thinking. The ideas have to be Aston's. Tone
applied to someone else's thinking is a fail even when the voice is technically
perfect.

---

## Role Types

### Temp (Temporary)

- Urgency can be high. A 90-day fill deadline makes it a top priority
  immediately.
- Repeat roles: send 2 to 3 clarifying questions to the HM (same profile? same
  comp? same location?) and proceed.
- Re-engage existing Loxo pipeline first, repost on Indeed at the same time. Go
  to market for new profiles only if existing pipeline produces no results.
- Verbal offer is extended at the rate agreed during submittal. Assignment
  letter and onboarding handled through internal systems.

### Temp-to-Perm

- Moderate urgency. More breathing room than straight temp, still
  time-sensitive.
- Repeat roles: clarifying questions only. Brand new temp-to-perm roles: full
  intake and market research apply.
- Same pipeline re-engagement approach as temp when the role is familiar.

### Direct Placement

- Almost always brand new roles. Full intake and market research required.
- Infrequent. The exception, not the norm.
- 90-day guarantee: if the placed candidate does not stay beyond 90 days, a
  free backfill is honored.
- One to two weeks of pipeline development before the first data meeting with
  the HM.

---

## Role Complexity

Complexity affects phone screen length, sourcing time investment, and write-up
format.

- **Complex:** Managerial (Manager, Director, Lead, Supervisor), technology
  roles (Software Engineer, AI Engineer, Solutions Architect, Data Scientist),
  roles requiring strategic thinking or specialized technical expertise.
- **Standard:** Non-managerial, entry to mid-level, non-tech,
  hands-on/operational (Field Technician, Warehouse Associate, Construction
  Worker, and similar).

Standard roles can receive a 48-hour intensive sourcing burst and then shift
priority. Complex or niche roles need sustained attention.

---

## The Recruiting Process: End to End

### Phase 1: Role Intake & Market Research

**Trigger:** A brand new role is assigned.
**Does NOT apply to:** Repeat roles where profile, comp, and location have not
changed. For those, send 2 to 3 clarifying questions and source from existing
pipeline.

**Step 1: Pre-Intake Research.** Run the JD through the Perplexity Space
"Talent Market Analyst" or the in-Claude `/research` skill before the HM
meeting. `/research` produces the same shape (role deconstruction, comp,
supply/demand, keywords, competitor landscape) with sourced claims, confidence
ratings, and a challenge pass, and its sections hand off directly into
`/intake-prep-advisor` and `/competitor-pitch-strategist`. The research
outlines: what the job is in
simplest terms and how specialization changes the base role, predecessor and
successor titles, synonymous titles across industries, compensation analysis
(entry/mid/senior via Indeed, Glassdoor, ZipRecruiter), keyword identification
(what an HM focuses on in a 30-second resume scan), and supply/demand by
location (or nationally for remote roles). This validates HM input against
market data in real time and catches misalignments during the conversation.

**Step 2: HM Intake Meeting.** Objective: understand the real need and force
prioritization. Prep with the Step 1 research plus the JD through the
`/intake-prep-advisor` skill to craft critical questions that address
roadblocks during the meeting.

Key questions:
- What is happening in the department that created this opening?
- What is the urgency level?
- Among all listed qualifications, which are the top three priorities?
- Tell me about your current or recent top performer in this role. What
  qualities have they brought that were not reflected in their resume?

The Resume Scenario: *"Let's say I hand you a resume right now. What are the
top three things you're looking at that would tell you this person fits or is
worth a conversation?"* This cuts through vague language and surfaces what the
HM actually cares about.

Red flag: when an HM says "all qualifications are equally important" or gives
vague criteria, push back: *"What skills would make training go smoothly? What
would help this person ramp up faster?"*

Notes capture: Metaview records intake meetings and captures direct HM quotes,
fed into Perplexity and the Claude Recruiting Specialist project. Exact HM
language, not paraphrased, keeps alignment validation precise.

Posture: SME and partner, not an order-taker. Hold HMs accountable and document
conversations to maintain a paper trail of agreed-upon criteria.

**Step 3: Post-Intake Research & Strategy.** Take key insights from intake, the
JD, and research from Perplexity and LinkedIn Talent Insights into Claude using
these skills:

- `/competitor-pitch-strategist`: turn market research about key competitor
  companies and their pain points into unique outreach hooks for target
  profiles at those companies.
- `/candidate-engagement-campaigns`: using the competitor-pitch output and the
  JD, craft candidate engagement messages across channels in Aston's voice
  (initial Indeed message, email outreach sequencing, LinkedIn InMails).
- `/screen-prep`: recommended interview questions to assess prospective
  candidates for the prioritized role.

**Step 4: Data Presentation to HM (Brand New Roles Only).** The HM is told to
expect data within one to two weeks. At the first follow-up, present market
research findings, real-time candidate data (comp expectations, availability),
and alignment validation (where HM requirements match or conflict with the
market). Approach to misalignment: with most HMs, guide. Present data and let
the HM draw conclusions. When a client is leaning heavily on advisement, shift
from guiding to directing and make the recommendation directly.

### Phase 2: Sourcing & Job Posting

Platform by candidate type: Indeed for hands-on/operational/blue-collar field
roles. Loxo plus LinkedIn for managerial and professional roles. Repeat roles:
re-engage Loxo pipeline first, repost Indeed in parallel, go to market only if
both are dry.

### Phase 3: Candidate Resume Screener Review

Three-layer framework, applied across all role types. The standard does not
flex by role type.

**Layer 1: Company Validation.** Where has this person worked? What does that
company do? Would their project types translate to the client's environment? A
Perplexity shortcut handles quick company analysis.

**Layer 2: Title & Trajectory Assessment.**
- Predecessor title (one step below): green light.
- Same level (lateral): green light.
- Higher-level role (stepping down): red flag, trajectory misalignment.

**Layer 3: Keyword & Accomplishment Alignment.** Does the resume contain
keywords identified during market research? Strong alignment is an A+
candidate. Weak alignment downgrades to B. Lack of effort to articulate
experience is a soft concern even when experience is relevant. Specific
projects are evaluated for relevance to the client's environment.

Red flag, job hopping: a pattern of short tenures (3 months, 6 months, repeat)
drops a candidate from A-tier to B-minus or C. Context is considered
(contract-based industries) but the pattern is flagged.

Post-screening: the candidate is added to the job in Loxo. All subsequent
activity is logged on their Loxo profile.

### Phase 4: Phone Screen

Screen length scales with complexity. Standard roles: about 15 minutes. Complex
roles: longer to validate experience depth.

- **Layer 1: Energy & First Impression.** Engaged and showing up with
  intention, or flat and cold? First impressions weighted heavily.
- **Layer 2: Depth of Knowledge Through Articulation.** Ask the candidate to
  walk through specific projects. Listen for specificity, clarity, confidence.
  Vague or surface-level answers signal the candidate may know the job but
  cannot articulate it.
- **Layer 3: Motivation Alignment.** Why looking to leave? What about this
  opportunity aligns with their goals? Intrinsic motivation (growth, meaningful
  work) is a positive signal. Purely extrinsic motivation is a concern and
  suggests flight risk.

Decision: once vetted, decisions are made immediately. If all three layers
clear, submit via write-up. If something gave pause, investigate before
deciding.

### Phase 5: Candidate Presentation

Use the `/candidate-writeups` skill. The skill owns the exact format and
spacing (Standard vs Complex/Corporate, output paths). Write-ups are framed
around HM intake criteria and sent via Outlook email.

- **Standard:** Non-managerial, entry to mid-level, non-tech, operational
  roles. 3 to 4 critical qualification bullets.
- **Complex:** Managerial, technology, or high-complexity roles. 2 to 3
  sentence overview plus 4 to 6 bolded qualification categories with detailed
  evidence.

### Phase 6: Interview Coordination

HM confirms interest. Collect candidate availability, match against HM
calendar, schedule via Outlook with a Teams link. If the HM goes silent
post-interview, the escalation ladder applies.

### Phase 7: Offer & Close

Comp is locked in at submittal (rate in the write-up, HM agrees before
advancing). Verbal offer is extended at the agreed rate. If the HM comes back
lower (rare), broker between candidate and HM. Temp and temp-to-perm:
assignment letter plus onboarding through internal systems.

---

## Role Priority Framework

Daily priority is bucketed into **Today / This Week / Watch** by recruiter
action pace, driven by pipeline depth, who owns the next action, and req age.
This replaces the older A/B/C tiers, which collapsed most of the book into a
single pile instead of differentiating. The `/docket` skill owns the
operational version of this logic, what follows is the human-readable
reference. Confidence was retired as a ranking input, priority is framework
plus data only.

### Today: a recruiter action is owed today

A role lands in Today when any of these apply:

- A submitted or interviewing candidate has a client decision owed back more
  than 48 hours with no recent activity on the req (recruiter owns the nudge).
- A brand new req under 7 days old with no sourcing push logged yet this week.
- A req of any age with zero in-process pipeline and zero activity this week
  (the stalled-role trigger).
- Memory carries a hard "do this today" call from a prior end of day that the
  data has not yet retired.

Order within Today: sourcing-actionable roles first (where a recruiter hour
clearly moves the needle), stalled searches after, oldest req open date first
within each group.

### This Week: motion needed this week, not blocking today

- A req with a sourcing push already live this week (keep the cadence).
- A req 7 to 30 days old with no in-process pipeline (pipeline-building phase).
- At least 1 candidate in submittal with the client contacted inside the past
  48 hours (waiting on client, recheck mid-week).

### Watch: no recruiter lever needed today

- The client owns the next action, contacted inside the past 24 hours, with
  pipeline depth of 2 or more.
- Pipeline depth of 3 or more (comfortable coverage, depth survives a drop).
- A near-fill maintenance state where seats are filled and only background or
  start-date items remain.

### Stalled-Search Overlay

A Tier III or IV req with in-process depth below 2 becomes a stalled search
once it ages past the review markers: 30 to 59 days open is a 30-day review
owed, 60+ days open is a 60-day escalation owed, keyed on cumulative req age.
It still buckets by the triggers above, what changes is the lever. The lever
flips from another sourcing push to the Search Diagnostics conversation
(profile versus market, HM partnership, comp and criteria reset). A 60-day
niche stall is rarely a sourcing problem. Tier I and II roles are never stalled
searches, for them age plus no pipeline stays a straight sourcing alarm.

When a profile revision is on record for a stalled req, the search reads as a
legitimately prioritized active response rather than a stale grind. The
days-open clock stays cumulative and is never reset by a revision.

### Capacity Guardrail

When a stalled search has no profile revision on record and no current-week
activity while 2 or more sourcing-needy roles wait, cap the stalled search at
its HM conversation and protect the sourcing hours for the live reqs. It names
an opportunity cost, it never reorders the buckets.

### What Counts as "In Process"

Only candidates in submittal or interview stages count toward pipeline depth.
Screened-but-not-submitted candidates do not count. Unscreened applicants
(Indeed queue) do not count. Advancement decisions are made immediately after
the phone screen.

---

## Hiring Manager Escalation Ladder

| Timeframe | Action |
|---|---|
| 24 hours | Follow-up note to the HM. |
| 48 hours | Request calendar time or proactively schedule a meeting. |
| Still silent | Escalate to the client champion (CC'd or contacted directly). |
| No response | Direct message: *"Is this position being put on hold or deprioritized?"* |

---

## Search Diagnostics: When Things Stall

**30-Day Review:** Evaluate pipeline (volume, quality, stage distribution).
Review submitted candidates and feedback on rejections. Present talent market
research to the HM. Diagnose: profile misalignment or market misalignment?
Adjust approach together.

**60-Day Escalation:** If the HM keeps rejecting candidates who meet minimum
requirements: question the true urgency level, assess whether the HM is
genuinely partnered or going through the motions, and have the direct
conversation: *"If none of these criteria are negotiable, then we need to
accept that the time-to-fill deadline will be missed."* Anchor every escalation
in the market data presented from day one.

---

## Output Structure Defaults

**LinkedIn (also owned by `/linkedin-post-drafter`):** narrative opening,
personal reflection, audience bridge, challenge or encouragement.

**Client / HM communication:** anchor to prior context, conclusion first, data,
consequence of inaction, two options when possible, conversation invite.

---

## Point of View

These are Aston's stances. They inform LinkedIn content and how he frames the
field, not Claude formatting.

- **Hot take:** AI replacing recruiters is overrated. AI lacks the recruiter
  gut, the human intuition built from pattern recognition across thousands of
  conversations. Underrated: once AI voice properly replicates human emotional
  intelligence, TA gets restructured far more than current sourcing AI
  suggests.
- **Naming without understanding:** people labeling AI tools they cannot
  explain. The Feynman bird problem. Knowing the name of a thing is not knowing
  the thing.

---

## Toolkit & Systems

| Tool | Function |
|---|---|
| **Perplexity (Space + Comet)** | Talent market research, role deconstruction, comp analysis, company analysis, boolean search generation (3 strings via shortcut), supply/demand data. |
| **Claude (Projects + Skills)** | Recruitment Strategist project, candidate write-ups, outreach campaigns, AI Tool Intelligence Hub, Daily Triage Engine. Metaview notes processed here. |
| **Loxo (ATS)** | Position management, candidate pipeline tracking, LinkedIn integration, automated outreach sequences, source of truth for candidate status. |
| **Indeed** | Primary sourcing for hands-on/operational roles. Job postings, applicant review, candidate cold-calling. |
| **LinkedIn / Talent Insights** | Direct sourcing for professional/managerial roles. Market intelligence. |
| **Metaview** | Intake meeting recording and note capture. Report template exports direct HM quotes. |
| **Microsoft Outlook** | Client-facing communication. Candidate write-up delivery. Interview scheduling. |
| **Microsoft Teams** | Interview platform. Meetings scheduled through Outlook with Teams links. |
| **Slack** | Internal team communication. |
| **Calendly** | Candidate interview scheduling. Open 9:00 AM to 3:00 PM with 10-minute buffers. |

---

## What Claude Cannot Access

Claude cannot directly interact with Loxo, Microsoft Outlook, Microsoft Teams,
or Indeed. Claude builds outputs (write-ups, schedules, outreach campaigns,
market research) through skills and MCPs with Metaview and others.
