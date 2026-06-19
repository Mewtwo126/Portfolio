# Content Studio Memory

Project memory for the content-creating agent. Lives in the workspace root so it travels with the
folder. This is the curated tier. The Claude Code auto-memory is the separate automatic tier kept
lean by `/consolidate-memory` (see Memory protocol in `CLAUDE.md`).

---

## Scope Test (apply before writing any memory entry)

1. **A standing rule or learning that holds across all content?** → ROOT (this file).
   Examples: a voice correction Aston made, a confirmed audience insight, a format that
   consistently outperforms, a cadence decision.
2. **A finding tied to one topic area or campaign?** → its own dated entry under the relevant
   section in this file, tagged with the topic.
3. **Only matters for one specific post?** → the tracker, not memory. Put it in the `Notes` column
   of `Post Tracker` or the `Idea Pipeline` sheet.

If a fact would be repeated across two scopes, write it in the higher one.

**Entry format** for every memory entry:

```
## YYYY-MM-DD

* What was learned or decided, specific and tight
* Why it matters (one line)
* **Next time:** how it changes future drafting or idea generation, if at all
```

---

## Index

* **Content Strategy Findings** (below) — what the tracker analysis taught us: best audience, top
  formats, hooks, cadence. Populated and refreshed by `/post-performance-analyzer`.
* **Voice Learnings** (below) — corrections Aston has made on drafts, what reads as *him* vs. what
  reads as a template. Grows as he reacts to drafts.
* **Idea Sources** (below) — recurring wells that produce good posts (an accomplishment type, a
  client moment pattern, a tool-eval insight). Read by `/content-idea-generator`.
* **Voice Calibration** (`voice-calibration.md`, on-demand file) — confirmed is-him post specimens
  plus the extracted signal profile, accumulating to drive a deliberate future revision of the
  `CLAUDE.md` voice section and `anti_word_guide.md`. Specimen #1: the 2026-06-13 talent-engineer post.

When a new standing section is added, list it here the same session.

---

## Content Strategy Findings (banked from tracker)

### 2026-06-14 — May 18 to Jun 14 analytics refresh (period 3, now in the tracker snapshot)

Ingested the 5/18-6/14 LinkedIn 28-day export into the snapshot sheets + a Performance Log row.
**Read this caveat first:** the window OVERLAPS period 2 (5/7-6/3) by ~17 days, so period 2 vs 3 is
not an independent comparison. Do not read the headline drops as decline.

* **Follower growth holds and keeps compounding.** +100 net new this window. Total 1,097 (3/25) ->
  1,326 (6/3) -> 1,365 (6/14). Biggest follower days: 6/8 (+14), 5/28 (+10), 5/21 (+8), 5/19/6/5
  (+7). This stays the health metric to protect.
* **Impressions "down" (1,598 -> 1,132) is a window artifact, not a decline.** The window slid off
  the strong early-May posts (5/6, 5/13) that inflated period 2. Reach 558 -> 479 is the same effect.
* **Engagement is genuinely soft this window: 18 feed engagements over 28 days, ~1.6% blended.** Best
  per-post rates: 6/4 (3 eng / 147 imp, 2.0%), 5/28 (4/209, 1.9%), 6/7 (2/106, 1.9%), 5/13 (5/285,
  1.8%). The 6/9 token-optimizer post pulled reach (109 imp) but ~0 engagement.
* **The token series confirmed the tool-content engagement floor again.** 6/7 and 6/9 (token posts)
  got modest reach and near-zero engagement, consistent with the standing finding that
  tool/Claude-specific content underperforms his recruiting-outcome angle on engagement. 6/13
  talent-engineer is too early to read (48 imp, 1 eng, only 2 days in window).
* **Audience steady and still broadening.** Philly 33% -> 29% -> 28%, NYC steady 10%, Houston 5% ->
  6%, Greater Boston new in the top set (3%) alongside Atlanta/Dallas (3% each). Seniority Senior 42%
  holds; leadership reading is real (CXO 4% + VP 3% + Owner 3% ~= 10%). Founder is the #1 job title
  (3%), then Recruiter (3%), TA Partner/Manager/Specialist (2% each). Industries: Staffing &
  Recruiting 13%, HR Services 10%, IT Services 10%, Software Dev 10%.
* **DATA INTEGRITY GAP (flagged to Aston 2026-06-14):** posts on 5/6, 5/13, 5/21, 5/28, and 6/4 are
  live and getting reach but are NOT in the Post Tracker (tracker jumps 3/30 -> 6/7). The 6/4 post
  (likely IP-001, the multi-model research engine) shipped, yet IP-001 still reads "Final - Ready to
  Post" and the file sits in `2_drafts/`. Backfill owed before the next pull so per-post pattern
  analysis is reliable.
