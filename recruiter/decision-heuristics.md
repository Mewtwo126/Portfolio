# Decision Heuristics

Reference for Claude to consult when making judgment calls on priority allocation, candidate borderline calls, sourcing pivots, and the data-vs-gut question. Owned by Aston, drafted with Claude during M1 intake (2026-05-27). Edit freely.

Cross-referenced by `recruiting-playbook.md` (full process detail) and consulted by `/candidate-writeups`, `/screen-prep`, `/docket`, and `/strategic-advisor` (the pre-decision ritual pulls these rules for recruiting calls, see `advisor-profile.md`).

## How to read this file

Examples and numeric rules below are illustrative, not hard rules. Aston frequently uses a specific case (a yield ratio, a flagged concern on one role, a time block) to convey a pattern. Extract the pattern, do not hard-code the example. Role-specific flags, yield ratios, and time blocks should be re-verified per situation rather than auto-applied. When in doubt, ask Aston instead of assuming the prior example still holds.

---

## 1. Priority allocation (which role earns the hour)

Inputs Claude considers:
- Pipeline state per role (in-process count, scheduled screens, sourced prospects)
- HM occupation (is the HM busy with candidates right now)
- Yield math from historical conversion
- Tier ranking from the docket framework

Rules:
- A role with zero in pipeline earns sourcing volume, regardless of tier.
- A role with HM occupied by candidates earns less of the hour. The HM has work, Aston has flexibility to reallocate.
- Yield math depends on role complexity and we do not yet have enough data to know what "good" looks like across role types. The funnel Aston tracks: sourced → contacted → submitted → interviewed → offered → started. Once data accumulates across several roles, yield ratios become meaningful enough to plan against. Right now they are directional.
- Complexity expectations:
  - High-volume entry-to-mid IC roles (CSR, Field Tech): flake rate is higher, volume requirement is higher. Many calls to net a few quality candidates.
  - Complex or niche roles (Integration, managerial, technical): fewer candidates exist in the market, sourcing produces a shorter list, yield is more selective and less volume-driven.
- The "4 prospects → 1 quality, so need 8 screens for 2 quality" math was specific to one Field Tech moment, not a universal rule.
- Tier ranking comes from the docket. Heuristics break ties or reallocate within the same tier.

Worked example (2026-05-27):
- CSR (Tier I, Altumint): 3 in process with HM, 2 interviews completed, 1 no-show. HM occupied. Wait for feedback before driving more volume.
- Field Tech (Tier I, AllianceHCM): 3-4 prospects, zero candidates submitted. Needs yield. Reallocation goes here.
- Integration (manager priority, AllianceHCM): 1 submitted (the dispositioned candidate), 1 newly re-eligible (the re-eligible candidate, comp range update). Pipeline thin but moving.

## 2. Data vs gut

Rule: data wins. Sentiment is labeled context, never reorders priority.

This matches the docket objectivity guardrail in `CLAUDE.md`. The voice-dump-context mechanic (Aston periodically supplies updates that shift priority interpretation) is not a gut-override channel. Context becomes a labeled input Claude weighs. Data still holds.

Override triggers (events that legitimately change the data, not gut):
- Intake-changing email from HM or client (e.g., role spec change, comp range elevation)
- Candidate falloff (in-process candidate drops out, pipeline state changes)
- Stated HM capacity shift (HM tells Aston they're slammed and feedback is slow)

If the override comes from feeling alone, hold the framework call and surface the feeling as context for the next docket.

## 3. Candidate borderline calls (submit / hold / kill)

Framework: per role, identify the top 3 must-haves. Then:
- Top 3 met, no outlying red flag → open to submitting.
- Top 3 met, outlying red flag → hold. Address the flag in the write-up or wait for more data.
- Top 3 not met → kill out of process. Protects both candidate time and client time.

"5 criteria" is shorthand for "most of what matters." Operationally it's 3 must-haves plus a red flag scan.

### Role-specific must-haves

(Drafted 2026-05-27. This file consolidates the implicit screening filter material rather than maintaining a separate file. The 15-second resume read maps to "resume read" must-haves below. The screen filter maps to "screen read.")

**Integration Project Manager (AllianceHCM):**
1. Commute commitment (in-office)
2. Comp alignment (range elevated to $120K as of 2026-05-27)
3. Technical aptitude

Flagged separately for Integration as of 2026-05-27: client communication ability. The pattern matters more than the specific flag. When Aston identifies a concern on a candidate who meets the top 3, he calls it out in the write-up rather than auto-killing. Specific concerns vary by role and by Aston's read at the time. Re-verify with Aston rather than carrying any one flag forward as a constant.

**Customer Service Representative (Altumint):**

Resume read (3):
1. Work tenure of up to 2 years at the same company
2. Operated as customer service personnel
3. Inbound calling experience (preferred, not required)

Screen read (3):
1. Positive energy on the call
2. Reflection test: if this person were the rep Aston was speaking to as a customer, how comfortable would they make him feel?
3. Can explain things clearly

CSR has a split must-have set. Resume earns the screen. Screen earns the submit.

**Field Technician (AllianceHCM):**
1. Work tenure of up to 2 years in low-voltage work (solar panels, commercial electrical, CCTV-adjacent)
2. Experience working at heights, ideally driving bucket trucks (role requires 25 ft work on traffic cameras)
3. Profile match: commercial or industrial, NOT residential-only

Auto-kill: residential-only electrical (outlets, basic wiring). Doesn't translate to the work.

### Red flag signals (across roles, from screen)

- Vague about expectations or motivations
- Opportunistic framing (job-hopping pattern without explanation)
- Motivations don't align with the client's culture
- Comp expectation structurally above the role band

## 4. Sourcing pivot trigger

Diagnostic question when conversion is weak: is the comp gap (or other mismatch) structural to the profile being targeted, or one-off across candidates?

- One-off → keep sourcing, current profile holds.
- Structural (multiple candidates from same profile all overshoot or all mismatch in the same way) → pivot the profile.

Worked example (Field Tech, prior weeks):
Profile = Navy Yard mechanics. Real-time signal:
- Actively employed at a premium employer (lower switch motivation)
- Mechanically inclined (premium skill set carries premium comp ceiling)
- Targeting $33+ vs role band $27-30
- Math: $3/hr drop ≈ $6K/yr loss, temp-to-perm vs current permanent. No rational reason to switch.

Pivot landed on commercial low-voltage profiles (CCTV, ADT-adjacent, commercial electrical) where comp band aligns with the role.

## 5. Client posture (push back / absorb / reset)

Parked. Aston manages client side personally for now. Quick capture from 2026-05-27:
- Market data + real-time candidate validation + client pushing back → push back.
- Market data only, no real candidate validation yet → hold expectation, don't push back.
- Both align + client stands firm + pain accumulates → reset expectation.

Full intake when this becomes worth Claude's involvement.

---

## Open items (to close in future sessions)

- **Sourcing playbook (M1 gap #3):** where Aston actually sources (Indeed, LinkedIn Recruiter, referrals, aged passive), per-role priority order, time investment per channel. Scheduled for a fresh session.
- **Client posture:** full intake when Aston wants Claude more involved on the client side.
- **Voice-dump-context mechanic:** folded into M3 as a dual-consumer extension. One voice dump feeds (a) Mastersheet diff parse, (b) docket priority context for next morning. Not a separate milestone.
