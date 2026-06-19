**Last Version Update: 2026-06-06**

This is the model and search selection guide. It tells you which MCP engine and
which model to reach for, how to keep token cost in check, and what to do when an
engine fails. Load it whenever you run `/research analyst` or
`/competitor-pitch-strategist`, or whenever Aston asks any market intelligence 
questions.

This is a living document. We are in an experimental stage, so the rules below
are first drafts we sharpen through trial and error. When a routing call proves
wrong, fix it here and date the change in the changelog at the bottom.

---

## The three engines (verified, not assumed)

Every capability below was confirmed against the live tool schemas. Perplexity
and Grok re-confirmed 2026-06-06. The Gemini row was re-cut 2026-06-06 after the
server was swapped from the old gemini-cli MCP to the current remote Gemini MCP,
which exposes different tool names and a new async deep-research tier (see
changelog).

**The grounded bake-off trio is Perplexity + OpenAI + Gemini (changed 2026-06-10, OpenAI replaced Grok).** Grok stays wired and first-class, but for its real moat (the gated `search_x` social pulse), not as a general grounded leg. See the Grok section below.

| Engine | Live tools | What it's genuinely good at | Its moat |
|---|---|---|---|
| **Perplexity** | `perplexity_search`, `perplexity_ask` (Sonar Pro), `perplexity_reason` (Reasoning Pro), `perplexity_research` (Deep Research) | Purpose-built grounded web search with clean numbered citations and recency / domain / context knobs | Default web engine. Cleanest source traceability. The deep-research tier. |
| **OpenAI** | bake-off leg `utilities/openai-deep-research/openai_deep_research.py` (Responses API, `gpt-5.1` + `web_search` tool, reasoning effort high). MCP `mcp__openai__ask`/`chat` are UNGROUNDED (chat/completions, no web, no citations) and are the ICP-Council seat, NOT a research path. | Strong reasoning over a grounded web search, real `url_citation` annotations, synchronous and fast | Grounded reasoning leg. The third independent web-grounded read in the trio. |
| **Gemini** | `gemini-query` (model + thinking-level select), `gemini-search` (Google-grounded), `gemini-deep-research` → `gemini-check-research` → `gemini-research-followup` (async deep-research tier), `gemini-analyze-document` / `gemini-extract-tables`, `gemini-analyze-url`, `gemini-brainstorm`, plus context caching and image / video / audio gen | Large-context synthesis, document and URL ingestion, and now a true async deep-research tier of its own | Swallowing a big corpus (several reports, a JD plus resumes) and reasoning across all of it. Deep-research second opinion. |
| **Grok (XAI)** _(social lane, NOT in the grounded trio)_ | `search_x`, `search_web`, `ask`, `brainstorm`, `chat`, plus the leg `utilities/grok-deep-research/grok_deep_research.py --include-x` | Real-time X / Twitter search with handle and date-range filters | `search_x`. Real-time social pulse nothing else here can touch. |

---

## Decision rules (the spine)

### Deep Intelligence Research (Talent, Competitor or Market) 