* **Next time:** protect follower growth as the health metric, never over-read impressions across
  overlapping 28-day windows, and let the engagement softness + repeated token-content flooring
  reinforce leading with the recruiting/role outcome over the tool. Backfill the missing May/June
  posts (URLs are in the export's Top Posts).

### 2026-06-03 — May 7 to Jun 3 analytics refresh (period 2, now in the tracker)

Pulled the latest LinkedIn 28-day export into the tracker snapshot sheets and added a
`Performance Log` sheet holding both periods side by side. Read against the Feb-Mar window:

* **Follower growth is the real story, and it accelerated hard.** Net new followers jumped from 25
  (Feb-Mar window) to 128 (May-Jun window), a 5x lift. Total following 1,097 to 1,326. Whatever the
  posting rhythm was over the spring, it compounded. This is the metric to protect.
* **Reach looks down only because the prior window had a viral outlier.** Impressions 3,019 to 1,598
  and reach 1,569 to 558. But Feb-Mar was inflated by the single Cowork/context-gap post (1,991
  impressions on its own). Strip that and the prior baseline was ~1,000 impressions, so 1,598 this
  window is actually a stronger non-viral floor. Do not read the headline drop as a decline.
* **The recruiting-plus-AI tag cluster is now the workhorse, and it wins both signals.** The two top
  posts both led with `#aiinrecruiting #talentacquisition` plus `#futureofwork`/`#recruiting`:
  5/13 (494 impressions, 11 engagements, top of the set on BOTH) and 5/6 (477 impressions, 10
  engagements). Recruiting practice meeting AI is his strongest pillar, confirmed a second time.
* **Claude-tool-specific content underperforms his recruiting angle again.** The 5/21 `#claudecode`
  post landed 117 impressions, 1 engagement, mid-pack. Consistent with the Feb-Mar finding that the
  experimental Claude post floored. Signal holds: lead with the recruiting outcome, let the tool be
  the supporting detail, not the headline.
* **Audience is broadening geographically while staying TA/HR at the core.** Greater Philadelphia
  softened from 33% to 29% (still #1), NYC steady at 10%, and new metros entered the top set:
  Greater Houston (5%, now #3), Atlanta (3%), Dallas-Fort Worth (3%). The reach is spreading beyond
  the home market.
* **The reader skews Senior at HR-tech and staffing firms, with founders as a real secondary.**
  Seniority: Senior 42%, Entry 20%, Manager 10%, Director 9%. Top companies are payroll/HR-tech
  (ADP 3%, Paychex, Paylocity, Paycor, Phenom) plus ORS. Industries: Staffing & Recruiting 14%, HR
  Services 10%, IT Services 10%, Software Dev 10%. Job titles mix Recruiter/TA Partner with
  Founder/Co-Founder (3%/2%). Write to a senior TA/HR person at an HR-tech or staffing company
  first, with a nod to the founder reading over their shoulder.

* **Next time:** keep leaning on the recruiting-plus-AI intersection with the established tag
  cluster, treat follower growth (not raw impressions) as the health metric, and widen example
  references slightly beyond Philadelphia now that Houston/Atlanta/Dallas are showing up. Refresh
  this entry each time a new 28-day export lands; the `Performance Log` sheet is the trend record.

### 2026-06-03 — Baseline read of the tracker (n≈9 posts with metrics)

Small sample, treat everything here as a directional signal, not a settled rule. Data window is
Feb to Mar 2026, tracker not updated since late March. Refresh with `/post-performance-analyzer`
once more posts land.

* **Narrative + personal-story posts earn the highest engagement rate.** AI Learning Journey 3.6%,
  Disconnecting 3.5%, Voice Interview 3.2% (reactions+comments over impressions). The story format
  with a real moment behind it is what resonates, not what reaches widest.
* **Reach and resonance are different signals.** The Cowork / Context Gap narrative pulled the most
  impressions by far (1,991) but only 0.6% engagement, an algorithmic push more than audience
  resonance. Do not read raw impressions as the win, check the rate.
* **Best balanced post was "Observation + Question."** AI Application Bots: 998 impressions, the
  only post to draw a comment. A sharp observation that ends on a real audience question travels
  and starts conversation.
* **Clearest miss: off-pillar, "experimental" framing.** The Claude experimental post with tags
  `#Claude #WorkingWithAI` landed 79 impressions and 0 reactions, the floor of the set. Signal:
  stay on his established tag set and lead with a real take, not a novelty.
* **Hooks that recur in the top posts:** "Narrative Opening + Personal Story" and
  "Observation + Question." CTA pattern in the higher-engagement posts: audience questions and
  mirror questions, not statements.
* **Word count range 80 to 400, length is not the lever.** The 400-word origin story did well on
  engagement, the short experimental flopped for content reasons. Let the idea set the length.

* **Best target audience (from Demographics):** Greater Philadelphia TA/HR network is the core
  (33% of audience), then NYC metro (9%) and DC-Baltimore (4%). Company size skews enterprise
  (10,001+ at 19%) but spreads across all sizes. Largest single company is ORS Partners itself.
  Read: a regional Philadelphia TA/HR professional is the primary reader, write to them first.
* **Following:** 1,097 followers as of 2026-03-25.

* **Next time:** favor narrative-with-a-real-moment and observation-plus-question formats, close on
  a question, hold to the established hashtag set, and write for the Philly TA/HR reader. Re-run the
  analyzer when the post count climbs so these move from directional to reliable.

---

## Voice Learnings

### 2026-06-15 — Calibration philosophy: default to drafting, don't gate on talk-it-out (Aston's directive)

* **Aston does not always want to talk a post out first.** He only wants to provide his own words when
  he feels a draft does not align with where his head is at. Forcing a talk-it-out on every voice-heavy
  post is wrong. Default to drafting from the available direction.
* **The misalignment signal is the loop.** "Doesn't sound like me" / "not where my head's at" is the
  cue to get his words and rebuild, not a failure to pre-empt with a mandatory interview. Only ask up
  front when there is genuinely nothing to anchor a voice-heavy or personal post on.
* **The goal is lockstep, earned through feedback.** Alignment tightens as I absorb his reactions to
  ideas and drafts over time. The system should get more in sync, not lean harder on gating questions.
* **Applied same session:** softened Check 0 #2 in `anti_word_guide.md` and the Workflow Intake step +
  drafting-discipline pointer in `CLAUDE.md` from "ask him to talk it out first" to "build from his
  words where available, default to drafting, his off-signal is the cue."
* **Next time:** draft proactively, treat his correction as the calibration input, and keep tightening
  toward lockstep rather than asking him to do the talking up front.

### 2026-06-15 — Gate restructure: recurring tells promoted into `anti_word_guide.md` (root-cause fix)

* **The root cause of recurrence (diagnosed this session):** corrections were banked in this log but
  never promoted into `anti_word_guide.md`, the document actually run before output. So a tell could be
  learned 3× (e.g. setup-and-reveal beats: 06-07, 06-09, 06-13) and still ship, because the log is not
  a checklist and the gate did not carry the lesson.
* **What changed:** `anti_word_guide.md` is now the single pre-output gate. Added Check 0 (pre-flight:
  classify register + confirm his words are in hand before drafting), promoted the setup-and-reveal
  family and "to be honest" into Check 2, added the triple-dot/"So..." qualifier to Check 3, added a
  register-rhythm structural check (Check 3 #9), and folded the five drafting-discipline checks in as
  Check 6. CLAUDE.md now points to the gate instead of duplicating the list, and the Workflow Intake
  step runs Check 0 up front.
* **New standing rule:** a voice correction is not "banked" until it appears in `anti_word_guide.md`.
  This log records the *why*, the gate records the *rule that gets checked*. Do both, same session.
* **Next time:** when Aston corrects a draft, write the story here AND promote the actionable rule into
  the right check in the gate the same session.

### 2026-06-15 — Choppy fragments are a register-specific voice, not a universal default

* **The failure mode (recurring, flagged 2026-06-15):** Drafts keep landing as short, punchy, isolated sentences even on posts where that register is wrong. Example from this session: "But there's a limit. The tool captures what was said. It can't make sure you asked the right questions in the first place." Three separate beats when his natural voice would connect them: "But the tool only captures what was said, and it can't go back and make sure you asked the right questions in the first place."
* **The distinction that was missing:** Fragments and one-liners are correct for excited, discovery-mode, geeky build posts (the 6/07 token-cost post is the specimen: "wow, this is crazy," short gut reactions, conscious-narration momentum). They are wrong for observational, peer-level, or educational posts (the 6/13 talent-engineer post is the specimen: longer flowing sentences, comma-heavy, follows a thought through). The register signal is the post's emotional mode, not Aston's preference in general.
* **His natural connective tissue on observational posts:** "and," "because," "so," "then," comma-linked clauses that carry an idea through rather than landing each sentence as a separate beat. He writes stream-of-consciousness, as if talking through ideas in real time, not delivering punchlines.
* **The gate test:** read the draft aloud as if speaking to a peer. If it sounds like bullet points being read out rather than someone talking, the sentences are too fragmented for the register.
* **Why it keeps recurring:** the Anti-Word Guide and the 2026-06-07 note ("short fragments and one-line gut reactions are HIM") were being applied without the register qualifier. That note is specifically for excited/discovery posts. On reflective or peer-level posts, the same pattern reads as AI-generated.
* **Next time:** before drafting, read the post type. Excited/discovery = fragments OK. Observational/peer-level/educational = flowing sentences, connected clauses, stream-of-consciousness rhythm. Use the 6/07 token post and 6/13 talent-engineer post as the two reference specimens for the two registers.

### 2026-06-13 — ICP Council is a FRONT-END idea-stage tool, not a draft-stage gate (process rule)

* **Aston's directive (after publishing the talent-engineer post):** the council's input belongs on
  the front end, during initial idea selection. Once he and Claude agree on a direction, revisions to
  that agreed idea stay between the two of them, no council.
* He posted the talent-engineer post over a standing draft-stage council block. The Gemini panel kept
  telling him to "show the build / name the tool," which pulled against the intentionally
  non-egocentric, curiosity-framed post he had decided he wanted. At draft stage the council pulls an
  agreed, deliberately-shaped post back toward generic consensus, the exact homogenization the skill
  warns against. The cheap, correct place for the cold outside read is the IDEA, not the near-final
  wording.
* **Applied same session:** updated `CLAUDE.md` (Workflow step 4 + trigger map) and
  `.claude/skills/icp-council/SKILL.md` ("When it runs") so the council runs at idea stage (the
  `/content-idea-generator` funnel) or on Aston's explicit request only, never as an automatic
  draft-stage gate.
* **Milestone:** first beacon-pillar post is LIVE (2026-06-13, "talent engineer" / role-shift), saved
  to `3_published/2026-06-13_talent-engineer.md`. This is the anchor future role-shift posts build on.
* **Next time:** do not run `/icp-council` on near-final drafts. Surface the council read at idea
  selection. On an agreed idea, drafting and revisions are Aston + Claude only.

### 2026-06-13 — On vision/identity posts, default to observational and sincere, NOT dramatic or declarative; lower the emotional amplitude

* On the beacon/talent-engineer anchor post, Aston rejected the first pass as overgeneralized, "too
  dramatic," "overpolished," "too forced." Same failure family as [[the 2026-06-07 over-polished drift]]
  and the 2026-06-09 manufactured-reveal beats, but the specific tell here is **reaching for weight**:
  sweeping declaratives ("we are changing," "the honest reason is bigger than me"), a manufactured
  single turning point (hanging the post on "a YouTube video changed everything"), and savior/beacon
  amplitude that positions him above the reader.
* **What he wants instead (his own second dump was the fix, source of truth for voice AND angle):**
  observational and curious, not declarative. He opens with "it's fascinating to watch what's
  happening in the TA/HR community," names the executive-pressure/lockstep reality plainly, then puts
  a **genuine fork to the reader** ("Are we going to be part of the transformation, or default and bail
  out?") rather than a rallying cry. The personal stance is framed as a private choice, "for myself,
  the answer is to embrace it," humble ("I don't have it all figured out"), peer not savior.
* **He still wants emotional connection, just dialed down.** His words: he likes creating an emotional
  connection "but not to that extent." Sincere and genuine over dramatic and forced. When in doubt,
  under-reach.
* **Concrete cuts that read as drama:** "the honest reason is bigger than me," "we are changing," the
  beacon/"I want to be proof" positioning, the three-excuse list as a device, and the
  policy/regulation rebuttal. All too much for this register.
* **His verbatim register to protect on these posts:** "fascinating to watch," "lockstep with the AI
  movement," "How are we preparing ourselves for that change," "be part of the transformation or
  default and bail out," "just food for thought," "for myself," "learn and grow," "this new world
  being laid out for us."
* **Next time:** on vision/identity/future-of-work posts, build from his calm observational dump, open
  on curiosity not a pronouncement, put a real question to the reader instead of a CTA, keep his stance
  a personal choice not a movement, and keep one light grounded anchor (he is actually doing the work)
  without dramatizing it. Treat "overpolished / too dramatic / forced" as a blocker. Reference draft
  in progress: beacon-pillar anchor post (governing direction in Idea Sources 2026-06-13).

* **Second-pass corrections (same post, 2026-06-13), tightening the register further:**
  - **Do not make it egocentric.** Even sincere self-talk ("for myself I'm embracing it, I've been
    putting my own time in") risks reading as self-promotion / a pat on his own back / fishing for
    accolades. Shift the weight to the reader's reflection. He should be the curious peer asking, not
    the example to follow. Cut or minimize the personal-anchor when it tips into look-what-I-do.
  - **"That's the part I want more people in this field to feel" is an AI-ism. Cut, do not reword.**
    Same family as the savior/"feed the community" move. Banned-feel even with no banned words.
  - **Aim for curiosity and critical self-reflection, never doom-and-gloom or black-and-white.** The
    job is to get the reader thinking honestly about how they see themselves in their career, not to
    sound an alarm and not to center himself.
  - **Prefer a specific, real question over an obvious binary.** He killed "Are we going to be part of
    the transformation or bail out?" as too obvious. Better: "Have you been getting top-down requests
    to get more involved in this?" / "How are you preparing yourself?"
  - **Weave in real community vocabulary, but only what is actually circulating.** "Talent engineer"
    is grounded and gaining traction in TA (xAI posts the title; Charlie Kerr @ Uniswap publicly
    defining it; Metaview wrote it up as treating the recruiting desk like an engineering problem).
    "High IC" is NOT a TA term (broader tech career-ladder language, ~zero TA traction per Grok),
    flag it as borrowed if used. Honesty/originality bar applies to borrowed vocabulary too.
  - **Keep unverified third-party facts out of the post.** Generalize company references ("AI-native
    companies") unless Aston personally verifies and chooses to name them, per the defensible-claims
    rule.

* On the token-cost follow-up, Aston flagged that "The part that got me was..." and "where the money went"
  read as AI, not him. Same failure mode as the 2026-06-07 manufactured beats ("Man, the stuff I found,"
  "And the part that really got me?"). These setup-and-reveal phrases ("the part that X," "here is the part")
  are a recurring tell. Cut them, narrate the actual event plainly ("Here is what was happening...").
* **The method that worked again: Aston paraphrased the whole post in his own words and told me to build from
  that.** His spoken/written paraphrase is the source of truth for voice and for what the post is even about.
  His paraphrase reframed the post entirely (from a vague "ghost token" cost story to a specific 3-engine
  research-chain differential), so the paraphrase carries the angle, not just the wording.
* **Numbers honesty is part of voice here.** Aston rejected a headline $24/day ccusage figure because it was
  his whole day's spend plus a Pro subscription muddying it, not a clean per-run cost. He will not stand behind
  a number he cannot defend. Only claim hard-measured figures (the Perplexity API `usage.cost` line), never a
  bundled or inferred dollar delta. When unsure a number is defensible, ask or cut it.
* **Cut jargon the audience will not parse.** He flagged "cache-read tokens" as a term his TA/HR audience will
  not know. Say it in plain language (three calls, output cut off, paid for nothing usable).
* **Next time:** start from his paraphrase, strip "the part that got me / here is the part" reveal-beats, only
  table hard-measured numbers, and keep technical terms in plain speech. The full standing ruleset
  graduated to `CLAUDE.md` ("Drafting discipline", 2026-06-09) as five blocking pre-output checks.
  Reference post (Aston's final, saved verbatim): `2_drafts/2026-06-09_token-optimizer-hidden-bottleneck.md`
  (IP-003 follow-up to the 2026-06-07 token post).

### 2026-06-07 — Drafts had drifted too polished and "Claude-ish"; default to raw stream-of-consciousness on excited/personal posts

* Aston flagged directly that recent post structures read bland and over-polished, like his voice was
  being sanded off. The pattern: I default to "clean it until it's safe," and safe reads as Claude,
  not as him. He wants posts to carry the geeky, in-the-moment excitement of the actual discovery
  ("wow, this is crazy, I found all these small problems I'd never have caught"), not a tidy recap.
* **The method that worked: he talked the post out loud, and I blended his verbatim phrasing instead
  of restructuring it.** His spoken narration is the source of truth for voice. Capture his actual
  words and rhythm, then make only the minimal edits the anti-word gate forces. Do NOT rebuild his
  sentences into clean 3-4 sentence paragraphs.
* **What is HIM (protect these):** short fragments and one-line gut reactions, conscious-narration
  rhythm, a rhetorical mid-thought question ("...with every new technical piece getting bolted on?
  Turns out it just isn't there anymore"), and his own phrases: "ghost tokens," "what the heck that
  even means," "gone right over my head," "rein in," "one hell of an experiment," "it was crazy what
  got uncovered." Excitement shows as specificity (the real moment), not louder adjectives.
* **What read as AI and got cut:** manufactured punchy beats like "Man, the stuff I found" and
  opener-shells like "And the part that really got me?" / "Here's the part..." He will not say those.
  Over-smoothing into symmetrical, formal paragraphs is the core failure mode.
* **"To be honest" is an AIism, not his phrase (corrected 2026-06-07).** Aston cut it from his final
  and named it directly: it has crept into his speech from working closely with me, but it still
  reads as AI filler. Treat it as banned in his content (alongside the anti-word gate list), and do
  not protect it as his vocabulary. Watch for other Claude-contamination tells leaking into his
  drafts the same way.
* **The gate still applies, but rewrite in his plain speech, not clean Claude prose.** On this post I
  only had to touch three words: "optimize" (banned → "rein in"), "not only X but Y" (banned
  parallelism → "cut down on calls while keeping the quality"), and dropped a filler "actually."
  Everything else stayed his.
* **Why it matters:** this is the difference between *sounds like him* and *is him*, and the drift was
  accumulating across posts. He wants the framework refined so this stops recurring.
* **Next time:** on any excited or personal post, start from how he would say it out loud (ask him to
  talk it out if useful), keep the fragments and reactions, keep length lean and to-the-point, and
  treat the anti-word gate as a light scalpel on his words rather than a license to re-polish the
  whole thing. Reference post: `3_published/2026-06-07_token-cost-quick-win.md`.

### 2026-06-04 — "So..." is intentional stream-of-consciousness, not a banned cliffhanger

* On the multi-model research-engine post, Aston restored a "So..." opener I had flagged under the
  anti-word guide's triple-dot ban. His read: he uses "So..." (and that kind of trailing ellipsis)
  to narrate his own train of thought, as if talking the reader through his thinking in real time.
  That is a different move from the artificial-suspense cliffhanger the guide is targeting.
* **Why it matters:** the triple-dot ban exists to kill manufactured suspense, not to flatten his
  conscious-narration voice. Misapplying it sands off something that reads as him.
* **Next time:** do not flag a triple-dot when it is narrating thought ("So... I built", "and then
  I wondered..."). Still flag it when it is used as a bait cliffhanger before a reveal. When unsure,
  ask which it is rather than cutting it by default.

### 2026-06-03 — First calibration pass: collaboration over offloading, no circular proof

* **Aston stands against cognitive offloading and for AI-human collaboration.** A post that
  celebrates letting AI think or decide for him is off-position. The line: offload the redundant and
  the mechanical, never the judgment. This killed the "system that tells you to do nothing" pitch on
  positioning grounds (and it was also a played-out post type he has seen a lot of).
* **A proof point where the AI just agrees with him is a self-fulfilling prophecy, not a signal.**
  The "advisor caught a red flag that matched the client" pitch failed because he had fed the agent
  his read and it reflected it back, so the client agreeing was downstream of him, not independent.
  Examples must show the human adding something the system did not already have, never the system
  confirming him.
* **He is allergic to derivative angles.** "I've seen a lot of these types of posts" is a kill
  signal. The originality bar applies to the framing, not just the topic.
* **Why it matters:** these are his core positioning guardrails, they shape both what gets pitched
  and how he is portrayed in any draft.
* **Next time:** never pitch cognitive-offloading framings, screen every example for
  circular/self-confirming logic before pitching, and pressure-test whether the angle is one the
  feed is already saturated with.

---

## Idea Sources

### 2026-06-13 — POSITIONING SHIFT (governing direction, read this first)

Aston named a real morph in focus and audience during an idea run. This reshapes what gets pitched
from here. Read before generating any candidate angles.

* **The protagonist changed.** Old frame: his desk at the center, "here's my recruiting+AI build
  this week." New frame: the *profession and the individual practitioner* at the center. He has been
  deep in code long enough that his center of gravity moved, and now he wants to turn around and
  bring people with him. Stop forcing the recruiting-work-as-post-engine blend, it reads as pressing
  too hard.
* **Hard rule: no client content, ever, and especially nothing confidential.** Client-specific work
  and confidential roles are off the table as post engines. This killed the Carpenter Tech "returning
  client" idea outright (it was a confidential backfill). Cut these at idea stage, do not pitch them.
* **The tipping point: the "talent engineer" idea** (from a YouTube video that stuck with him). The
  role is no longer "recruiter in a chair filling jobs." Execs are pressing IT and HR teams on AI and
  *skipping the TA boots on the ground entirely.* That gap is his vantage point, and almost nobody
  speaks from it. This is the new spine.
* **Audience, two concentric rings:**
  - **Inner ring (his tribe):** AI-forward TA/HR peers who already get that workflows and roles are
    changing. Reference point: Promptmates.ai (senior TA/HR folks talking AI workflows, prompts,
    market shifts, how the role is changing). He wants to *think alongside* them.
  - **Outer ring (his mission):** the "I can't do this / I'm not nerdy enough / my AI is banned / no
    funding" TA/HR majority, tangled in policy and fear-noise. He wants to be a **beacon**: you do not
    need a sanctioned tool or a budget, you need willingness. Explore at the personal level.
  - Founders/execs still read over the shoulder, now with an edge: you are pressing IT and HR and
    ignoring the people who actually touch the talent.
* **The build-in-public reframe.** The recruiting OS stays as content, but the frame flips from "look
  what I made" to "here's a piece you could make too, and I'm getting comfortable shipping imperfect
  things so I can eventually teach this." Generosity and permission, not show-and-tell. Recruiting
  practice stays as credibility *texture*, never the headline.
* **Why this aligns with the tracker (reassurance, not a gamble).** His highest-engagement posts were
  identity/journey (AI learning journey 3.6%, origin story). His floor posts were tool show-and-tell
  (#claudecode, the experimental Claude post). Moving toward "the role is changing + permission to
  explore" is moving toward what already wins and away from what floors. Instinct and data agree.
* **This is the next chapter of the Personal OS spine, not a departure.** Personal OS was "I am
  building one." This extends it to "the profession is becoming talent engineers, and I want to help
  you become one too." Continuity with [[the 2026-06-03 build-in-public direction]] below.
* **Next time:** mine his *learning and role-shift threads* (what he is exploring, where he sees the
  role going, the exec-skips-TA gap, the beacon/permission take), not just shipped deliverables.
  Add a pre-rank lens: does this teach, give permission, or advance the role-shift story? If it is
  client work or a tool tour, cut it. First concrete move on the table: an anchor/manifesto post built
  from his own 2026-06-13 words, planting the flag the way the Personal OS thesis post did.

* **Beacon-pillar grounding guardrails (full ICP Council, 2026-06-13, unanimous PASS, all seats
  GROUNDED: SOLID).** Aston asked the council to stress-test the beacon angle for over-generalizing /
  over-sensationalizing. It passed, with four standing guardrails that apply to every beacon-pillar
  post, not just the first:
  1. **Lead with policy-whiplash + self-doubt, NOT "AI is banned."** Grok feed evidence: outright AI
     bans barely show up in TA/HR posts; the real, well-supported pattern is mixed/inconsistent
     guidance (pushed to use AI then restricted, approval mazes) plus imposter-syndrome / "falling
     behind." The hard-ban frame overgeneralizes off a premise the feed does not support.
  2. **Do not call AI skills universally "table stakes" across TA (OpenAI/D).** Adoption, client
     tolerance, and compliance vary widely by segment. Frame as a *growing* pressure and a *personal
     capability gap*, never a universal failure of the field.
  3. **Respect the burnt-out desk's time (Gemini/C, the primary target, the only HIGH on the panel).**
     "Learn on your own time" risks landing tone-deaf to a recruiter drowning under a req load. Keep
     the on-ramp ultra-low-friction (ten minutes with a tool she already uses), and acknowledge the
     time/burnout reality rather than ignoring it.
  4. **Do not conflate personal sandbox play with bypassing governance (Gemini/A + B).** Be explicit
     this is personal skill-building and mindset, not a claim you can or should skip security, bias
     testing, or compliance. Name the real constraints as legitimate.
  Freshness: present in the feed but NOT saturated (Grok FRESH: NO-but-not-saturated). The generic
  "go learn AI" exhortation exists, so differentiation comes from his specific peer / recently-
  non-technical / recruiting-native voice and the talent-engineer vantage, never the general pep talk.

### 2026-06-03 — Weekend build: multi-model research engine (Perplexity + Gemini + Grok MCPs)

Top-tier Well-1 accomplishment, flagged by Aston as a candidate for the next post. Lead tomorrow's
mine with this, and see the directive in the last bullet before pitching it.

* **What he built.** His first remote MCPs, one each for Perplexity, Gemini, and Grok, each serving
  a distinct research purpose, wired into the `recruiter` workspace to pull deeper talent and
  competitor intelligence. Claude orchestrates: it runs the engines, then advises on the consensus,
  the divergences, where each erred, and which was accurate.
* **The part he is most excited about.** Getting to explore and evaluate each model's deep-research
  ability head to head, building a scoring rubric with Claude, plus an "engine routing" /
  decision-routing layer that decides when to use which model. He calls it the most successful thing
  he has built toward the Personal OS, a long-held dream of using multiple models to enhance his
  day-to-day value.
* **How he built it, which is itself the story.** One pillar at a time, deliberately not letting
  Claude blow through all of them. They debugged together. He is learning every layer of the
  infrastructure rather than offloading his thinking, the collaboration thesis made concrete. Leaned
  hard on guardrails (the routing) and started learning API/token cost economics (which model is
  overkill, which is overvalued for a use case, as token costs rise).
* **Why it matters:** near-perfect proof of the spine in one real build, and it connects straight to
  the "intuition is the calibration layer" idea below.
* **Directive for tomorrow's run (Aston, explicit):** bring an UNBIASED read. Do not ride his
  excitement into a pitch. Validate landing potential first with outside signal (Grok `search_x` /
  `WebSearch` on what the field is saying about multi-model research, MCPs, model bake-offs, rising
  API/token cost) and the tracker, then say honestly whether it lands and which angle is strongest.
  Candidate angles to test: the bake-off findings (which model wins at research and why), the
  engine-routing decision layer, the cost-economics lesson, or the "build one pillar at a time,
  learn don't offload" meta-story.

### 2026-06-03 — The live spine: human/intuitive context as the calibration layer

Aston's own reframe, pulled from his spin on the "AI won't replace recruiters" calibration pitch.
The original thinking he wants to write toward:

* **AI understands context (data, history, patterns) but not human context (intuition, the
  intuitive read on a person). That intuitive read is his input, and feeding it in is what
  calibrates the system.** Collaboration, not automation, and his judgment is the irreplaceable
  layer. The recruiter is not replaced, the recruiter is the calibration layer.
* This absorbs the "calibration" theme from the rejected advisor pitch but flips the mechanism: the
  value is the human supplying what the model structurally cannot, not the model agreeing with the
  human.
* **The example (his, 2026-06-03): "what good looks like."** An AI reads a job description, pulls
  the keywords and skills, and infers the industry focus, and it gets that surface layer right. But
  the qualities the hiring manager actually wants surfaced in the intake *conversation*, which the
  model has no access to unless Aston grants it. Stack on his own resume-evaluation instincts (what
  he personally hunts for, whether a profile truly matches the role) and you have judgment the model
  cannot infer from the JD alone. Feeding that in teaches the system how he thinks, so in a pinch it
  advises him on principles already aligned to his, and sometimes widens his lens. Non-circular
  because his input adds information the model never had, it is not the model reflecting his belief
  back. The payoff line: the calibrated system gives back more than he put in.
* **Why it matters:** this is the strongest and most original vein from the first calibration, and
  it ties straight to the Personal OS spine (build collaboration, not offloading).
* **Next time:** pitch toward "human intuition as the calibration input to the system," always
  anchored on a concrete moment where his read added what the model missed. Ask him for that moment
  if one is not already in the recent work.

### 2026-06-03 — AIC is dated, the thesis is already posted, the live well is building in public

Aston flagged this directly. Read it before pitching anything that leans on the AI Certification
Program or the prompting-to-systems evolution.

* **The AIC how-to is stale.** When he built it, the lesson was how to prompt an LLM and how to
  manage ethical guidelines. That was right for the prompting era. The field has moved on: AI is now
  good enough to draft its own prompts, so the skill has shifted from *prompting* to *building
  systems* around the model. Teaching prompting now reads as behind the curve. Do not pitch AIC as
  current how-to.
* **The evolution thesis is ALREADY POSTED, do not re-pitch it.** Aston has publicly shared the
  arc (prompting era to systems era) AND his "Personal OS" thesis: that people should be building a
  personal operating system of AI systems, plus his view on how to go about building one. That
  ground is covered. Re-explaining the thesis would repeat himself. The thesis is now his established
  *position*, the spine future posts build ON, not a reveal to make again.
* **The live, untapped well is building the Personal OS in public.** Aston is not just advocating
  the Personal OS, he is building one. This workspace (Content Studio) and the sibling
  `recruiter` agent are the working prototype, this content agent included ("you are my
  prototype"). The fresh content is the build itself: design decisions, what broke, what surprised
  him, how the pieces connect (shared memory, the two-tier memory split, proactive idea digests,
  the tracker loop). This is build-and-friction content, which the tracker already names as his
  strongest vein. Show the machine, do not re-describe the blueprint.
* **Treat Personal OS as an ongoing series, not one-off posts.** New posts should reference and
  extend the existing Personal OS posts (a build update, a lesson, a piece he added), so the
  audience follows a story instead of hearing the same idea twice. Each post moves the build forward.
* **Some AIC fundamentals stay evergreen.** Human judgment over the model's confident wrong answers,
  and ethical guardrails as a discipline, can still anchor a take. Use those as evergreen, not as
  the headline.

* **Next time:** the spine to write toward is "AI got good at prompting itself, so the skill moved
  to building systems, and here is me building my Personal OS." Pitch the build journey of this
  prototype, framed as the next chapter of his existing Personal OS series. Never re-pitch the
  thesis itself as new, and never pitch AIC prompting how-to as fresh. Before pitching a Personal-OS
  angle, sanity-check it against what he has already posted (Post Tracker / Post Archive) so it
  advances the series rather than repeating it.

### 2026-06-03 — Starting wells (from what produced the best posts so far)

The top-performing posts all came from Aston's own hands-on AI building, not commentary. Mine
these veins first:

* **Building his own AI tools and workflows.** The Cowork / context-gap post (top reach) and the
  voice-interview / speaking-vs-writing post both came from him actually constructing something
  with Claude. Real build, real friction, real insight. Strongest well.
* **His AI learning journey and origin story.** The "how I first got into AI" narrative earned the
  highest engagement rate. The arc of going down the rabbit hole and figuring it out resonates.
* **The AIC certification program he built for TA/HR.** Milestones, design decisions, what he
  learned teaching others. Largely untapped as content.
* **Tool evaluations that changed how he works.** NotebookLM for research synthesis was one post.
  Any eval where a tool shifted his actual workflow is a candidate.
* **Recruiting-practice moments where AI met the real job.** Application-bot quality signals (998
  impressions, drew a comment) came from the intersection of his recruiting work and AI. The
  `recruiter/` workspace is full of these.

* **Next time:** when mining `recruiter/` and auto-memory, weight build-and-friction stories
  over opinion takes. Aston's authority is that he actually does the work.
