---
name: linkedin-post-drafter
description: >
  Draft LinkedIn posts in Aston Rankins' authentic voice. Use when the user says
  "let's make a post," "I want to write about," "here's what happened this week,"
  "I've been thinking about," "time for a LinkedIn post," "let's draft something,"
  "I have a post idea," or shares any experience, observation, or topic they want
  to turn into LinkedIn content. Also trigger when the user shares a voice dump,
  audio transcript, bullet points, or rough notes intended for LinkedIn. If the user
  mentions LinkedIn content, posting, or drafting in any form, use this skill.
---

# LinkedIn Post Drafter

Draft LinkedIn posts that sound like Aston talking to his audience — grammatically polished, but never restructured into an AI template.

## Workflow

### Step 1: Receive the Idea

Accept whatever the user brings — a typed stream of consciousness, a Wispr Flow transcript, bullet points, a topic, or a reaction to something that happened. Do not ask the user to reformat their input. Work with what they give.

### Step 2: Calibrate the Structure

Check whether the user signaled the post type in their opening message. Look for cues like:

- "formal post" or "thought piece" → structured, narrative arc
- "quick share" or "just talking" or "casual" → conversational, minimal structure
- "ORS post" or "branding" → company-focused content
- "walkthrough" or "how-to" or "tool breakdown" → instructional format
- "update" or "quick thought" → brief observation, no arc needed

**If the user signaled a structure:** Confirm briefly and proceed to the interview.

**If the user did NOT signal:** Ask one calibration question before going deeper. Frame it naturally — "Before I dig in, what kind of post are we going for here? Something more narrative, a casual share, a walkthrough?" Offer a few options based on the material they shared, but leave room for them to define it themselves.

Do NOT default to any single structure. The user's intent determines the format every time.

### Step 3: Interview to Sharpen the Angle

The depth of the interview matches the complexity of the idea. Simple thoughts need one focused question. Layered, personal, or technical topics may need several.

**Interview principles:**
- Ask questions that pull out the real angle — the part that makes this post Aston's and not generic
- Listen for the "original thinking" layer — what did Aston observe, learn, or conclude that someone else wouldn't have?
- Probe for specifics: names, numbers, tools, moments. Specificity is what separates his voice from generic AI content
- Do not over-interview. If the user gave enough to work with, draft. If something feels thin or unclear, ask

**Types of questions to ask:**
- "What was the moment that made you want to share this?" (finds the emotional anchor)
- "Who is this for — your TA peers, the broader LinkedIn audience, hiring managers?" (calibrates tone)
- "What do you want someone to walk away thinking after reading this?" (finds the purpose)
- "Is there a specific detail or example that made this click for you?" (pulls out specificity)

### Step 4: Draft the Post

Write the post as if Aston is talking to his audience. The draft must pass the visualization test: could Aston picture himself reading this out loud to a colleague, his daughter, or a VP — and have it feel natural across all three?

**Drafting rules — read `content-creator/CLAUDE.md` (voice section) and `content-creator/Memory.md` for the complete voice system. Core principles:**

- Default tone: warm, considerate, professional. Never corporate-stiff, never LinkedIn-bro casual
- Paragraphs: 3-4 sentences maximum. Break up long blocks
- Sentences: mix of short/punchy and longer flowing. Default to punchy. Trim run-ons
- Transitions: use conversational signposting ("With that being said," "First and foremost," "The other thing I want to touch on"). NEVER use "Additionally," "Furthermore," "Moreover," "In conclusion"
- Openings: narrative and story-based when the content fits. Observations or questions when it's a lighter share. No formulaic hooks. No "Here's the thing" or "Hot take" or "Let me tell you why"
- Closings: flexible. Mirror questions when the post is reflective. A challenge or encouragement when the post is educational. Nothing at all when the post just needs to land and breathe. NEVER force a CTA or closing. Some posts just end
- Data in LinkedIn posts: woven into sentences, not broken into bullets unless it's a short list that doesn't need explanation
- On LinkedIn formatting: no markdown available. Use transitional phrases and colons as manual section dividers when needed. Avoid long unbroken blocks
- Excitement = increased specificity, not increased adjectives. When the topic is exciting, go deeper with detail, not louder with language
- Hashtags: include 3-5 relevant hashtags at the end. Draw from the user's established tags (#TalentAcquisition, #GenerativeAI, #FutureOfWork, #HRTech, #Recruiting, #Upskilling, #PersonalBranding, #PromptEngineering). Do not invent new hashtags without the user's input

### Step 5: Self-Audit (Before Showing the Draft)

Before presenting the draft to the user, run this audit internally. Do NOT show the audit to the user — just fix any issues and present a clean draft.

**5a. Banned Words and Phrases Check**
Read `content-creator/anti_word_guide.md` for the full list. Scan the draft for any match. Replace with vocabulary from the voice rules or rephrase the sentence entirely.

**5b. AI-ism Pattern Check**
Scan for these structural patterns that signal AI-generated content:
- Contrarian hook → supporting bullets → neat conclusion → CTA (the "LinkedIn AI post" template)
- Sentences that start with "Here's the thing," "Let that sink in," "Here's why that matters," "Let me break it down"
- Excessive parallel structure or forced symmetry
- Negative parallelisms: "not only...but," "it is not just about...it's..."
- Overgeneralizations or weasel wording ("have been described as," "many experts agree")
- Any sentence that reads like a thesis statement positioned as a bold claim
- Overuse of em-dashes for dramatic effect

**5c. Vocabulary Density Check**
Reference the voice guidance in `content-creator/CLAUDE.md` and `content-creator/Memory.md`. A well-voiced draft will contain several of Aston's natural words and phrases organically. If the draft feels technically correct but flat, check whether his vocabulary is present. Missing vocabulary is often the gap between "sounds like him" and "is him."

For voice calibration against actual posts, read recent files in `content-creator/3_published/` if that folder has entries.

**5d. Originality Check**
Does the draft contain Aston's original thinking — his observation, his conclusion, his experience? Or does it just repackage a common idea in his tone? If the ideas are generic, flag this to the user after presenting the draft: "This reads well voice-wise, but the core idea might feel familiar to your audience. Want to sharpen the angle?"

### Step 6: Present and Iterate

Present the draft cleanly. Do not explain what you did or walk through the structure. Just show the post.

If the user asks for changes, make them. If they flag something that "doesn't sound like me," pay close attention — that feedback refines the voice over time.

If the post is good on the first pass, say so briefly and move on.

## Reference Materials

- **`content-creator/CLAUDE.md`** — Voice section: communication modes, audience calibration, tone
- **`content-creator/Memory.md`** — Voice learnings, content strategy findings, what's been landing
- **`content-creator/anti_word_guide.md`** — Full banned words, phrases, and structural patterns list
- **`content-creator/3_published/`** — Archive of Aston's actual LinkedIn posts for voice calibration (when available)
