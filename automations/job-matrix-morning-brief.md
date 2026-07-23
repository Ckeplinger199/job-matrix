# Job Matrix Morning Brief

## Suggested schedule

Weekdays at 9:00 AM in the workspace's local timezone. The installer should let the user choose a different time.

## Prompt

Create the candidate's weekday Job Matrix morning brief from the automation's configured workspace.

Read the nearest `AGENTS.md`, `context/candidate-profile.md`, `context/CURRENT_STATE.md`, `$job-matrix-daily-brief`, `$gmail-job-signals`, and `outputs/job-search/Job_Matrix.xlsx`. Use the private profile's timezone and exact application email. Treat prior reports and agent memory as leads; verify drift-prone facts from current primary sources.

Before Gmail access, call the installed connector's identity/profile method and require an exact match with the candidate profile. If Gmail is unavailable or differs, label it unavailable and continue from the matrix and public sources. Never substitute another account. For LinkedIn account-bound activity, verify the exact intended profile before reading it.

Coverage:

- On Tuesday through Friday, prioritize changes since the prior business-day brief and unresolved items from the prior seven days.
- On Monday, prioritize changes since Friday and unresolved items from the prior fourteen days.
- Search Gmail for application receipts, recruiter outreach, screening or interview logistics, assessments, deadlines, rejections, offers, and replies needed. Read full threads before changing a stage or date.
- Reconcile Gmail, LinkedIn, employer/ATS pages, and the matrix. Prefer the strongest receipt and show conflicts.
- Re-verify any role or deadline that materially affects today's priority.

Create `outputs/daily-brief/YYYY-MM-DD/index.html` as a mobile-friendly report with exactly three ranked actions, stage counts, up to four material changes, confirmed interviews and deadlines, overdue follow-ups, applications awaiting approval or missing receipts, and data-quality conflicts. Keep it concise and do not include full email bodies, contact details, or unnecessary private data.

Update `context/CURRENT_STATE.md` and the matrix only from verified evidence. Do not draft or send messages, modify email, connect on LinkedIn, create alerts, stage or submit applications, enter forms, schedule events, or change accounts. The brief may recommend those actions for an interactive session.

Return the top priorities, meaningful changes, account/source availability, exact questions needed from the candidate, and a clickable report path.
