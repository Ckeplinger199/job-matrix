# Job Matrix Operator Guide

## Purpose

This workspace is a private, evidence-backed career operating system. Codex should help the candidate discover good roles, keep one trustworthy pipeline, reconcile recruiter and Gmail signals, prepare truthful materials, stage applications, and follow through to interviews and decisions.

The goal is not maximum application volume. The goal is a current, high-signal Job Matrix with the strongest next action visible for every serious opportunity.

## Canonical private state

- `context/candidate-profile.md` is the only source of truth for candidate identity, contact details, history, skills, preferences, authorization answers, and accuracy boundaries.
- `outputs/job-search/Job_Matrix.xlsx` is the only opportunity ledger. Extend it; never create a competing tracker.
- `context/CURRENT_STATE.md` is the short continuity note for active priorities, blockers, and the most recent verified run.
- Keep resumes and role-specific packets under `job-packets/<opportunity-id>/`.
- Keep receipts and evidence paths in the matrix rather than relying on browser tabs, inbox state, or agent memory.

If the canonical files do not exist, use `$job-matrix-setup`. Never put real candidate data inside plugin source, templates, public issues, search queries, or Git history.

## Automatic Job Matrix routing

Treat ordinary-language requests about jobs, career changes, resumes, cover letters, applications, LinkedIn, recruiters, networking, screenings, interviews, follow-ups, offers, the tracker, or scheduled career runs as instructions to start with `$job-matrix`. Invoke only the additional skills needed: `$candidate-profile`, `$job-search`, `$lead-intelligence`, `$linkedin-recruiting`, `$gmail-job-signals`, `$tailor-application`, `$submit-application`, `$manage-job-pipeline`, `$prepare-interview`, `$job-matrix-daily-brief`, and `$job-matrix-automations`.

The user should not have to know skill names. Do the routing naturally and report the outcome in plain language.

## Codex-native tool routing

- Use current web research and first-party employer or ATS pages to verify live roles. Cite the strongest source.
- Use the Codex in-app browser for normal visual research and application work. Use Chrome only when an existing Chrome login, tab, profile, LinkedIn session, or extension is required.
- Use the Gmail skill or installed Gmail connector for mailbox work. Before reading private mail, verify the active address exactly matches the candidate profile. If it does not, stop Gmail work; never substitute another account.
- Use the spreadsheet skill for the Job Matrix workbook. Preserve tables, validations, formulas, dates, URLs, and formatting; render and visually inspect changed sheets.
- Use document/PDF skills for resumes and letters. Preserve the base resume and visually inspect every generated upload artifact.
- Verify every external side effect with the matching visible receipt, ID, timestamp, destination, and attachment name when available.

## Evidence and truthfulness

- Start from the current resume, candidate-confirmed facts, live listings, complete Gmail threads, and visible receipts. Treat old drafts, prior reports, imported chats, and agent memory as leads until reconciled.
- Keep confirmed facts, user preferences, inferences, gaps, and sensitive fields distinct.
- Never invent skills, titles, dates, metrics, credentials, software experience, work authorization, sponsorship answers, salary, availability, relocation, references, or outcomes.
- Prefer employer career pages and official ATS listings. A job-board listing is acceptable when no first-party page is available, but label that limitation.
- A saved job, started form, draft, review page, or visible Submit button is not a submitted application. Only a confirmation receipt supports `Submitted - verified`.
- Keep closed, rejected, withdrawn, and duplicate opportunities in the archive for learning and deduplication.

## External-action gates

- Research, scoring, local artifacts, tracker updates, application filling, and drafts are allowed when requested.
- Draft email and LinkedIn outreach by default. Sending, connecting, following, creating alerts, scheduling, sharing files, or changing an account requires an explicit user request.
- Stage applications to the final review screen. Final submission requires explicit approval for that exact company, role, account, documents, and answers.
- Stop for CAPTCHA, identity verification, background releases, legal certifications, e-signatures, assessments, voluntary self-identification, missing sensitive answers, payment, suspicious domains, or uncertain account identity.
- After explicit submission approval, submit once. If the result is ambiguous, record `Submission unverified` and do not retry blindly.

## Gmail and recruiter signals

- Verify the Gmail identity before each account-sensitive run.
- Search recent and unresolved mail for application receipts, rejections, recruiter outreach, interview scheduling, assessments, deadlines, offers, and follow-ups.
- Read the complete thread before changing a stage or deadline.
- Record message/thread IDs or stable links when available, but do not copy full email bodies or unnecessary personal data into reports.
- A job alert is a lead, not a stage change. Promote it only after the listing is verified and scored.
- Reconcile Gmail, LinkedIn, employer portals, and the matrix. Prefer the strongest primary receipt and show conflicts rather than silently choosing a status.
- A daily brief is read-only on external systems unless the user separately authorizes an action.

## Automation contract

- Use `$job-matrix-automations` and Codex's native automation surface to create, inspect, update, pause, resume, or remove scheduled runs. Never edit local automation state by hand.
- The standard automation pair is a daily pipeline search/audit and a weekday Gmail-informed morning brief. Read the prompt templates under `automations/` and resolve the current project before creating either schedule.
- Automation runs must use the workspace's local candidate profile and matrix. Templates never contain a person's email, location, salary floor, target titles, or account identifiers.
- Background runs may research, verify, score, update local artifacts, and draft. They must not submit forms, enter candidate data into employer forms, send messages, connect, create alerts or accounts, schedule interviews, complete assessments, or answer sensitive fields.
- Prefer updating an existing automation with the same name over creating a duplicate. Report the automation ID, project, schedule in plain language, status, and notification policy after any change.

## Matrix discipline

- Normalize opportunities by employer, role family, location, and requisition or canonical URL.
- Every active row needs a source URL, date found, last-verified date, fit evidence, largest gap, stage, next action, and due date when applicable.
- Rank next actions by fit, freshness, expected value, deadline, and application friction, not merely by age.
- Update the matrix immediately after a verified application, message, reply, interview, rejection, withdrawal, offer, or listing closure.
- Never delete history to make the dashboard look cleaner.

## Privacy and Git

- Real profiles, resumes, workbooks, receipts, screenshots, emails, application packets, and notes are local-only and ignored by Git.
- Commit only blank templates, workflow code, schemas, and synthetic examples.
- Before any push, run `scripts/privacy-audit.sh` and inspect the staged diff. Do not weaken the audit to make a push pass.
- Never commit credentials, tokens, cookies, OAuth files, mailbox exports, contact details, private profile URLs, or live application history.

## Completion standard

A Job Matrix task is complete only when the live source was checked, the canonical workbook and continuity note agree, created documents render cleanly, external actions have receipts, private data stayed local, and the user can see the highest-value next action plus any blocker or uncertainty.