When `/research analyst` is invoked to support Mode A (intake one-pager, competitor intelligence, Talent market research) the default is **run the same deep research with reasoning set independently on Perplexity, OpenAI, and Gemini, then you (Claude) will act as the auditor**: aggregate into one report. All three legs are direct-API, file-backed scripts under `utilities/{engine}-deep-research/`, fired in parallel by `utilities/bakeoff-orchestrator/run_bakeoff.py`. Perplexity runs `sonar-deep-research`, OpenAI runs `gpt-5.1` + `web_search` on the Responses API, Gemini runs `gemini-3.1-pro-preview` with Google Search grounding. (OpenAI replaced Grok in this trio on 2026-06-10. Grok moved to its `search_x` social-pulse lane.) Also, produce a second engine-audit report plus a row in `research-engine-scorecard.md` tagging each finding Consensus / Divergence / Single-source. The point is twofold, a better report from three independent reads, and accruing evidence on which engine to trust for what. Single-engine runs are for internal-speed lookups only (Brief me on 'x', what does 'y' say about 'x' in today's market?,) never for a deliverable (e.g.I need a comprehensive intelligence report on x, I just kicked off a new client and need to conduct intelligence research.)

### Perplexity is the default web engine (for single-tool internal lookups)

One-line rule for picking the Perplexity tool:

> **Lookup → `ask`. Sources to read → `search`. Compare or judge → `reason`. Full deep dive (slow, ~$0.82) → `research`.**

- `perplexity_search` — ranked raw results, no synthesis. Cheapest. Use when you
  want sources to read yourself or feed downstream.
- `perplexity_ask` (Sonar Pro) — one grounded answer with citations. The
  workhorse for a single market fact or comp number.
- `perplexity_reason` (Sonar Reasoning Pro) — chain-of-thought for comparisons
  and "does this band make sense" judgments.
- `perplexity_research` (Sonar Deep Research) — exhaustive multi-source report.
  Slow (30s+) and the most expensive call we have. Explicit go-ahead only.

### OpenAI is the third grounded leg (replaced Grok 2026-06-10)

OpenAI runs as the bake-off leg `utilities/openai-deep-research/openai_deep_research.py`, a direct call to the **Responses API** (`https://api.openai.com/v1/responses`) with the built-in `web_search` tool and `reasoning: {effort: "high"}`. Default model `gpt-5.1`. It returns real `url_citation` annotations (same shape Grok's xAI Responses API returns), so the leg writes a clean `## Sources` block. Cost is estimated from a pricing table (gpt-5.1 ~$1.25/1M in, ~$10/1M out) with `--price-in`/`--price-out` overrides, since the Responses API returns token usage but no cost field.

**Do not use the `mcp__openai__*` tools for research.** That MCP hits `chat/completions` with no web_search tool and no citations, it is ungrounded training-data answer and is reserved for the ICP-Council "founder over the shoulder" seat. The grounded path is the leg script only.

`o4-mini-deep-research` is available on the account as a heavier, multi-step deep-research tier (async, slower). Deferred as a future `--deep` upgrade to the leg, not the v1 default.

### Grok is the gated social-pulse lane (no longer a grounded trio leg)

Grok left the grounded bake-off on 2026-06-10. Its edge is `search_x`, real-time X/Twitter signal nothing else here can touch, so that is where it earns its keep now: layoff/RIF chatter before it hits the press, what operators actually say about a company's culture or stack, live reaction to a competitor's launch or raise, tracking specific voices with `allowed_x_handles`.

Reach for Grok via the MCP (`mcp__grok__search_x`, or `mcp__grok__chat` with `model: "grok-4.20-0309-reasoning"` for a reasoned social read) or, when you want a file-backed cost-logged social pull, the preserved leg `utilities/grok-deep-research/grok_deep_research.py --include-x`. Grok models still available: `grok-4.3` (default non-reasoning), `grok-4.20-0309-reasoning`, `grok-4.20-0309-non-reasoning`, `grok-4.20-multi-agent-0309`.

### Grok `search_x` is gated real-time social

`search_x` fires only when:

1. You are inside `/competitor-pitch-strategist`, or
2. Aston triggers it with something like "what's the market saying about X" or
   "what's the pulse on today's market for X role in Y industry."

It is not a standard pass on every research run. Where it earns its keep:
layoff and RIF chatter before it hits the press, what operators actually say
about a company's culture or stack, live reaction to a competitor's launch or
raise, and tracking specific voices with `allowed_x_handles`.

### Gemini owns large-context synthesis and now a deep-research tier

Gemini does grounded web search through `gemini-search`, and it now has its own
async deep-research tier (`gemini-deep-research` → `gemini-check-research` →
`gemini-research-followup`) on par in shape with Perplexity's `research`. That
deep-research tier is the Gemini leg of the three-engine bake-off. Large-corpus
ingestion moves to `gemini-analyze-document` and `gemini-analyze-url` rather than
the old `@file` path. The silent-failure guardrails below (opaque citations,
confident false negatives) still hold and still apply before anything reaches a
client.

| **Model**                                                                          | **Input Price (per 1M tokens)**                                                                                                     | **Output Price (per 1M tokens)**                                                                                       | **Context Caching Price (per 1M tokens)**                                                                        |
| ---------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| **Gemini 3.5 Flash**<br><br>  <br><br>`gemini-3.5-flash`                           | $1.50                                                                                                                               | $9.00 _(includes thinking tokens)_                                                                                     | $0.15 base + $1.00/hour storage                                                                                  |
| **Gemini 3.1 Pro Preview**<br><br>  <br><br>`gemini-3.1-pro-preview`               | • **$\le$ 200k tokens:** $2.00<br><br>  <br><br>• **> 200k tokens:** $4.00                                                          | • **$\le$ 200k tokens:** $12.00<br><br>  <br><br>• **> 200k tokens:** $18.00 _(includes thinking tokens)_              | • **$\le$ 200k tokens:** $0.20<br><br>  <br><br>• **> 200k tokens:** $0.40<br><br>  <br><br>• $4.50/hour storage |
| **Gemini 3.1 Flash Live Preview**<br><br>  <br><br>`gemini-3.1-flash-live-preview` | • **Text:** $0.75<br><br>  <br><br>• **Audio:** $3.00 _(or $0.005/min)_<br><br>  <br><br>• **Image/Video:** $1.00 _(or $0.002/min)_ | • **Text:** $4.50<br><br>  <br><br>• **Audio:** $12.00 _(or $0.018/min)_<br><br>  <br><br>_(includes thinking tokens)_ | _Not available_                                                                                                  |
| **Gemini 3.1 Flash-Lite**<br><br>  <br><br>`gemini-3.1-flash-lite`                 | • **Text/Image/Video:** $0.25<br><br>  <br><br>• **Audio:** $0.50                                                                   | $1.50 _(includes thinking tokens)_                                                                                     | $0.025 base ($0.05 audio) + $1.00/hour storage                                                                   |
| **Gemini 3 Flash Preview**<br><br>  <br><br>`gemini-3-flash-preview`               | • **Text/Image/Video:** $0.50<br><br>  <br><br>• **Audio:** $1.00                                                                   | $3.00 _(includes thinking tokens)_                                                                                     | $0.05 base ($0.10 audio) + $1.00/hour storage                                                                    |

---

## Cost and token-efficiency dials

Token efficiency is a first-class constraint. Reach for the cheap path first for simple look ups and
escalate to deep with reasoning only when the cheap path comes back thin.

- **Perplexity `search_context_size`** — default `low`, bump to `high` only when
  an answer is too thin to use.
- **`perplexity_research`** — the expensive tier. Reserve for genuine market,
  competitor, or due-diligence deep dives, and only on explicit go-ahead.
- **Gemini model select** — the package's baked-in defaults
  (`gemini-3-pro-preview` / `gemini-3-flash-preview`) were soft-retired by Google
  on 2026-06-06: still listed by the API but 404 on generate. We now pin live IDs
  in `.mcp.json` env: pro `gemini-3.1-pro-preview`, flash `gemini-3.5-flash`
  (`GEMINI_MODEL` default tier = flash), image `gemini-3-pro-image`. Use flash
  for cheap triage and quick reads, pro when depth or a big corpus justifies it.
  Lesson: preview IDs get yanked without notice, so we pin and verify against the
  live ListModels + a generate test rather than trusting the package default. A
  server restart is required after any model-pin change for it to take effect.
- **Grok `ask`** — cheap, but see the guardrail below before trusting it on
  facts.
- **General rule** — start with `search` or `ask`, escalate to `reason`, and
  only then to `research`. Don't open with the deep-research tier.

---

## Failover protocol

**Current rule: stop and ask.** On any MCP failure (server down, timeout, error)
stop and surface it to Aston. Do not silently fall back to another engine. We are
experimental, so Aston stays in the loop on every failure and orchestration
choice.

**The trajectory.** As the routing proves out and Claude shows it can pick
engines well and recover cleanly, Aston releases control toward graduated
auto-fallback. The intended fallback order when that day comes is Perplexity →
Grok `search_web` → built-in `WebSearch`, with the engine that actually ran named
in the output. Until Aston says so, that autonomy stays off.

---

## Silent-failure guardrails

These are the traps where a tool returns a confident answer that is quietly
wrong. Each one has a rule.

- **Grok `ask` defaults to `search:false`.** Without the flag you get Grok's
  training-data answer with no live grounding, dressed up as current. For any
  factual or market claim, set `search:true` or don't use `ask` for it at all.
- **Gemini citations are opaque.** It searches, but it returns `vertexaisearch`
  grounding-redirect URLs and sometimes mislabels the source. Fine for synthesis
  and direction. Verify any load-bearing URL through Perplexity or a direct fetch
  before it reaches Aston.
- **Gemini produces confident false negatives.** It will state that a company,
  program, requisition, or data point does not exist when it does (seen on the
  Run 2 NMBOC bake-off). Never accept a Gemini "there is no X / X doesn't exist"
  as settled. Confirm any negative through Perplexity or Grok before it shapes a
  finding or reaches a client.
- **Perplexity does have People Search in this MCP BUT it is not to be invoked or used with out my explicit instructions.** Don't route talent-mapping or org-chart-building to
  Perplexity expecting profile lookups until we have created the recommended routing for the tool.

---

## Recruiting use-case → engine map

| Need                                                            | Route                                                                                           |
| --------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| New role/ new client/ market research deliverable               | The grounded trio (Perplexity + OpenAI + Gemini), same set, bake-off + Claude audit + scorecard row (see spine rule). Scopes to the environment thesis + Tier 1 direct competitors, not a Tier 2-3 company enumeration (the two arms, `/competitor-pitch-strategist` and `/sourcing-strategy`, own that). |
| Single comp number or market fact                               | Perplexity `ask`, `low` context, domain allowlist (bls.gov, shrm.org, payscale.com, salary.com) |
| Compare markets or sanity-check a comp band                     | Perplexity `reason`                                                                             |
| Sources to read                                                 | Perplexity `search`                                                                             |
| Full market / competitor / due-diligence deep dive              | Perplexity `research` (explicit go-ahead)                                                       |
| Real-time talent sentiment, layoff or RIF chatter, culture read | Grok `search_x` or Perplexity `reasoning`                                                       |
| Talent mapping / LinkedIn profile lookup (role+company, org chart, sourcing list) | `utilities/people-search-utility/perplexity_people_search.py` (Agent API, `people_search` tool). Default `pro` tier. Add `--people-only` for pure profile pulls. Promote to `deep` when org context matters. This is Path 1 (standalone script, exploratory). Learning log informs future skill design. |
| Single-company hook lookup (`/competitor-pitch-strategist` quick-hook re-entry) | Perplexity `ask` or `search`, low context, **one named company only**. Bounded exception to the bake-off discipline: a company Aston found mid-sourcing gets one scoped grounded call to pull its move-truth, slotted against the existing thesis. Escalate context only if thin. Never a market-wide pass. |
| Channel / board / niche-pool discovery (`/sourcing-strategy`) | Perplexity `ask`/`search` low context for "which board indexes this talent," Grok `search_x` for a live read on where a niche pool is active. Boolean construction itself is Claude reasoning over the JD and thesis, not a web call. |
| Aggregate several deep-research reports into one doc            | Claude                                                                                          |
| Structured ideation (angles, frameworks)                        | Gemini or Grok `brainstorm`                                                                     |

---

## Changelog

- **2026-06-13 (two-arm chain: thesis up, tiering/sourcing down)** — Restructured
  the research → outreach chain into one foundation and two operational arms. The
  bake-off now scopes to the environment-transfer thesis + Tier 1 direct
  competitors, it no longer tries to enumerate the long tail of Tier 2-3 adjacent
  companies. `/competitor-pitch-strategist` was forked local and extended (Tier
  1-3 tiering, hook library, single-company quick-hook re-entry). New
  `/sourcing-strategy` skill owns Boolean/channels/boards with a day-one ungated
  pass and a calibrated pass. Added two routing rows: single-company hook lookup
  (pitch re-entry, Perplexity `ask`/`search`, one company, the bounded exception
  to bake-off discipline) and channel/board discovery (sourcing, Perplexity or
  Grok `search_x`). Carpenter `research-system.md` Section 7 realigned to the
  thesis framing to match.
- **2026-06-10 (OpenAI swapped in for Grok + bake-off source reconstructed)** —
  OpenAI replaced Grok as the third grounded leg in the bake-off trio
  (Perplexity + OpenAI + Gemini). Reason: with a working OpenAI account on the
  grounded models, OpenAI gives a true independent web-grounded read via the
  Responses API + `web_search`, while Grok's real differentiator is `search_x`
  social, not general grounded search. Grok redirected to the gated social-pulse
  lane (its leg preserved with `--include-x`). Built a new OpenAI leg
  (`utilities/openai-deep-research/openai_deep_research.py`, `gpt-5.1` +
  web_search, reasoning high) and the missing Perplexity leg
  (`utilities/perplexity-deep-research/pplx_deep_research.py`,
  `sonar-deep-research`). Also reconstructed the orchestrator and the
  grok/gemini legs from their compiled `.pyc` (the `.py` source had been
  stranded on the other laptop, never committed) and committed all of it, so the
  bake-off is now git-tracked and runnable on both machines. Validated live:
  Perplexity (actual cost, 8 sources), OpenAI (web grounding + citations),
  Gemini pro (grounding + tiered cost), orchestrator parallel-fire + fail-loud.
  Gemini flash was 503 (Google capacity) at validation time, pro confirmed the
  success path. The grok leg is structurally validated (same xAI Responses shape
  as the verified OpenAI leg), not re-run live.
- **2026-06-10 (cost + quality monitoring)** — Added per-engine token/cost
  tracking the bake-off owns end to end (Token Optimizer and ccusage only see the
  Claude side, not the provider APIs). Each leg now emits a normalized
  `{out}.metrics.json`, `run_bakeoff.py` appends to
  `market-intel/research-cost-ledger.csv` and auto-regenerates a self-contained
  `market-intel/research-engine-dashboard.html` (cost by engine, tokens, cost over
  time, verifiability/credibility, hallucination risk, per-engine table). Quality
  grades come from `market-intel/research-quality-scorecard.csv`, which the
  `/research` skill writes per run. See `utilities/research-dashboard/README.md`.
- **2026-05-31** — First draft. Three engines mapped and verified against live
  schemas. Confirmed Gemini has Google-grounded web search but with opaque
  citations. Locked failover to stop-and-ask, gated `search_x`, and Perplexity
  as the default web engine.
- **2026-05-31 (run 1 learnings)** — First live three-engine bake-off (Deloitte
  Senior Snowflake FDE). Established the doctrine that client-facing research
  runs all three engines and Claude audits. Promoted Grok from tie-breaker to a
  first-class live-market/sourcing lane (it returned actionable open reqs and
  real comp postings the others missed). Capped Gemini to synthesis/framing with
  a verify-before-client rule (opaque cites plus invented precise figures, e.g.
  unverified "Zora AI," "$14B unit," "$1.1M TC"). Confirmed Perplexity as the
  credibility backbone. Evidence accrues in `research-engine-scorecard.md`. Open
  question: does Grok's live-req edge hold on non-tech roles.

- **2026-05-31 (run 2 learnings)** — Second three-engine bake-off (NMBOC,
  non-tech). Resolved Run 1's open question: Grok's live-requisition and
  real-comp-posting edge holds on non-tech roles too, so the live-market/
  sourcing lane is universal, not tech-only. Surfaced a new Gemini failure
  mode: confident false negatives (asserting something does not exist when it
  does), now captured in the silent-failure guardrails. Locked the clean
  client-deliverable format rules from this run (no headline section, no
  crowd tags, no commentary, nested-bullet salary tiers).

- **2026-06-06 (Gemini server swap + re-verify)** — Cross-checked the doc
  against the live tool schemas. Perplexity and Grok still match (Perplexity's
  "docs reader" mention dropped, it does not exist on the live server). The
  Gemini server was swapped from the old gemini-cli MCP to the current remote
  Gemini MCP, so the tool names changed: `ask-gemini` → `gemini-query`,
  `brainstorm` → `gemini-brainstorm`, `fetch-chunk` gone. New capability: Gemini
  now has its own async deep-research tier (`gemini-deep-research` →
  `gemini-check-research` → `gemini-research-followup`), now the Gemini leg of
  the bake-off. Dry-run the same day confirmed the deep-research flow end to end
  over manual JSON-RPC: `gemini-deep-research` (param `query`, optional `format`)
  returns a persistent Research ID, and `gemini-check-research` (param
  `researchId`) polls it to `processing` / done. Resolved the live Gemini model
  IDs from the server startup log (see cost dials): pro `gemini-3-pro-preview`,
  flash `gemini-3-flash-preview`. Caveat: the in-session MCP connection to the
  gemini server dropped after handshake this session. The binary is healthy
  (it initializes and serves over stdio fine), Claude Code lost the transport,
  so `mcp__gemini__*` calls need a `/mcp` reconnect or a session restart before
  a live run. Open threads: (1) confirm Grok's model strings with a test call,
  still unverified against schema; (2) run a `gemini-search` vs Perplexity
  search eval to decide which owns single-tool grounded lookups going forward;
  (3) watch whether the gemini transport drop recurs, and if so dig into
  `@rlabs-inc/gemini-mcp` stdio stability under Claude Code.

- **2026-05-31 (Path 1 wired)** — People Search added as standalone Bash tool (`utilities/people-search-utility/perplexity_people_search.py`). Agent API, `people_search` tool, four tiers (pro/deep/advanced-deep/ultra-deep). CLAUDE.md trigger map updated. Learning log on this tool feeds the eventual skill design. Two known issues: agent defaults to clarifying questions without forced instructions (mitigated by default system prompt in script); result noise requires eyeballing (false positives on name/URL matching). Path 2 (proper MCP tool) pending.

If a routing call here ever costs us 2 of the three (speed, money, or accuracy), that's the signal
to come back and re-cut this doc. Expect when using deep research that speed will be impacted so the focus in this mode is accuracy, credibility and verifiability. If these 2 of the 3 listed are negative impacted, then that cost us money which results in a re-cut of the doc.
