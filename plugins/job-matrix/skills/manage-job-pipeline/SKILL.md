---
name: manage-job-pipeline
description: Maintain a job-search CRM with verified leads, applications, recruiter contacts, follow-ups, interviews, outcomes, receipts, and next actions. Use when updating the tracker, reviewing campaign health, finding overdue follow-ups, recording an application or message, or deciding the highest-value next action.
---

# Manage Job Pipeline

Keep one auditable state for every opportunity. Browser tabs and inboxes are action surfaces, not the only record.

## Workflow

1. Locate the workspace's existing tracker. Extend it rather than creating a duplicate when practical.
2. Normalize each opportunity by canonical employer, title, location, and employer job URL.
3. Record source, date found, last verified, fit, priority, stage, next action, due date, recruiter, materials, submission receipt, and notes.
4. Update the row immediately after a submission, message, response, interview, rejection, withdrawal, or offer.
5. Preserve a timeline rather than overwriting the only evidence of prior state.
6. Flag stale leads, overdue follow-ups, missing receipts, duplicate postings, and applications with no confirmed submission.
7. Rank next actions by expected value and urgency, not simply oldest date.

Read `references/pipeline-schema.md` when creating or restructuring the tracker.

## External actions

Draft follow-ups by default. Sending email or LinkedIn messages, scheduling interviews, creating alerts, or adding calendar events requires explicit authorization and account verification.

## Completion

Verify the tracker opens and renders cleanly with no formula errors. Report stage totals, top next actions, overdue items, data-quality issues, and the updated artifact path.
