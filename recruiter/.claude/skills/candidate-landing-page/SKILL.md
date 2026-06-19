---
name: candidate-landing-page
description: "Generate a single-page, candidate-facing landing page for an open role from a job description plus a design reference (a company website screenshot or URL). Use when Aston says 'build a candidate landing page', 'make a landing page for this role', 'candidate-facing page for [role]', 'turn this JD into a landing page', 'recruiting landing page', or drops a JD and a company screenshot/URL and wants a page candidates can open. Lifts the company's visual design system from the reference (colors, type, spacing, vibe), writes the copy in Aston's voice, and outputs one self-contained index.html in a new folder named after the role. Supports multiple roles for one company via a role dropdown. Optionally takes hiring-manager / team info and outreach perks to sharpen the hooks."
---

# Candidate Landing Page Skill

## Purpose

Turn a job description plus a design reference into a clean, single-page,
candidate-facing landing page that a recruiter can send to a prospect. The page
opens with a role hook, walks the candidate through the company, the role, who's
a fit, and comp/benefits, and closes with a clear Apply CTA. The visual design
system is **lifted from the company's own brand**, not invented, so the page
feels like it came from the client.

Output is one self-contained `index.html` (inline CSS, vanilla JS, no build
step) the recruiter can open locally or host anywhere.

## Inputs

1. **Job description (required).** One or more JDs. If `.docx`, extract the text
   first (see Step 1). Multiple JDs for the same company become a multi-role page
   with a dropdown selector. One JD is a single-role page (still uses the
   selector shell with one option, so the page is consistent and extendable).
2. **Design reference (required).** Either a screenshot of the company's site or
   a company URL. This is the source of the visual design system. Do not invent a
   design when a reference is given.
3. **Hiring manager + team info (optional).** Names, team, reporting line, or
   intake notes. Use to sharpen the role hook and the "About the role" framing.
   Never put a candidate's PII or internal-only notes on the page.
4. **Outreach perks / highlights (optional).** If Aston provides the lead selling
   points he uses in outreach (e.g. "company vehicle, no weekend work, $25-30/hr"),
   surface them as the highlight pills under the hook and lead the benefits with
   them.
5. **CTA destination (optional, pick one per role or per page).** Two modes:
   - `book` — a scheduling link (e.g. Aston's Calendly
     `https://calendly.com/arankins/15min`). Button reads **"Book your interview."**
     Default for Aston's own searches, where he screens before submittal.
     A teammate supplies their own scheduling link.
   - `apply` — a career-page or Indeed/ATS URL. Button reads **"Apply for {role}."**
     Use when the client or agency wants candidates routed to a posting.
   Ask which mode and for the link. If unknown, build anyway with `url: ""` (the
   button hides itself and a graceful fallback note shows).

If the design reference or the JD is missing, ask for it before building.

## Workflow

### Step 1 — Read the inputs
- For each JD: if it's a `.docx`, extract text with python-docx
  (`from docx import Document`). Read `.md`/`.txt`/`.pdf` directly. Pull: role
  title, summary/"about the role", responsibilities, requirements, any
  comp/benefits, schedule, location.
- If a client context file exists for this company (e.g.
  `{Client}/CLAUDE.md`), read it. It often holds the truer schedule, comp band,
  geography, and "what good looks like" than the raw JD. When the JD and the
  client file disagree on a candidate-facing fact (remote vs hybrid, comp),
  **flag the conflict to Aston and lead the page with the candidate-facing
  framing he uses in outreach.**

### Step 2 — Extract the design system from the reference
Lift, do not invent. Produce a token set that maps onto the template's `:root`:
- **Primary/accent color** (`--brand`): the dominant brand color used on
  buttons, links, accents. Sample it from the screenshot or the site's CSS.
- **Dark base** (`--dark`, `--dark-2`): header / footer / CTA band.
- **Ink + soft ink** (`--ink`, `--ink-soft`): heading and body text colors.
- **Background** (`--bg`, `--bg-2`): page background (often near-white).
- **Typography** (`--font`): match the family vibe (geometric sans, serif,
  etc.) and swap the Google Fonts `<link>` to the closest free match. Keep a
  system fallback stack.
- **Button + logo character:** match the button shape (radius, corner quirks)
  and recreate a simple SVG version of the logo mark themed to `--brand`. Pull
  the tagline if there is one.
- If given a **URL** instead of a screenshot, fetch it (WebFetch or the browser
  tools) and read the rendered colors/typography. If a screenshot, read the
  image directly.

### Step 3 — Write the copy (Aston's voice)
Draft every section, then **load `anti_word_guide.md` and run the four checks
before anything lands in the file** (no em-dashes, no negative parallelisms, no
semicolons, no formal transition words, open-door close). Per section:
- **Hero hook (company-level):** a strong line drawn from the role's value prop /
  the company's careers tone. This is the H1. It stays company-level because the
  role isn't known until the dropdown fires (offer to make it role-swapping if
  Aston wants).
- **About the company:** tight paragraph from the JD's company overview (or the
  site's about copy). Mission and what they do.
- **Per role:** `tag` (one-line context: function · location · schedule),
  `hook` (one line, punchy phrase wrapped in `<span class='accent'>`),
  `highlights` (2-3 lead perks), `about` (what the role is), `fit` (the "you're
  a fit if you…" checklist, rewritten from requirements as candidate-facing
  second person), `benefits` (comp/benefits, perks first), `ctaSub` (one warm
  line above the Apply button).
- **Never invent salary.** Only show a comp number if the JD, the client file,
  or Aston gave one.

### Step 4 — Fill the template
- Copy `template.html` (in this skill folder) to the output path as `index.html`.
- Fill the four EDIT ZONES: design tokens, brand chrome (logo/name/tagline),
  company copy (hero + about), and the `ROLES` data object (one entry per role).
- For multiple roles: add one `<option>` per role to the selector and one object
  to `ROLES`, keys matching. The company section stays static; only the
  role-specific sections swap.
- **CTA routing:** set `cta: { mode, url }` per role. `book` for a Calendly /
  scheduling link (Aston's default, button reads "Book your interview"), `apply`
  for a career/Indeed/ATS URL (button reads "Apply for {role}"). One per role.
  If unknown, leave `url: ""` and the button hides behind a fallback note.

### Step 5 — Output
- Create a **new folder named after the role** and write `index.html` there.
  - Single role, client known: `{Client}/{Role}/Candidate Landing Page/index.html`
    (or `{Client}/Candidate Landing Page/index.html` for a multi-role client page).
  - No client context: a folder named after the role in the working directory,
    e.g. `./{Role}/index.html`.
- Confirm the path, summarize the design tokens used and any JD-vs-client
  conflicts flagged, and tell Aston how to open it (double-click, or
  `start index.html`).
- Note any `apply: ""` placeholders he still needs to fill.

## Conventions
- One file, inline CSS + vanilla JS, no external build. Google Fonts via CDN with
  a system fallback so it still renders offline.
- The page degrades gracefully: empty-state prompt until a role is picked, the
  Apply button hides itself when no URL is set, and `?role=key` deep-links a role.
- This skill lives at the single committed location `.claude/skills/candidate-landing-page/`.

## Future hooks (not built yet)
Likely extensions: per-role hero headline, an apply-form embed, hosting/deploy
step, A/B hook variants, an analytics snippet, and pulling perks straight from
the `/competitor-pitch-strategist` hook library.
