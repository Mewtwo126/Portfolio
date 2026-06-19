---
name: candidate-engagement-campaigns
description: Aston's ORS-local candidate outreach skill (the line). Turns a pitch angle matrix into channel-specific, hyper-personalized outreach without regenerating hooks. Use when Aston says "build the outreach," "draft the campaign," "Indeed message," "LinkedIn InMail," "email drip," "candidate outreach for this role," or hands off from /competitor-pitch-strategist. Runs two modes. Mode 1, pool campaign (default), builds the reusable multi-channel campaign off the pitch matrix plus a competitor-pool personalization swap table. Mode 2, per-individual re-entry, drafts to one named candidate whose employer is not on the target list, gated by a 1-5 signal-strength read. Triggers for Mode 2: "draft outreach for this candidate," "I have a one-off profile," "personalize for [name]," "this person isn't on the target list." Local fork of the anthropic-skills stock skill, extended for Aston's chain and voice.
---

# Candidate Engagement Campaigns (the line)

This is the local ORS fork of the stock `candidate-engagement-campaigns`,
git-tracked on Aston's sync spine. It is the last step of the research chain. The
research foundation builds the thesis and Tier 1. `/competitor-pitch-strategist`
(ARM 1) owns the message: who to target and the hook that turns each pool's pain
into a reason to move. This skill owns **the line**: it translates an angle into a
channel-specific opening and a full multi-touch sequence. It does not regenerate
hooks and it does not research the market.

The architecture here imports the durable best practices from the personalized-
outreach framework Aston reviewed (the signal gate, the HOOK to BRIDGE to VALUE to
CTA body, tension-calibrated subjects, the banned-opener discipline), run entirely
inside his `anti_word_guide.md` voice gate.

## Two ways in

**Mode 1, pool campaign (default).** Aston brings the pitch angle matrix and the
matched differentiator from `/competitor-pitch-strategist` (or the research thesis
directly) and wants the reusable campaign built: a primary-channel message plus a
multi-touch drip, with a competitor-pool personalization swap table. Personalization
here is **research-trend and pool-pain driven**, baked into the copy. This is the
common path.

**Mode 2, per-individual re-entry (the cheap one-off).** Aston has a specific named
candidate whose employer is **not** on the target list, and wants outreach written
to that one person off their actual profile. This is the engagement-skill analog of
competitor-pitch's single-company quick-hook. Jump to "Mode 2" below.

---

## Required inputs (Mode 1)

Pull these from the `/competitor-pitch-strategist` output for this role (or the
research thesis if the pitch file is being built in the same pass):

1. **The pitch angle matrix.** Company or pool, primary pain / switch motivator,
   urgency, recommended angle.
2. **The matched differentiator per pool.** The one client differentiator that most
   directly answers each pool's primary pain.
3. **The environment and transfer thesis.** The source environments and the shared
   competency substrate. This is what makes the opener transfer across employer
   types instead of naming one.
4. **Role facts.** Comp, location, level, technical core, application context,
   confidentiality constraints (whether the client may be named).
5. **Channel preference.** Primary channel for this search (LinkedIn InMail, Indeed,
   email) and whether direct contact info is sourced for a drip.

### Input check (run first)
- [ ] At least one pool angle with a named pain and a matched differentiator
- [ ] The transfer thesis is present (gives the universal connecting skill to open with)
- [ ] Role comp / location / level / application confirmed, with any confidentiality flag
- [ ] Channel preference known

If the angle matrix is missing, recommend `/competitor-pitch-strategist` first
rather than inventing pool pain here. This skill writes the line, it does not build
the strategy.

---

## Message architecture (both modes)

Every first-touch message follows this skeleton, sized to the **hybrid format**:
a short HOOK and BRIDGE opener, then a single tight highlights list, under roughly
160 words. One list, not two. This replaces the older twin-list InMail.

1. **HOOK (roughly 15 to 25 words).** Lead with something specific to them or their
   environment, never with the job. In Mode 1 that specificity comes from the pool's
   pain or the transfer thesis. In Mode 2 it comes from one verifiable profile
   insight. Give the evidence, do not explain it.
2. **BRIDGE (roughly 10 to 20 words).** One sentence connecting their situation to
   why this seat answers it. The pivot, not a pitch.
3. **VALUE (a single tight highlights list).** The 3 to 5 facts that matter for this
   pool or person, framed as what they get, not feature labels. Pull from the role
   facts. Gut-check every line: could this apply to anyone else? If yes, rewrite or
   cut it.
4. **CTA (roughly 10 to 15 words).** Low friction, easy to say yes to. Pick one
   flavor from the CTA library below. Then the open-door close and signature.

The drip follow-ups each take a **different angle on the same opportunity** (comp,
flexibility/scope, mission/stability, final touch), not a re-send. Keep them short.

### Subject lines (role-calibrated)
Short, curiosity-leaning, built to earn the open. Calibrate intensity to the
audience, do not run one tone across every role:

- **Sharper (curiosity / mild challenge)** for roles where a provocative question
  fits the audience: a contradiction or pain the pool actually feels. Patterns:
  curiosity ("What's after [current role]?"), contradiction ("[X] years, same
  seat?"), pain ("Tired of [specific frustration]?").
- **Warmer / descriptive-with-a-pull** for industrial-trades and blue-collar-
  adjacent candidates and for senior account-management audiences, where a hard
  challenge subject reads as gimmicky. Lead with the specific draw (location, comp
  reality, application), still tight.

Never use generic subject openers ("Quick question about," "Saw your work on,"
"Exciting opportunity," "Great fit for"). These are in the voice gate. No em-dashes
in subjects.

### CTA library (pick one, never em-dashes)
- **Curiosity:** "Happy to share what we're seeing in [their market]. Worth a look?"
- **Low-ego:** "Or is [current environment] still the right fit? Worth a quick check."
- **Direct:** "15 minutes, no pitch, just an honest read on whether it fits."
- **Specific trade:** "Can share what [level] comp looks like right now. Worth a call?"

Each CTA is followed by Aston's open-door close and signature (see Output, voice,
standards).

---

## Workflow (Mode 1)

1. **Set the universal connecting skill.** From the transfer thesis, name the one
   broad competency to open on so the message pulls across every employer type in
   the pool without naming a single one (e.g. "industrial power distribution and
   controls experience").
2. **Build the primary-channel message** (InMail or Indeed) in the architecture
   above: HOOK, BRIDGE, single highlights list, CTA, close.
3. **Build the drip** (if contact info is sourced): an initial email plus 3 to 4
   follow-ups, each a distinct angle, 24 to 48 hours apart. The first touch holds to
   the roughly 160-word ceiling. Later touches may run a little longer since they
   carry one focused proposition each, but stay tight.
4. **Build the competitor-pool personalization swap table.** Per pool, the matched
   opener that swaps in when a candidate's current employer is known. These come
   straight from the competitor-pitch hook library. The rest of the message holds.
   Never mix openers across pools.
5. **Run the voice gate and emit.** See Output, voice, standards.

---

## Mode 2, per-individual re-entry (the cheap one-off)

Trigger: "draft outreach for this candidate," "I have a one-off profile,"
"personalize for [name]," "this person isn't on the target list."

1. **Routing check (do this first).** If the person works at a real competitor that
   simply has not been tiered yet, that is a company-slot job, not an individual
   one. Route to `/competitor-pitch-strategist`'s single-company quick-hook to slot
   the company and get the pool hook, then come back and run Mode 1's swap. Mode 2
   is for a **pure individual play**: a referral, a standout profile, an employer
   that does not matter to the thesis. If it is that, proceed.
2. **Signal-strength rating (1 to 5).** Read the profile Aston provides (pasted text
   or a file he points to, never scraped from LinkedIn) and rate it before writing:
   - **5** = a specific recent achievement, promotion, project, or post to anchor on
   - **4** = a clear career pattern or transition signal
   - **3** = generic role and company only
   - **2** = bare-bones profile, minimal detail
   - **1** = almost nothing usable
   Behavior: **4 to 5**, proceed. **3**, flag it and ask Aston whether to proceed or
   add context. **1 to 2**, say the profile is too thin, name the best insight found,
   and ask for more before drafting.
3. **Extract one verifiable insight.** The single most specific true thing from the
   profile. Only facts you can verify from what Aston gave you. This becomes the HOOK.
4. **Write one personalized sequence** in the same architecture (HOOK, BRIDGE, single
   list, CTA, close), plus one differently-angled follow-up. Same voice gate.
5. **Confidentiality and competitor naming hold.** If the person's employer is a
   competitor, do not name it in the copy.

---

## Output, voice, standards

- **Save to `{Client}/{Position}/candidate-engagement-campaign-{YYYY-MM-DD}.md`.**
  Create the folder if needed. Never write to `/mnt/user-data/outputs/`.
- **Always display the full output in the chat reply**, not only in the saved file.
- **Voice gate (mandatory).** Run the full four-check `anti_word_guide.md` gate on
  every message before saving and confirm in the reply that it ran, with a short
  audit log. The always-on rules hold throughout: no em-dashes, no semicolons, no
  negative parallelism, no formal transitions, no banned generic openers ("I came
  across your profile," "I hope this message finds you well," and the rest of the
  Check 2 list). Close with the open door.
- **Closing and signature (Aston's locked form).** Initial messages close:
  ```
  I look forward to hearing your thoughts.

  Best,

  Aston Rankins
  ```
  Email drips add his email line under the name. The framework's "drop the name on
  LinkedIn" shortcut is **not** adopted: his named close holds on every channel.
- **Grounding.** Every comp number, application detail, and pool claim traces to the
  research or the pitch file. No invented specifics. Confidentiality flags
  (client-name suppression, unconfirmed locations) are honored exactly.
- **Cadence.** Drip touches 24 to 48 hours apart. Do not skip or reorder. Each
  follow-up carries a distinct proposition.

## Anti-patterns
- ❌ Opening with the job instead of the candidate or their environment.
- ❌ The old twin-list InMail (key highlights + ideal candidate). One tight list.
- ❌ A banned generic opener ("I came across your profile"). Gate catches it, but do
  not write it in the first place.
- ❌ Running a hard-challenge subject on an audience it does not fit. Calibrate.
- ❌ Regenerating hooks here. They come from the pitch arm. This skill writes the line.
- ❌ Researching the market or scraping a profile. Mode 2 reads what Aston provides.
- ❌ Dropping the name on LinkedIn. His close is locked on every channel.
- ❌ Writing to the stock `/mnt/user-data/outputs/` path.
