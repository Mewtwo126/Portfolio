---
name: candidate-writeups
description: "Generate professional candidate write-ups in either Standard or Complex format based on job complexity and requirements. Analyzes job descriptions to identify critical qualifications and strategically highlights how candidates demonstrate those qualifications through their experience."
---

# Candidate Write-Ups

Generates a Standard or Complex candidate write-up by pulling resume, job description, and MetaView conversation, then drafting against the format template with a pre-save gate that enforces Aston's standing format rules.

This is the local source of truth. The plugin skill at `anthropic-skills:candidate-writeups` is a reference template and is NOT invoked by this skill — everything runs inline here so the memory rules and search recipe are enforced at draft time.

---

## Step 1: Required Inputs

Confirm before doing anything else:

- **Candidate name** as Aston provided it (may be a nickname, partial name, or full name).
- **Active job name** (used to resolve the position folder).

Format choice is inferred from the role, not asked:

- **Standard format**: non-managerial, entry-to-mid-level, non-tech roles (Customer Service Representative, Field Technician, Assembly Technician, Data Processor).
- **Complex format**: managerial roles, technology/IT roles, or high-complexity positions requiring strategic expertise (Integration Project Manager, HR Generalist, Regional VP of Sales).

If the role is ambiguous, ask Aston to choose Standard or Complex.

---

## Step 2: Open the Resume First

Locate the candidate's resume inside the role folder. The resume's parent folder is the position folder, and its grandparent is the client folder. Capture both for later (output path resolution).

From the resume, capture:

- **Phone number** (primary anchor for MetaView — see Step 3). Capture as raw digits if possible (e.g., `2023299524`) so you can build E.164 (`+12023299524`) and dashed (`202-329-9524`) variants.
- **Legal full name**, plus any nickname or middle/maternal/paternal surnames. These feed the name-search fallback if phone fails.
- **Contact details**: email, location, LinkedIn.

---

## Step 3: MetaView Conversation Search

Aston's titling convention for client reports is `{Client}- {Position}` by design — the calendar event title does NOT carry the candidate's name. The candidate is captured on the conversation's `default:candidate` participant attribute (UUID-only, not directly searchable by name string). See `.claude/skills/new-client-report/SKILL.md:41-58` for the convention.

This means the reliable anchor is the candidate's **phone number from the resume**, not the title. Phone is exact-match, zero ambiguity. Name-search is a fallback when phone isn't on the resume.

### 3A. Resolve the client report

Call `search_reports` with `search_term="<ClientName>"`. Capture the matching report's `report_id`. Reports follow `{Client} - Pipeline & Meetings` naming. If no client report exists, run the conversation search without `report_id` (org-wide).

### 3B. Primary anchor — phone number

Call `search_conversations` scoped to that `report_id`, filter on `default:phone_number` with `includes_one_of` against the variants you built in Step 2:

```
+1<10-digits>   e.g., "+12023299524"
<10-digits>     e.g., "2023299524"
<3>-<3>-<4>     e.g., "202-329-9524"
```

If you get a hit, you're done — that's the candidate's conversation with zero ambiguity. Skip to 3D.

### 3C. Fallback — name search

Use this only when the resume has no phone, or when phone returned zero (rare, would mean the screen was booked under a different number).

Call `search_conversations` scoped to the `report_id`, filtering `default:calendar_event_title` with `like_one_of`. This works despite generic titles because Metaview's `like_one_of` on title does implicit candidate-name resolution against the `default:candidate` attribute. Try variants in order, stop at first hit:

1. Exact name as Aston typed it
2. Last name only (e.g., "the dispositioned candidate" or "the dispositioned candidate")
3. Legal first name only
4. Full legal name
5. Middle / maternal / paternal surname if present

If all variants miss, surface what was tried and continue without the conversation:

> Searched the {Client} report for phone +1XXXXXXXXXX and name variants {a, b, c}. No conversation matched. Drafting from resume and JD only — let me know if the screen is filed under a different report or number.

Do NOT give up silently. That's the failure mode that hit the dispositioned candidate and a CSR candidate on 2026-05-26.

### 3D. Pull conversation + enrich

Once the conversation is bound, fetch summary and phone:

```
fields = ["default:calendar_event_title", "default:start_time", "default:phone_number", "default:summary"]
```

Pull from the summary: salary expectations, notice period, availability, location confirmation, comp/shift/on-site confirmations, US-authorization, motivations, any context the candidate volunteered.

**Resume-omission backfill:** if the resume omitted phone or another contact detail and MetaView has it, use the MetaView value to populate the top field. Do NOT write `Not provided` for any field MetaView can fill.

---

## Step 4: Job Description Analysis

Read the job description in the position folder. Identify all required qualifications, then:

- Ask: "Which of these has the most business impact? What would this person fail at without it?"
- Prioritize required qualifications over preferred ones.
- Match the candidate's resume + MetaView notes to the critical qualifications.
- Select the bullets:
  - **Standard format**: 3–4 critical qualifications (split further if Step 6 requires it)
  - **Complex format**: 4–6 critical qualifications

---

## Step 5: Draft the Write-Up

### Standard Format Template

```
Hey Team,

I would like to present the following candidate to be considered for the [Position Title] opening:

**Name:** [Full Name]
**Email:** [Email]
**Phone:** [Phone]
**Location:** [City, State]
**Salary expectations:** [Rate or Pending screen]
**Notice period:** [Timeframe or Pending screen]

* [Current employment status and what seeking — ALWAYS the first bullet]
* [Technical skills / depth of experience matching critical qualifications]
* [Additional qualifications, one topic per bullet]
* [Location, availability, or other final-bullet items — one per bullet]
```

