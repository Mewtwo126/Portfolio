---
name: post-performance-analyzer
description: >
  Analyze LinkedIn post performance data and identify content patterns. Use when the user says
  "how are my posts doing," "analyze my LinkedIn data," "what's working on LinkedIn,"
  "show me my post performance," "what topics get the most engagement," "review my posting data,"
  "what should I post about next," "pull up my tracker," "LinkedIn analytics," or asks any question
  about their post metrics, engagement patterns, content strategy, or audience growth. Also trigger
  when the user wants to compare posts, understand what formats perform best, or needs data-informed
  input before drafting new content.
---

# Post Performance Analyzer

Analyze LinkedIn post performance data from the user's tracker spreadsheet. Identify patterns in what works, surface insights, and feed findings back into content strategy.

## Step 1: Locate and Read the Tracker

The user maintains a LinkedIn Post Tracker spreadsheet (.xlsx). Ask the user to provide it if not already in the conversation. Read `references/tracker-schema.md` for the exact column structure and sheet layout.

Read the spreadsheet using openpyxl or pandas. Parse all sheets:

- **Post Tracker** — per-post metadata and metrics
- **Post Archive** — full post text paired with dates and topics
- **Discovery** — overall impressions and reach for a date range
- **Engagement** — daily impressions and engagement counts
- **Top Posts** — ranked by engagements and impressions
- **Followers** — daily new follower counts and total
- **Demographics** — audience breakdown by company, location, company size

## Step 2: Assess Data Completeness

Before running analysis, check:

- How many posts are in the tracker?
- How many have full text in the Post Archive?
- What date range does the data cover?
- Are there gaps in the Engagement or Followers daily data?

**If the dataset is small (under 15 posts):** Flag this to the user. Findings will be directional signals, not confident patterns. Frame all insights with appropriate confidence language — "early signal," "trending toward," "based on the data so far."

**If the Post Archive is incomplete:** Note which posts are missing full text. Pattern analysis on content (hook style, word count, vocabulary, closing type) is limited to posts with archived text. Encourage the user to fill in the gaps for stronger analysis.

## Step 3: Run Analysis

Analyze across these dimensions. Not all will be possible depending on data completeness — run what the data supports.

### 3a. Performance by Post Attributes

Cross-reference Post Tracker columns against metrics:

- **Topic/Theme vs. Impressions:** Which topics reach the broadest audience?
- **Hook Style vs. Engagement:** Which opening approaches drive reactions and comments?
- **Word Count vs. Impressions:** Is there a length sweet spot?
- **CTA Type vs. Comments:** Do certain closings drive more conversation?
- **Hashtag combinations vs. Reach:** Which tag combos correlate with higher impressions?
- **Time Posted vs. Performance:** Any day-of-week or time patterns? (only if Time Posted is populated)

### 3b. Content Analysis (Requires Post Archive Text)

For posts with full text available:

- **Opening style classification:** Narrative, observation, question, bold statement, casual share
- **Closing style classification:** Mirror question, audience question, CTA, challenge, open-ended, no formal close
- **Structural pattern:** How many sections/paragraphs? Use of transitions? Data woven in or bulleted?
- **Vocabulary density:** Presence of Aston's natural vocabulary from the voice banks
- **Specificity level:** Named people, specific numbers, concrete examples vs. abstract claims

### 3c. Audience Growth Correlation

- Map follower growth spikes to posting dates — which posts drove new followers?
- Calculate engagement rate per post (engagements / impressions)
- Identify posts with disproportionate reach vs. engagement (algorithmic push vs. audience resonance)

### 3d. Trend Analysis

- Is average impressions trending up, down, or flat across the date range?
- Is engagement rate improving over time?
- Are newer posts performing differently than earlier ones in any systematic way?

## Step 4: Generate Insights Report

Present findings as a conversational briefing, not a formal report. Structure:

**What's working:** The 2-3 clearest patterns from the data. Lead with the strongest signal. Include specific post references.

**What's worth watching:** Patterns that are emerging but need more data to confirm. Frame as directional.

**Gaps in the data:** What's missing that would make the analysis stronger (incomplete archive, small sample, missing columns).

**For your next post:** If the user is about to draft, translate the top findings into 1-2 actionable suggestions. Keep it brief — "Your narrative + personal story posts are averaging 3x the impressions of observation-only posts" is more useful than a paragraph of recommendations.

### Confidence Calibration

Be transparent about what the data can and cannot tell you:

- **Under 10 posts:** "Here's what I'm seeing so far, but this is a small sample."
- **10-25 posts:** "These patterns are starting to show consistency, but more data will sharpen them."
- **25+ posts with full archive:** "There's enough here to draw reliable patterns."

Never present a finding from a small dataset with the same confidence as one from a robust dataset. The user values honesty over impressive-sounding analysis.

## Step 5: Feed Back Into Content Strategy

When the user is using this analysis to inform their next post (often paired with the linkedin-post-drafter skill):

- Reference specific findings: "Your last three narrative posts averaged 560 impressions vs. 160 for the observational ones"
- Suggest topic or format directions grounded in what the data shows, not generic content strategy advice
- Flag if the user is about to try something the data hasn't validated yet — not to discourage it, but to frame it as an experiment: "This would be new territory based on your data — want to treat it as a test?"

## Reference Materials

- **`references/tracker-schema.md`** — Complete spreadsheet structure and column definitions for parsing
