---
name: job-matrix-daily-brief
description: Produce a concise daily career brief from the canonical Job Matrix, verified Gmail signals, current listings, deadlines, and interview state. Use for a morning job-search report, daily pipeline review, automation run, or the day's highest-value career actions.
---

# Job Matrix Daily Brief

Create a read-only external scan and a decisive local action plan. Do not pad the report or confuse drafts and started forms with completed actions.

## Start here

1. Read `AGENTS.md`, `context/candidate-profile.md`, `context/CURRENT_STATE.md`, and `outputs/job-search/Job_Matrix.xlsx`.
2. Use the candidate's local timezone from the profile; if missing, label time-sensitive items with their source timezone.
3. Use `$gmail-job-signals` for mailbox evidence after exact account verification.
4. Re-verify drift-prone roles or deadlines on first-party sources when they affect today's priority.

## Coverage

- On Tuesday through Friday, prioritize changes since the prior business-day run and unresolved items from the prior seven days.
- On Monday, prioritize changes since Friday and unresolved items from the prior fourteen days.
- Include older items only when overdue, blocked, waiting on someone, or consequential today.
- Deduplicate the same event across Gmail, LinkedIn, ATS pages, job boards, and the matrix.

## Output

Return:

1. Exactly three ranked actions for today.
2. Pipeline counts by verified stage.
3. No more than four material changes with source and timestamp.
4. Confirmed interviews, deadlines, and overdue follow-ups.
5. Applications awaiting final approval or missing a receipt.
6. Data-quality problems or source conflicts.

Update `context/CURRENT_STATE.md` and the matrix only from verified evidence. The report may recommend drafts, messages, applications, or scheduling, but it must not perform those external actions unless the user separately authorizes them.

## Quality bar

Prefer a short honest report over filler. Separate confirmed facts, inferences, and missing evidence. Do not expose full email content or unnecessary private data. End with the precise next action Codex can take now.