### Complex Format Template

```
Hey [Name or Team],

I would like to present the following candidate to be considered for the [Position Title] opening:

**Name:** [Full Name]
**Email:** [Email]
**Phone:** [Phone]
**Location:** [City, State]
**Salary expectations:** [Rate or Pending screen]
**Notice period:** [Timeframe or Pending screen]

[2–3 sentence overview of overall experience, background, expertise level]

**Key Qualifications & Experience:**

* **[Skill 1]:** [How they applied it, with specific examples]
* **[Skill 2]:** [How they applied it, with specific examples]
* **[Skill 3]:** [How they applied it, with specific examples]
* **[Skill 4]:** [How they applied it, with specific examples]

I look forward to hearing your thoughts.

Best,

Aston Rankins
```

Closing format is locked: `Best,` then a blank line, then the full name `Aston Rankins`. Not `Best, Aston` on one line. Not first-name-only.

### Tone

- Straightforward and informative. Factual presentation. Let the evidence speak.
- No overselling, no promotional language, no "because of X, they demonstrate ability to Y."
- No conclusion paragraphs that oversell.
- No em-dashes (root voice rule).

---

## Step 6: Pre-Save Format Gate

Run this checklist against the draft. If any item fails, revise silently and re-check. Do not save or display until all items pass.

### Top fields (locked 2026-05-26 — `Memory.md` "Candidate Write-Up Format and Spacing" is the canonical source)

- [ ] **Labels are bolded** on all six candidate detail fields (Name, Email, Phone, Location, Salary expectations, Notice period). Values are not bolded.
- [ ] **Six fields run consecutively, no blank lines between them.** One blank line before the block, one blank line after, but the six fields are packed tight.
- [ ] **Salary expectations** includes the `$` sign and any unit (e.g., `$18.50/hr`, `$75,000 to $78,000`, `$110,000 base`). No parenthetical commentary attached. If genuinely unknown, write `Pending screen`.
- [ ] **Notice period** is hyphenated when in weeks (e.g., `2-weeks`). For currently-employed candidates whose period wasn't captured on the screen, `Standard 2-weeks (to confirm)` is the one allowed parenthetical hedge. For specific availability, write the actual date (e.g., `Available June 8, 2026`). For genuinely unknown, `Pending screen`.
- [ ] **Location** is `City, State` only. No parenthetical commute notes, no on-site willingness, no relocation context inside the field. Surface that context in the overview paragraph or its own bullet, never stapled to Location.
- [ ] **Name / Email / Phone / LinkedIn** contain only the data itself. If unknown, write `Pending screen`. No commentary. If MetaView holds a value the resume omitted, use the MetaView value (Step 3D backfill rule).

### Qualification bullets (Complex format)

- [ ] **Qualification titles are bolded** (`* **Title:** description`). No blank lines between bullets.
- [ ] No bullet bundles two topics. Bilingual, location, shift preference, availability, prior employment, recent work, salary — each gets its own bullet. The 3–4 target for Standard format yields to splitting.
- [ ] No bullet leads with tenure framing ("Brings 19 months..." or "Prior 2.5 years at X..."). Lead with the work and the depth/type ("Brings high-volume contact center experience handling 60 to 100+ calls per day...").
- [ ] No meta-commentary. Cut any "to be assessed on the phone screen," "pending confirmation," "screen-level note for context," etc. Unknown info belongs in the top fields, not the bullets.
- [ ] No conclusion paragraph after the bullets. The closing is the Standard format's final logistic bullet OR the Complex format's "I look forward to hearing your thoughts."

### Voice

- [ ] No em-dashes anywhere.
- [ ] No promotional or persuasive language.

Sources for these rules: `Memory.md` "Candidate Write-Up Format and Spacing" section, root voice rules in `CLAUDE.md`.

---

## Step 7: Save and Display

### Save location

Resolve `{Client}` and `{Position}` from the working-directory layout (the resume's grandparent is the client folder, parent is the position folder). Save to:

```
{Client}/{Position}/write up output/candidate-writeup-{LastName}.md
```

Create the `write up output` subfolder if it doesn't exist. Use the candidate's last name (legal surname) for the file. Do NOT use the plugin's default Cowork outputs path.

Examples already on disk:

- `AllianceHCM/Integration Project Manager/write up output/candidate-writeup-Moreno.md`
- `Altumint/Customer Service Representative/write up output/candidate-writeup-[redacted].md`
- `Brubacher/Hr Administrator/write up output/candidate-writeup-Jones.md`

### Display

Render the full write-up in the chat reply as rendered markdown (not a fenced code block), then note the saved file path below it. Both, not one or the other.

Source: `Memory.md` "Candidate Write-Up Output Paths" section.

---

## Step 8: Handle Special Instructions

If Aston's prompt includes special instructions ("add a red flag at the bottom saying X," "include a considerations note about Y"), honor them — but place them AFTER the qualification bullets and BEFORE the closing line, as a separate paragraph or short section. Do not blend them into a qualification bullet, and do not let them invalidate the format-gate checks above.

---

## Quality Checklist (final pre-output sweep)

Before displaying and saving:

- [ ] All candidate details accurate, nothing invented.
- [ ] Skills supported by the resume and MetaView notes, not assumed.
- [ ] Each bolded qualification (Complex) directly connects to a job-description must-have.
- [ ] Tone is informative and factual — no overselling.
- [ ] Each top-field is on its own line with a bolded label.
- [ ] Format gate (Step 6) passed.
- [ ] Saved to the role's `write up output` folder.
- [ ] Full write-up rendered in chat.
