# Candidate Landing Page — Team Guide

A simple guide to making a one-page website for any open role. You send a
candidate the link, and they see a clean page about the company, the role, why
they'd be a fit, the pay and perks, and a button to either **book an interview**
with you or **apply**.

You do not need to know any code. You just give Claude a few things and it
builds the page for you.

---

## What you need before you start

Gather these. Two are required, two are optional.

1. **The job description** (required). A Word doc, PDF, or pasted text. You can
   give more than one if you're hiring for several roles at the same company.
2. **A design reference** (required). This is how the page gets the company's
   look (colors, fonts, style). Either:
   - a **screenshot** of the company's website (their homepage or careers page), or
   - the company's **website address** (for example, `https://altumint.com`).
3. **Your booking or apply link** (recommended). Either:
   - your **Calendly link** (for example, `https://calendly.com/arankins/15min`) so
     candidates book a call with you, or
   - a **job posting / careers page link** so candidates apply there instead.
4. **Hiring manager or team notes** (optional). Anything that helps describe the
   role better, like who they'd report to or top selling points you use when
   reaching out to candidates.

---

## How to make the page (step by step)

1. **Open Claude Code** in the recruiting workspace, the same place you run the
   docket and other tools.

2. **Start the tool.** Type this and send it:

   ```
   /candidate-landing-page
   ```

   (You can also just say it in plain English: *"Build a candidate landing page
   for this role."*)

3. **Give it your materials in the same message.** Attach or paste the job
   description, and add the design reference and your link. A complete request
   looks like this:

   > Build a candidate landing page.
   > Job description: [attach the file or paste it]
   > Design reference: https://acmecorp.com
   > Booking link: my Calendly, https://calendly.com/yourname/15min

   If you'd rather candidates apply at a posting instead of booking with you, say:

   > Use an apply link instead: https://acmecorp.com/careers/the-job

4. **Answer any quick questions.** Claude may ask one or two things, like which
   role to feature or whether to use a booking link or an apply link. Just
   answer in plain English.

5. **Claude builds the page.** It creates one file named `index.html` inside a
   new folder named after the role.

6. **Open the page to check it.** Find the new folder, double-click `index.html`,
   and it opens in your web browser. Read it over. If anything's off, tell Claude
   what to change (see "Asking for changes" below).

7. **Send the link to candidates.** The page is a single file. You can open it
   on your computer, or have it hosted so candidates can visit it. Ask Claude or
   your admin if you want it put online.

---

## Choosing the button: book an interview vs. apply

The page ends with one button. You pick what it does:

- **Book your interview** — sends the candidate to your Calendly to schedule a
  call. Best when you screen people yourself before submitting them.
- **Apply** — sends the candidate to a job posting or careers page. Best when the
  client or agency wants applications to come in through a posting.

Just tell Claude which one you want and give it the matching link. If you're
hiring for several roles on one page, you can even use a different button for
each role.

---

## Asking for changes

You don't redo anything from scratch. Just tell Claude what you want, for example:

- "Make the headline punchier."
- "Add a perk: signing bonus."
- "Switch the button to an apply link: [paste link]."
- "The pay should say $30–$35/hr."
- "Use the booking link for the Field role and an apply link for the others."

Claude updates the existing page.

---

## A few things to know

- **No salary is ever made up.** A pay number only shows if it's in the job
  description or you tell Claude what it is.
- **If you don't have a link yet,** Claude still builds the page. The button
  hides itself and shows a short note telling the candidate to reply to you. Add
  the link whenever you have it.
- **If the page looks plain** (no colors, basic font) when you open it, you're
  probably offline or behind a firewall that blocks web fonts. The page still
  works and reads fine. It looks fully styled again once you're online.
- **The candidate can't break the page.** The only thing they click is the role
  picker. Switching roles always re-loads cleanly, and the button always opens
  in a new tab so they don't lose the page.

---

## Putting the page online so candidates can visit it

When you open the page on your own computer, the web address looks like
`file:///G:/My%20Drive/...`. That only works on your machine. Nobody else can
open it. To share it, the page needs a real web address on the internet.

The easiest free way takes about a minute and needs no setup:

1. Go to **https://app.netlify.com/drop** in your browser.
2. Open the folder that holds your page (the one named after the role, with
   `index.html` inside).
3. **Drag that whole folder** onto the Netlify page in your browser.
4. It uploads and gives you a real link, something like
   `https://altumint-careers.netlify.app`.
5. Copy that link. That is what you send to candidates.

Tips:
- The file must stay named **`index.html`** for this to work. It already is.
- Want a nicer name than the random one, or want to update the page later
  without the link changing? Make a free Netlify account and you can rename the
  site and re-upload to the same link any time.
- **Google Drive will not work** as the share link. It can hold the file as a
  backup, but it shows the raw file or a download, not the nice page. Use a
  hosted link like the one above instead.

**Privacy:** once the page is online, anyone with the link can see it. That is
fine for a job ad. Never put anything specific to a candidate on a page you put
online. Keep it about the company, the role, and how to book or apply.

If you'd like a branded address like `careers.yourcompany.com`, ask Aston and he
can set that up.

---

## Who to ask

If something doesn't work or you want help getting the page online, reach out to
Aston.
