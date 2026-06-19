---
name: new-client-report
description: "Create a standardized full-funnel MetaView report for a client, scoped to Aston's own conversations. Use when Aston says 'new client report', 'create a MetaView report for [client]', 'set up the report for [client]', 'build the [client] database', 'standardize a client report', or onboards a new client and wants a MetaView database for it."
---

# /new-client-report — Standard Client MetaView Report

Purpose: create one consistent MetaView report per client so every client "database" has the same shape and a downstream skill can trust it. The report is full-funnel by design (intake, client calls, screens, interviews, debriefs) and scoped to conversations Aston ran himself.

This skill only creates or updates a MetaView report. It does not read transcripts or analyze conversations. Consulting analysis is a separate skill, deferred until MetaView capture is consistent.

Scope: this skill is workspace-specific to ORS Partners and limited to Aston's own book. It does not create reports for other recruiters.

## Standard template

Every report this skill creates uses the same shape.

**Name:** `{Client} - Pipeline & Meetings`

**Filters (both always applied):**
1. Client scope — field `default:calendar_event_title`, operation `like_one_of`, value = the client's calendar-title pattern(s). For a client following the naming convention this is a single anchor, `"{Client}-"`.
2. Owner scope — field `default:contact`, operation `includes_one_of`, value `["897eb2d0-94b6-11f0-840a-d70c79a7fc35"]` (Aston's participant ID). This scopes the report to conversations Aston took part in. The Interviewer field is not filterable in this workspace, so Participants set to Aston is the reliable equivalent, and for his screens and intakes it equals "as interviewer." Re-resolve the ID via `get_user_context` if it is ever rejected.

**Columns (`field_ids`), in order:**
- `default:start_time` — Date
- `OSPT:044acf8a-a836-11ef-ae61-dfe86fd2eddf` — Job Title
- `default:candidate` — Candidate
- `default:call_duration` — Duration (Actual)
- `AI:ae6a2b14-0eed-11f0-8f5a-d3c7fd51bce2` — Compensation Expectations
- `AI:a7bdb47e-1493-11f0-8759-d3c6615cb79a` — Skills Assessed

When reporting the column set back to Aston, always resolve `AI:<uuid>` and `OSPT:<uuid>` IDs to their human names via `list_fields` first. Never show raw IDs in the build summary, he should not have to ask what a column is.

**Grouping:** `group` = `default:calendar_event_title` (Event Name). This is the safest default because the field is always populated (it drives the client filter) and it differentiates by role and location naturally under the convention. Two alternatives that have failed in practice and are not the default:
- Grouping by `default:conversation_type` collapses to a single bucket when a client is interview-only (validated on Altumint, 2026-05-26: 80 of 80 = Job Interview).
- Grouping by `OSPT:044acf8a-...` (Job Title) collapses when ATS data is sparse (validated on Altumint, 2026-05-26: 69 of 80 untitled in the OSPT field, so most conversations would fall outside any group).

If the client has rich Conversation Type or Job Title data, Aston can switch the grouping in MetaView post-create. The default just has to work on day one without manual intervention.

**Sort:** `sort_field` = `default:start_time`, `sort_ascending` = false (newest first).

**Other:** `only_show_recorded_conversations` = true. On a fresh create, omit `metrics`. On an update of an existing report, pass `metrics=[]` explicitly so any carry-over aggregations from the prior config are cleared. Verified 2026-05-22: an empty array overwrites the saved metrics list, while omitting the parameter leaves it untouched. If Aston wants a per-group conversation count, he adds it in the MetaView UI.

The field and AI-field IDs above were valid in the ORS Partners workspace as of 2026-05-22. If `create_report` rejects an ID, re-resolve it with `list_fields` and use the current one.

## The calendar-title convention

The client scope filter is only as reliable as calendar hygiene. The convention every event should follow, set in MetaView's title property at conversation-time:

`{Client}- {Position}`. When one position runs in more than one place, append the city: `{Client}- {Position}- {Location}`.

Spacing is pinned: no space before any dash, exactly one space after, and a space after the comma in the location. Examples:
- `Brubacher- HR Administrator`
- `Altumint- Customer Service Representative`
- `Altumint- Field Technician- Suffolk, VA`

Stage (Screen, Intake, Debrief) is intentionally not in the title. MetaView's `default:conversation_type` auto-classifies it, and every report this skill creates groups on that field, so a stage token in the title would be dead weight.

Location only goes in when the same position runs across multiple cities. For a position that only ever runs in one place, omit the location segment. If the client already levels their requisitions (e.g. "Field Technician II"), use the client's real req title as `{Position}` and the level rides along.

With the convention in place, the client filter is one anchor, `"{Client}-"`, and it catches every conversation for that client with no cross-client leakage. Generic bare position titles ("Customer Service Representative", "Field Technician", "Trainer") leak between clients. The client prefix is what prevents that.

The convention only governs future events. Historical conversations stay as they were recorded, and the recovery in Step 2 handles the historical pattern list so the report still captures them.

## Run these steps in order

### 1. Get the client name

If Aston did not name the client, ask. Establish whether this is a brand-new client or a rebuild of an existing report.

### 2. Resolve the calendar-title pattern(s)

The goal is the list of substrings for the client-scope filter so it catches every conversation that belongs to this client, with no leakage.

- **Brand-new client:** the pattern is the single anchor `"{Client}-"`. Remind Aston to set every event's title property to the convention from day one. That one anchor then catches everything.
- **Existing client:** historical events almost never follow the convention. Run this recovery in order:
  1. **Check for an existing report.** Call `search_reports` with the client name and `include_detail=true`. If one or more reports already exist, read the saved `default:calendar_event_title` `like_one_of` values. Those are the historical patterns someone (often Aston) has already curated, and they are the highest-trust starting point.
  2. **Enumerate distinct titles under the recovered patterns.** Call `group_conversations` grouped by `default:calendar_event_title`, scoped by the owner filter and the recovered patterns. Read off the distinct titles and counts. Surface any near-duplicates (separator inconsistencies, location-spelling variants) when you show Aston the list, since the substring filter is forgiving but his own reading of the report is not.
  3. **Ask Aston about generic-titled gaps.** Some events for this client may have been booked under bare position titles ("Customer Service Representative", "Field Technician") with no client identifier. A name-search of `calendar_event_title` will not surface those. Ask Aston directly which positions for this client may have been booked under bare titles, and add those role names to the pattern list.

  The final pattern list is the union of: the going-forward anchor `"{Client}-"`, plus any historical title prefixes and bare position names confirmed for this client.

  **Trim redundancy.** Drop any saved prefixed entry that the going-forward `"{Client}-"` anchor already catches as a substring. For example, if the saved list includes `"{Client}- Recruitment Updates"`, the anchor `"{Client}-"` covers it and the longer entry is dead weight. Keep prefixed entries only when they survive the anchor (e.g. `"{Client} Intake"` with no dash after `{Client}` is not caught by `"{Client}-"` and stays in the list).

### 3. Preview the scope before saving

Call `search_conversations` with the two standard filters, `fields` = `["default:start_time", "default:calendar_event_title", "default:conversation_type"]`, and `limit` 20. Report back to Aston the `total_count`, the distinct event titles that matched, and the conversation-type breakdown.

This is the leakage check. Two cases:

- **Pattern list is all client-prefixed anchors** (e.g. `"Altumint-"`). A visual scan of the distinct titles is enough. If a title from a different client appears, the pattern list is too loose. Fix it with Aston before saving.
- **Pattern list includes generic bare position names** (common for an existing client mid-migration). A visual title scan cannot tell you whether a bare-title hit belongs to the right client. Ask Aston directly: "Here are the N conversations the bare-title entries pulled in. Any of these not [Client]?" Trust his answer over what the titles look like.

### 4. Confirm, then create

Show Aston the final config in plain language (name, what it captures, columns, grouping) and get explicit approval. Then call `create_report` with the standard template values from above.

If a report for this client already exists and Aston wants it standardized, call `search_reports` with the client name first, then pass the existing `report_id` to `create_report` to update it in place instead of creating a duplicate.

### 5. Share the result

Give Aston the report `url` from the response. State in one line what it captures and the limitation that applies today: client calls and debriefs only populate once those conversation types are being recorded, the report container holds the slots either way.
