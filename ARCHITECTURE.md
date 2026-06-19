# ARCHITECTURE — the system at a glance

The README carries the file tree. This is the flow: how a session moves through the system, where work routes, and where the export boundary sits. Boxes marked `[excluded]` live in the working copy and are held out of this public export (see `STATUS.md`).

---

## Routing: a session lands at the brain, then drops into an agent

```
                          ┌───────────────────────────┐
                          │   ROOT BRAIN (CLAUDE.md)   │
                          │  dispatch out · aggregate  │
                          │            in              │
                          └────────────┬──────────────┘
                  routes by domain     │     always-on, any session
            ┌──────────────────────────┼──────────────────────────┐
            ▼                          ▼                            ▼
  ┌───────────────────┐    ┌────────────────────┐      ┌────────────────────────┐
  │   RECRUITER       │    │  CONTENT CREATOR   │      │   KNOWLEDGE LAYER       │
  │   agent           │    │  agent             │      │   (domain-agnostic)     │
  │                   │    │                    │      │                         │
  │ own voice gate    │    │ own voice gate     │      │ capture · retrieve      │
  │ own memory tree   │    │ own memory + posts │      │ inventory · gap · path  │
  └─────────┬─────────┘    └─────────┬──────────┘      └───────────┬────────────┘
            │                        │                             │
            ▼                        ▼                             ▼
   13 skills + sourcing      4 skills + drafting          captures roll monthly
   chain (below)            loop + ICP council            inventory rebuilt per run
```

The brain does two jobs that are the same job from both ends. It dispatches a session outward into the agent that owns the work. It aggregates knowledge inward into a memory tier that no single agent owns.

---

## The sourcing chain: one thesis, two arms, one line

This is the spine of the recruiter agent. Expensive thinking happens once. Everything downstream is a cheap, calibrated reuse.

```
  /research-analyst
  ┌─────────────────────────────────────────────┐
  │ three-engine bake-off  [excluded: utilities] │
  │ Perplexity · OpenAI · Gemini                 │
  │ verify gate · wisdom-of-crowds               │
  └───────────────────┬─────────────────────────┘
                      │ builds ONE durable artifact:
                      │ environment-transfer thesis + Tier 1 competitors
          ┌───────────┴───────────┐
          ▼                       ▼
  /competitor-pitch        /sourcing-strategy
  -strategist              (the FIND:
  (the MESSAGE:            Boolean, channels,
  tier 1-3, hooks)         boards, targeting)
          │                       │
          │  cheap re-entry loops │
          │  (new company folds   │
          │   back into strategy) │
          ▼                       │
  /candidate-engagement ◄─────────┘
  -campaigns
  (the LINE: channel-specific outreach,
   no regenerated hooks)
          │
          ▼
  /candidate-writeups · /candidate-landing-page · /screen-prep
```

---

## The daily loop: data in, objective brief out, memory forward

```
  Mastersheet (Drive)  ──pull──►  /docket  ──►  objective morning brief
  [excluded: live data]          (OpenXML        · Today / This Week / Watch
                                  reader,         · conversion diagnosis
                                  no Excel)       · self-omitting sections
                                     ▲                      │
                                     │                      ▼
                          /market-pulse              daily-ops memory
                          writes signal              [excluded]
                          [excluded: market-intel]         │
                                     ▲                      ▼
                                     └────────────  /end-of-day
                                                    (Loxo screenshot +
                                                     voice dump → tracker
                                                     paste block)
```

The brief ranks on data only. End-of-day sentiment is surfaced as labeled context and never reorders the ranking. Market signal surfaces once, reminds once, then falls silent.

---

## Where the export boundary sits

```
  COMMITTED (this repo)          EXCLUDED (working copy, see STATUS.md)
  ─────────────────────          ──────────────────────────────────────
  all CLAUDE.md routing          real client folders (PII)
  all 17 skill specs             utilities/ (Python, live keys)
  voice gates                    operational memory + market-intel
  published posts                Mastersheet + trackers (binary)
  synthetic AcmeCorp walkthrough drafts in progress
  PowerShell helpers             agents/ + mcp-servers/ (credentials)
```

The committed half is the reasoning: how every piece is specified and why. The excluded half is the live data and the credentials. The split is deliberate, and `STATUS.md` is the key to it.

If a part of this map is something you want to see running rather than described, ask and I will prepare a sanitized cut.
