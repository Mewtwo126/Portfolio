# LinkedIn Post Tracker — Spreadsheet Schema

The user's tracker is an .xlsx file. This document defines the exact structure so the skill can parse it reliably.

## Sheet: Post Tracker

Per-post metadata and performance metrics. One row per post.

| Column | Header | Data Type | Notes |
|--------|--------|-----------|-------|
| A | Post Date | Date | May appear as datetime or string (e.g., "2/4/26") |
| B | Topic/Theme | String | Brief topic label |
| C | Hook Style | String | e.g., "Observation + Urgency," "Narrative Opening + Personal Story," "Question + Personal Story" |
| D | Word Count | String | Often prefixed with ~ (e.g., "~150"). Parse as approximate integer |
| E | Hashtags Used | String | Space-separated hashtags |
| F | CTA Type | String | e.g., "Question to audience," "Mirror question (self-reflection)," "DM invite + Question to audience" |
| G | Time Posted | String | Often empty |
| H | Impressions | Integer | |
| I | Members Reached | Integer | Sometimes empty for newer posts |
| J | Reactions | Integer | |
| K | Comments | Integer | Often empty (0 comments) |
| L | Reposts | Integer | Often empty |
| M | Engagement Quality | String | Qualitative notes, often empty |
| N | Notes | String | Detailed notes about the post — content summary, strategy context, performance observations |
| O | Link to Post | URL | LinkedIn post URL, sometimes empty for older posts |

## Sheet: Post Archive

Full text of posts paired with dates. Not all posts may have text — some rows have "Post text placeholder" in the Notes column of Post Tracker.

| Column | Header | Data Type |
|--------|--------|-----------|
| A | Post Date | Date/String |
| B | Topic/Theme | String |
| C | Full Post Content | String (multi-line) |

**Important:** The archive is often incomplete. Check how many rows have actual content in column C before running content analysis.

## Sheet: Discovery

Overall performance metrics for a date range. Small summary table.

| Column | Header | Data Type |
|--------|--------|-----------|
| A | Label | String ("Overall Performance", "Impressions", "Members reached") |
| B | Value | Mixed (date range string, integer) |

Row 1: "Overall Performance" | date range (e.g., "2/26/2026 - 3/25/2026")
Row 2: "Impressions" | total impressions count
Row 3: "Members reached" | total unique reach

## Sheet: Engagement

Daily impressions and engagement counts. One row per day.

| Column | Header | Data Type |
|--------|--------|-----------|
| A | Date | Date/String |
| B | Impressions | Integer |
| C | Engagements | Integer |

## Sheet: Top Posts

Two side-by-side rankings. Left side: top posts by engagements. Right side: top posts by impressions.

| Columns A-C | By Engagements | |
|-------------|----------------|--|
| A | Post URL | URL |
| B | Post Publish Date | Date |
| C | Engagements | Integer |

| Columns E-G | By Impressions | |
|-------------|----------------|--|
| E | Post URL | URL |
| F | Post Publish Date | Date |
| G | Impressions | Integer |

Note: Row 1 is a header note ("Maximum of 50 posts available..."). Row 2 is blank. Row 3 has column headers. Data starts at row 4.

## Sheet: Followers

Daily new follower tracking with a total count header.

| Column | Header | Data Type |
|--------|--------|-----------|
| A | Label/Date | Mixed — Row 1: "Total followers on [date]:" / Rows 3+: Date |
| B | Value/Count | Mixed — Row 1: total follower count / Rows 3+: new followers that day |

Row 1: total follower count and snapshot date
Row 2: blank
Row 3+: daily data (Date | New followers)

## Sheet: Demographics

Audience breakdown by three categories, stacked vertically.

| Column | Header | Data Type |
|--------|--------|-----------|
| A | Category | String — "Company", "Location", or "Company size" |
| B | Value | String — specific company name, city/region, or size range |
| C | Percentage | String — e.g., "33%", "< 1%" |

Categories appear in blocks:
1. Company (top companies in audience)
2. Location (geographic distribution)
3. Company size (audience by employer size)

## Parsing Notes

- Date formats are inconsistent across sheets — handle both datetime objects and strings like "2/4/26"
- Some numeric cells may be empty (None) — treat as 0 or skip in calculations
- The Post Archive may have fewer rows than Post Tracker — not every post has archived text
- Word Count in Post Tracker uses "~" prefix — strip and parse as integer
- Hashtags are space-separated within a single cell
