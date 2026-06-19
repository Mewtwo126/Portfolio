---
name: screen-prep
description: "Prepare candidate screening questions by pulling from three sources: a Metaview conversation, the job description from Active Jobs, and the candidate's resume. Use this skill whenever the user says 'prep me to screen', 'I need to call a candidate', 'get me ready for a screen', 'screen prep for', 'help me vet', 'I'm about to call [name]', 'prep questions for [candidate]', or provides a candidate name and job title in the context of an upcoming phone screen or interview. Also trigger when the user says things like 'I have a call with [name]' or 'I'm screening [name] for [role]' — any situation where they need targeted questions before getting on the phone with a candidate. This skill requires the candidate's name and the active job name to proceed."
---

# Screen Prep Skill

## Purpose

This skill prepares you for a candidate phone screen by gathering three data sources — the hiring manager's intake conversation from Metaview, the job description from your Active Jobs folder, and the candidate's resume — then analyzing all three to build 5–7 targeted questions that uncover what's NOT already clear on the candidate's profile.

The goal is to make every screen count. Generic questions waste time. These questions should go straight at the gaps, risks, and assumptions that matter most to the hiring manager.

---

## Step 1: Confirm Required Inputs

Before doing anything else, confirm you have both of the following from the user:

- **Candidate name** (first and last)
- **Active job name** (as it appears in the Active Jobs folder)

If either is missing, ask for it before continuing.

---

## Step 2: Retrieve the Three Data Sources

Retrieve all three in parallel when possible to save time.

### 2A. Metaview — Candidate Conversation

Search Metaview for any recorded conversation involving the candidate by searching the calendar event title for the candidate's name:

- Use `default:calendar_event_title` with `like_one_of` and the candidate's full name and last name as values
- If that returns no results, try searching by content using `default:content` with scope `"anyone"` and the candidate's full name

**If no conversation is found:** Stop and inform the user clearly. Example: *"I searched Metaview but couldn't find a recorded conversation for [Name]. Would you like to provide the exact title of the conversation to search for, or should I continue with just the job description and resume?"*

**If the user mentioned intake notes:** If the user specifically asked you to pull intake notes (a hiring manager intake conversation), ask for the exact title of that conversation before searching. Don't guess — intake conversations have specific naming conventions and guessing leads to pulling the wrong one. Once the user provides the title, search using `default:calendar_event_title` with `is_one_of`.

**If multiple conversations are found:** Present the list of conversation titles and dates to the user and ask which one to use.

### 2B. Active Jobs — Job Description

Navigate the recruiter workspace to find the position folder for the active job.

- The workspace root is `recruiter/`. Position folders follow the pattern `recruiter/{Client}/{Position}/`.
- If the client is known, go directly to `recruiter/{Client}/{Position}/`. If not, search for the position folder by name under `recruiter/`.
- Once inside the position folder, read the job description document (typically a `.docx` file — use pandoc or python-docx to extract the text if needed).

### 2C. Candidate Resume

The resume is located inside the same position folder, either at the position root or under a `Candidates/` subdirectory.

- Path pattern: `recruiter/{Client}/{Position}/` or `recruiter/{Client}/{Position}/Candidates/`
- Look for any file that contains the candidate's name (PDF or DOCX)
- Read the full resume — do not skip pages

---

## Step 3: Analyze All Three Sources

Once you have all available data, analyze them together through this lens:

**From the job description, identify:**
- The non-negotiable requirements (what the hiring manager absolutely needs)
- The type of work environment, team structure, and culture signals
- Any technical tools, systems, or certifications called out

**From the Metaview intake (if available), focus on what the hiring manager said:**
- What candidate profile are they picturing?
- What past hiring mistakes or cultural misfits have they described?
- What specific experience, project type, or work style is most important to them?
- What gaps or flexibility did they mention?
- Any compensation, timeline, or location notes that affect fit

**From the candidate's resume, note:**
- What's clearly demonstrated vs. what's implied but unverified
- Title and responsibility gaps (e.g., listed as a contributor but applying for a leadership role)
- Tenure patterns, transitions, or unexplained jumps
- What's completely absent that the job requires
- Skills listed as tags vs. skills backed up by actual job descriptions

The questions you build should come from the tension between what the job needs, what the hiring manager wants, and what the resume doesn't clearly answer.

---

## Step 4: Build 5–7 Screening Questions

Write 5–7 questions designed to fill the most important gaps. Follow these principles:

**Each question should:**
- Target something NOT already clear or confirmed on the resume
- Connect directly to something the hiring manager said or the job requires
- Help you decide whether to move the candidate forward — not just learn about them

**Each question should include a brief "why this matters" note** (1–2 sentences) so you understand the intent before you ask it. This keeps the screen purposeful even if the conversation goes off track.

**Question types to consider (use as a framework, not a checklist):**
- *Scope clarifier* — Verifying whether their listed experience actually matches the scale or complexity needed
- *Leadership probe* — Understanding real decision-making authority vs. participation
- *Culture signal* — Surfacing how they describe and treat the people they work with
- *Technical depth* — Confirming whether a listed skill is hands-on or surface-level
- *Readiness/motivation check* — Understanding why they're making this move now and what they're really looking for
- *Documentation/admin* — For field or trades roles, confirming comfort with scheduling, reporting, and compliance tasks
- *Geography/logistics* — If location or travel is a known challenge for the role

**Format for each question:**

```
**[Question Number]. [The question]**
> *Why this matters: [1-2 sentence explanation tied directly to what the hiring manager said or the job requires]*
```

---

## Step 5: Deliver the Output

Present the questions directly in conversation — no file needed unless the user asks for one.

Close with a brief summary note (2–3 sentences max) flagging the single biggest risk or gap you see between the candidate's profile and what the hiring manager is looking for. Keep it direct and honest — this is the thing to watch most closely on the call.

---

## Important Reminders

- If a Metaview conversation is unavailable and the user chooses to continue without it, the questions should still be built — just note that they're based solely on the job description and resume, and the questions may be broader as a result.
- Do not invent information. If something isn't on the resume or in the Metaview transcript, note the absence as a gap rather than filling it in with assumptions.
- The questions are for a recruiter conducting a screen — they should sound like natural conversation starters, not a formal interview rubric.
