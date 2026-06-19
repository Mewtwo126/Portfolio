# Anti-Word Guide & Voice Audit Gate (Content Studio)

This is the strict four-check pre-output audit gate for everything drafted in Aston Rankins'
voice inside this workspace: LinkedIn posts, post variations, idea-pitch copy, and any public
content. It is ported from the canonical recruiting guide and adapted for content. The closing
rule is the one real difference (content closes with an open door or mirror question, not an
email signature).

This ruleset **overrides** any conflicting guidance in `CLAUDE.md` or in the
`linkedin-content-engine` plugin's own banned-patterns reference.

**This is the single pre-output gate.** The drafting-discipline checks that used to live in
`CLAUDE.md` now live here as Check 6, so there is one list to run, not two. A voice correction is
not "banked" until it appears in this file. `Memory.md` records the *why*; this file records the
*rule that gets checked*.

---

## Check 0: Pre-Flight (run BEFORE drafting a single sentence)

Two questions, answered explicitly in your working notes before you write anything in Aston's voice.
This step exists because the most common failures are decided before the first word, not caught after.

1. **Register?** Classify the post:
   * **Excited / discovery / geeky build** → short fragments and one-line gut reactions are HIM.
     Conscious-narration momentum. Keep them.
   * **Observational / reflective / peer-level / educational / vision** → flowing, connected
     sentences. He links clauses with *and / because / so / then* and comma-linked clauses, carrying
     a thought through rather than landing each beat separately. Fragments here read as AI.
   * The register signal is the post's emotional mode, not a global preference. When unsure, ask.
2. **Use his words when you have them.** When Aston has given his own spoken or written paraphrase,
   it is the source of truth for BOTH the voice and the angle. Blend his verbatim phrasing, do not
   restructure it into cleaner prose. **Do not force a talk-it-out when he has not.** Default to
   drafting from the available direction. Aston does not always want to talk a post out first, he
   will signal when a draft does not match where his head is at, and that is the cue to get his words
   and rebuild. Only ask him to talk it out up front when you genuinely have nothing to anchor a
   voice-heavy or personal post on. Alignment tightens through his feedback on drafts over time, the
   goal is lockstep, not a gate on every post.

---

## Check 1: Banned Words Sweep

Do not use these words or their direct derivatives. If a banned word fits best, **rewrite the
entire sentence** rather than swapping in a weak synonym. Forced synonyms read worse than
restructured sentences.

| Banned Word | Reason & Alternatives |
|---|---|
| **align** | Classic AI filler. Use *"carry over," "connect," "fit," "match,"* or restructure. |
| **leverage** | Overused corporate jargon. Use *"apply," "use," "draw on,"* or restructure. |
| **empower** | Sounds engineered and patronizing. Use *"allow," "help," "enable,"* or restructure. |
| **enhance** | Weasel word. Use *"improve," "strengthen," "build,"* or describe the actual change. |
| **accelerate** | Overused. Use *"speed up," "drive," "shorten,"* or specify the action. |
| **optimize** | Sounds robotic. Use *"improve," "tune,"* or specify the exact change. |
| **streamline** | Trite corporate-speak. Use *"simplify," "cut down," "speed up,"* or restructure. |
| **robust** | Overused tech jargon. Use *"strong," "proven," "dependable," "thorough."* |
| **scalable** | Tech filler. Use *"adaptable," "built to grow,"* or specify the capacity. |
| **seamless** | Never actually true. Use *"smooth," "direct," "easy,"* or restructure. |
| **holistic** | Vague and academic. Use *"full-cycle," "end-to-end,"* or restructure. |
| **integrated** | Vague. Use *"connected," "linked," "unified,"* or restructure. |
| **intuitive** | Overused product jargon. Use *"straightforward," "easy to pick up," "natural."* |
| **transparent** | Weasel word. Use *"clear," "open," "direct."* |
| **results-driven** | Cliché. Let the evidence show the results, do not state the label. |
| **reliable** | Vague. Use *"dependable," "proven," "consistent,"* or show the track record. |
| **actually** | Weak filler, also banned as a sentence opener. Remove to tighten. |
| **additionally** | Formal transition. Remove or start a new sentence. |
| **furthermore** | Formal transition. Avoid entirely, start a new sentence. |
| **moreover** | Formal transition. Avoid entirely, start a new sentence. |

---

## Check 2: Banned Phrases Sweep

Avoid LinkedIn-AI filler, corporate cliches, and weasel wording.

* **LinkedIn-AI openers / hooks**: *"Here's the thing," "Hot take," "Pro tip," "The hard truth is,"
  "Let's be honest," "To be honest," "Let that sink in," "Read that again," "I'll say it louder for the people in
  the back," "Unpopular opinion," "Plot twist," "Spoiler alert," "Can we talk about," "Here's what
  nobody tells you," "Not gonna lie."*
* **Verb clichés**: *"stands as / serves as"* (use *"is"*). *"excited to partner / thrilled to
  share"* (warm, not eager). *"plays a vital/crucial/pivotal role," "is a testament," "is a
  reminder," "underscores its importance."*
* **Weasel wording**: uncited generalizations like *"studies show"* or *"experts agree."* If you
  cite a stat, name the exact source.
