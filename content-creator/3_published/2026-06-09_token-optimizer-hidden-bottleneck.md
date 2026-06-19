---
date: 2026-06-09
status: published 2026-06-09
type: walkthrough / build-in-public — follow-up to 2026-06-07 token-cost post (IP-003)
topic: token-optimizer caught a hidden research-engine bottleneck; file-backed fix cut that engine ~66%
audience: senior TA/HR + founders, plus peers building their own AI/research setups
image: revised "Original vs Revised" differential table (screenshot)
hashtags: "#AIinRecruiting #TalentAcquisition #RecruiterOps #FutureOfWork #Recruiting"
voice-note: Aston's final, posted verbatim (two mechanical typos corrected pre-post). Reflects CLAUDE.md "Drafting discipline" (2026-06-09). Hashtag set #RecruiterOps in / #GenerativeAI out.
---

In my last post, I shared a weekend experiment with adding two additional skills and plugins to help monitor token spend, and one for de-bloating my context window. The one I want to highlight here is the token-optimizer because, man, I wish I knew about this sooner (Power of community sharing and Github!)

See, when you start wiring up your own custom MCP connections, things can go wrong behind the scenes if you are not watching the fine details. This was one of those cases. Thank goodness I had added the token-optimizer, because it identified something I had no idea was going on.

When I launch my research engine (using Gemini, Perplexity, and Grok), each goes off to do its own deep research on that role at the same time. Claude then pulls all of it together, audits it, and writes the final report. I always knew this was my most expensive task, so I figured this would be the best one to experiment with.

What I did not know was that one of those three engines was choking. Its output was so large that it was eating up the rate limit and getting cut off before it ever finished, so I was paying for it and getting almost nothing back. I thought I had three engines running in parallel. I was really only getting the work of about one and a half. On one run, that does not look like much. But picture this living inside a system you have deployed, with volume moving through it every day, and nobody checking. Those small per-run costs climb out of the bracket fast.

So why am I praising this plugin? This plugin comes with a recipe of already prepared skills for you to deploy in your sessions. One of them is a coaching skill that can offer recommendations, based on the identified bottlenecks, on how to reduce wasted token spend. The fix was simpler than I expected. With the bottleneck identified, instead of letting each engine pour its full output into the live Claude conversation, I had each one write its results to a designated market research folder. Claude reads from those files to do the aggregation and the audit. That one change cut the cost on that engine by roughly 66%, from about $3.55 a run down to $1.21, and it put all three engines back to full strength.

My takeaway from this is that it's better to experiment with half-baked ideas to further your understanding of what works, what needs to be reworked, or don't ever try, versus speedily shipping what looks like a fully deployable workflow only to have hidden bottlenecks living in it.

#AIinRecruiting #TalentAcquisition #RecruiterOps #FutureOfWork #Recruiting
