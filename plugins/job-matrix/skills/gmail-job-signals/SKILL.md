---
name: gmail-job-signals
description: Reconcile application, recruiter, interview, rejection, offer, deadline, and follow-up signals from the candidate's verified Gmail account into the canonical Job Matrix. Use for inbox reviews, recruiter updates, application receipts, daily career mail scans, or pipeline status reconciliation.
---

# Gmail Job Signals

Use the installed Gmail skill or connector as a private evidence surface. Keep the run read-only unless the user separately authorizes a draft, send, label, archive, or other change.

## Identity gate

1. Read `context/candidate-profile.md` and locate the exact email designated for job applications.
2. Call the connector's profile or identity method before any private search.
3. Require an exact address match. If the address differs or identity cannot be verified, stop Gmail work and report the boundary. Never fall back to another account.

## Search sequence

1. Search the requested or daily coverage window for application confirmations, recruiter outreach, interview or screening logistics, assessments, document requests, rejections, withdrawals, offers, deadlines, and messages needing a reply.
2. Use high-recall variants: exact company, role, recruiter, domain, subject phrase, requisition or confirmation ID, and common ATS senders.
3. Read the complete thread before changing a stage, date, contact, or next action.
4. Distinguish alerts and marketing from employer or recruiter evidence. A job alert is only a discovery lead.
5. Deduplicate the same event across Gmail, LinkedIn, employer portals, and the workbook. Prefer the strongest primary receipt.

## Matrix updates

- Record the communication date, company, contact, channel, role, type, signal, evidence ID or stable link, next action, due date, and concise note in `Recruiter Signals`.
- Update an opportunity or application stage only when the evidence supports the exact transition.
- Preserve `Submission unverified` if no confirmation exists.
- Record source conflicts explicitly and leave the prior verified stage intact until resolved.
- Do not copy full email bodies, signatures, street addresses, phone numbers, or unrelated private content into the matrix or report.

## External actions

Draft replies or follow-ups only when requested. Sending, scheduling, changing labels, archiving, deleting, sharing attachments, or changing a mailbox requires explicit authorization and a post-action receipt.

## Receipt

Report the verified account, coverage window, queries attempted, threads read, stage changes, new deadlines, drafts created, matrix path, and missing or conflicting evidence.
