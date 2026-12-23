---
name: weekly-update
description: Turn the latest Weekly Sync notes in the "Weekly updates" Google Doc into an upward-reporting weekly update of what the team did, and add it to the doc. Use when the user asks to write, draft or summarize the weekly update, or to turn the weekly sync into an update.
---

# Weekly update

The "Weekly updates" Google Doc (ID `12giUAwZY8U_-qj_5qWEeJHAJN1xWK5E7igg-ywx8A0Y`) has an "Updates" tab with one "Week of ..." entry per week, newest first, and a "Weekly Sync" tab with dated meeting notes.

1. Read the doc with the Google Docs connector (`read_doc`). The output is large, so parse the saved JSON with a script instead of reading it whole.
2. In the "Weekly Sync" tab, find the most recent dated section. In the "Updates" tab, read the latest "Week of ..." entry to match its style and the way names are written.
3. Draft the entry:
   - Title "Week of <date>". Ask the user which date to use if you're unsure. The week of the Dec 16 sync was titled "Week of Dec 14, 2026".
   - A summary paragraph straight under the title, with no "Summary" label, covering the week's main results.
   - One bold section name per area from the sync (for example Ask AMI, MCP, Data synthesis, Training, Evaluation Pipeline, AI Studio), each followed by bullets, with a blank line before each section.
4. The entry is for upward reporting, so describe what the team did:
   - Write in past tense ("Added", "Merged", "Found", "Decided") and put the owner in brackets, for example "(Zach)".
   - Drop plans, open questions and background. Keep an in-progress item only if it matters to leadership, and label it as in progress.
   - Don't claim more than the notes say.
   - Business news that isn't team work, such as a client decision, goes in its own line under the summary.
5. Save the draft to `~/notes/scratch-updates.md`. Show it to the user and list anything you had to interpret: unclear wording, missing units, deadlines that have passed, and names spelled differently from earlier entries.
6. Once the user approves, add the entry to the doc with the Google Docs connector's `update_doc`. The Drive connector reports the doc as read-only, but that only applies to Drive's own tools.
   - Insert it at the start of the newest "Week of" heading in the Updates tab, so it sits above last week's entry.
   - In the same batch, clear bullets and bold over the inserted range and set it to NORMAL_TEXT with zero indents. Then set the title to HEADING_1, bold the section names, and apply `BULLET_DISC_CIRCLE_SQUARE` to each group of bullets.
   - Compute indexes in UTF-16 code units and pass the revision ID from the read as `requiredRevisionId`.
   - The title date is plain text. The API can't insert the date chips used in older entries.
   - Read the doc again afterwards to check the headings, bold and bullets.
