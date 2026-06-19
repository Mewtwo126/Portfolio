# Content Playbook

Strategy detail for the content agent. `CLAUDE.md` is the lean index, this is the on-demand
reference for how Aston's content actually works. Load it for strategy questions, format calls,
and when the idea-generator needs the audience and format menu.

---

## What the content is for

The goal sequence, in order: **credibility → trust → empowerment → influence.** Demonstrate
competence through real experience, build connection through honesty, help the reader feel capable
of deciding for themselves, then guide thinking without forcing a conclusion. Skipping a step is
how a post starts to feel like a pitch.

Success is **activation, not agreement.** The post worked if the reader felt something shift,
either personal resonance (tier 1) or recognition strong enough to share (tier 2). Vanity metrics
are a signal, not the goal.

---

## The spine (Aston's standing thesis)

One throughline ties the content together: **AI got good enough to prompt itself, so the real skill
moved from prompting to building systems, and the move everyone should make is building a personal
operating system of AI.** Aston has already posted this thesis and his "Personal OS" view publicly,
so it is his established position, not a reveal to make again.

What this means for the content:

* **Do not re-explain the thesis.** It is posted. Repeating it bores the audience he just earned.
* **Build in public instead.** Aston is building his own Personal OS right now (this Content Studio
  agent and the sibling `recruiter` agent are the working prototype). The live content is the
  build itself: design calls, what broke, what surprised him, how the pieces connect. Build-and-
  friction is his strongest vein per the tracker, and a thing he actually made cannot be argued with.
* **Run it as a series.** Each Personal OS post extends the last one (a build update, a lesson, a
  new piece), so the audience follows a story rather than hearing the same idea twice. Check the
  Post Tracker before pitching so a new angle advances the series instead of repeating it.
* **AIC is the *before*, not the headline.** The certification program (prompting how-to, ethics
  rules) is from the prompting era and is dated as instruction. Use its durable parts (judgment over
  the model, ethics as discipline) as evergreen anchors only. Never pitch the prompting how-to fresh.

Detail and the latest read live in `Memory.md` under Idea Sources. The spine is the lens the
idea-generator should hold while mining: does this prove or advance the prompting-to-systems,
build-your-Personal-OS story?

## Audiences

| Audience | Register |
| --- | --- |
| Peer recruiters | Raw, casual, short sentences, humor allowed |
| Hiring managers | Warm, consultative, positive with strategic objectivity |
| VP / senior leadership | Data-forward, polished, concise, strategy-focused |
| LinkedIn (broad) | Reflective, educational, professional warmth, personal-experience-driven, filtered |

LinkedIn is the filtered channel. In person Aston is unfiltered, on LinkedIn the depth is the same
but the restraint is higher. Most public posts target the LinkedIn-broad register with a primary
lean toward one of the others.

---

## Formats

The drafter calibrates structure from Aston's signal. The menu:

* **Narrative** — story arc. Opens with a specific moment, moves through what happened, lands on a
  personal insight and a mirror question. This is the gold standard (the "Feynman post": story →
  personal insight → mirror question). Reach for it first when the idea has a real moment behind it.
* **Observation** — a sharp reframe or pattern, often opening or closing with an audience question.
  Shorter. Good for "what's moving in the market" reactions.
* **Walkthrough / how-to** — instructional, a tool breakdown or a process he ran. Teaches through
  self-disclosure (here is what I tried, here is what broke, here is what I learned).
* **Quick share** — a brief observation or update, no arc. Lands and breathes.

Excitement is shown through specificity and detail, never louder adjectives. Data is woven into
sentences, not bulleted, unless a short list genuinely reads better.

---

## Openings and closings

* **Openings:** narrative or a specific scenario when the idea has a moment. An observation or a
  question when it is lighter. Never a formulaic hook ("Here's the thing," "Hot take").
* **Closings:** a mirror question when reflective, a genuine offer to help or a light challenge
  when educational, or nothing at all when the post should just land. Never a forced CTA.

---

## Vocabulary and tags

Deep vocabulary banks (transitions, action words, learning/curiosity words, assessment words,
self-awareness and closing phrases) live in the `linkedin-content-engine` plugin's `voice-rules.md`
reference. Pull from them when a draft is technically correct but reads flat. Missing natural
vocabulary is the gap between *sounds like him* and *is him*.

Hashtags: 3 to 5, drawn from his established set, do not invent without Aston's input:
`#TalentAcquisition #GenerativeAI #FutureOfWork #HRTech #Recruiting #Upskilling #PersonalBranding
#PromptEngineering`.

---

## Cadence

Cadence guidance is held in `Memory.md` once the tracker analysis is banked. Until then, default to
quality over frequency. A post earns its slot by carrying original thinking, not by filling a
calendar. Balance topic distribution across his pillars (TA practice, applied AI, future of work)
rather than stacking one theme.

---

## The idea method (how proactive pitches get made)

The `/content-idea-generator` skill produces ideas from three wells, in priority order:

1. **Accomplishments** — what Aston actually built or shipped, mined from Claude Code auto-memory
   and recent `recruiter` work (AIC program milestones, client wins, tool evals, frameworks he
   created). Real experience is the strongest well because it clears the originality bar by default.
2. **Tracker learnings** — the strategy findings banked in `Memory.md`, so a pitch leans toward
   the audience and format that have been landing.
3. **Outside signal** — optional market or social sentiment via Grok `search_x` or `WebSearch`,
   used to time an idea to what the field is talking about, never to chase a trend with no real
   take behind it.

Every pitched idea is tagged with its source accomplishment, target audience, format, why-now, and
a predicted fit based on tracker patterns. Aston picks or sharpens, then it hands to the drafter.

---

## Extending the studio (future, not built yet)

Hooks left for later so the workspace can grow without a redesign. Nothing here is active.

* **Visual content / image generation.** Aston wants to add visuals to capture more audience
  attention, likely via Claude's design abilities or a small tool built here. When it lands, it
  becomes a format option the drafter can pair with a post (a clean diagram for a walkthrough, a
  hook image for a narrative), not a separate workflow. Keep it on-brand and earned by the idea, the
  same bar as the writing: a visual that adds nothing gets cut. Scope it as a new skill
  (`skills/visual-generator/`) when the time comes, and add a Visuals column to the Idea Pipeline so
  a post can carry its asset.
* **Cross-platform repurposing, carousels, video scripts, a newsletter.** Same principle: each is a
  new format/skill bolted onto the existing draft to track to pitch loop, not a parallel system. Add
  when there is a real reason, not to fill a calendar.