* **Setup-and-reveal beats (recurring tell, flagged 06-07, 06-09, 06-13)**: *"the part that got me,"
  "the part that really got me," "here's the part," "where the money went," "what I didn't expect,"
  "Man, the stuff I found."* These manufacture a reveal even with zero banned words present. Cut them
  and narrate the actual event plainly ("Here is what was happening...").
* **Claude-contamination tells**: *"to be honest" / "to be honest."* This has crept into his speech
  from working with Claude but still reads as AI filler. Banned in his content, do not protect it as
  his vocabulary. Watch for other Claude tells leaking in the same way.

---

## Check 3: Punctuation & Structural Patterns

AI writes in recognizable templates. Strip these to protect authenticity.

1. **No em-dashes (—)**. Banned. Use commas, periods, or restructure. Check headers too.
2. **No semicolons (;)**. Break into two sentences or use a simple conjunction.
3. **No triple-dot cliffhangers (...) for artificial suspense.** Qualifier: the ban targets
   manufactured suspense before a reveal only. A trailing *"So..."* or *"and then I wondered..."*
   that narrates his live train of thought is HIM, do not flag it (corrected 06-04). When unsure
   which it is, ask rather than cutting by default.
4. **No negative parallelisms**: no *"not only X but Y,"* no *"it's not X, it's Y."*
5. **No binary templates**: no *"Stop X. Start Y,"* no *"Not this. Not that. But this."*
6. **No "It's never been easier/harder" paradoxes** or sweeping market state claims.
7. **No parallel bullet syndrome**: bullets should not all open with the same verb form.
8. **No formula shapes**: contrarian hook → bullets → "therefore" → CTA. No listicle-disguised-
   as-insight. No engagement-bait one-liner + line break.
9. **Register-rhythm match (flagged 06-15)**: sentence rhythm must match the Check 0 register.
   Fragments and one-liners are right for excited/discovery posts and wrong for reflective/educational
   ones, where his voice connects clauses with *and / because / so*. Read the draft aloud as if
   speaking to a peer. If it sounds like spoken bullet points rather than someone talking a thought
   through, it is mis-registered, revise it.

---

## Check 4: The Gut Check (Originality)

Ask: **Could any AI have written this for any general person?** If it reads like a template that
could apply to any recruiter or any creator, it fails.

The bar is **original thinking**. The core idea must be grounded in Aston's actual experience,
research, or pattern recognition. Tone alone is not enough. This is the difference between
*sounds like him* and *is him*. If the idea is borrowed, flag it so Aston can attribute, reframe,
or cut.

---

## Check 6: Drafting Discipline (graduated from CLAUDE.md, 2026-06-09 + 06-13 + 06-15)

The word/phrase/pattern sweeps are necessary but not sufficient. A draft can pass them and still
read as AI. Treat a failure on any one of these as a blocker, the same as a banned word.

1. **Build from Aston's own words.** When he talks or writes out how he would say a post, that
   phrasing is the source of truth for both the voice AND the angle. Blend his verbatim language, do
   not restructure it into cleaner prose. His paraphrase often reframes what the post is even about.
   (Secured at Check 0, verified again here.)
2. **No setup-and-reveal beats.** See Check 2. Narrate the actual event plainly instead of
   manufacturing a reveal.
3. **Every number must be defensible.** Only cite figures Aston can personally stand behind, meaning
   hard-measured, not bundled or inferred. Never headline a number that mixes in unrelated cost. When
   a number is shaky or its source is unclear, flag it or cut it, do not ship it.
4. **Translate for the reader, do not show raw mechanics.** The audience is senior TA/HR and founders,
   not engineers. Cut internal shorthand ("bake-off," "heavy payload") and unexplained jargon
   ("cache-read tokens," "truncated"). Translate anything deeper with a plain sentence or analogy,
   and connect the dots to why it matters.
5. **Advance the series, never repeat the last post.** Do not recycle the previous post's closing
   move, framing, or reflection. Check recent published posts first so each one moves the build forward.

---

## Pre-Output Checklist (The Gate)

Before showing or saving any content draft in Aston's voice, verify:

* [ ] **Pre-flight (Check 0) was done:** register classified, built from his words where available.
* [ ] No em-dashes or semicolons anywhere, including headers and hashtags.
* [ ] Every sentence checked against the Check 1 banned words.
* [ ] No LinkedIn-AI filler hooks, weasel statements, setup-and-reveal beats, or "to be honest."
* [ ] No banned structural patterns (negative parallelisms, binaries, formula shapes).
* [ ] **Register-rhythm matches** the post type (fragments for excited, flowing for reflective).
* [ ] **Drafting discipline (Check 6) clears:** built from his words, numbers defensible, jargon
  translated, advances the series.
* [ ] **Closing is an open door**: a mirror question, an audience question, a genuine offer to
  help, or a clean landing with no forced CTA. Some posts just end. Never close with finality and
  never bolt on an engagement-bait CTA. (This replaces the recruiting-email signature, which does
  not apply to public content.)
* [ ] **Visualization Test**: could Aston read this aloud to his daughter, a colleague, and a VP
  and have it feel natural across all three? If any one breaks, revise.
