# Job pipeline schema

## Core opportunity fields

- Stable opportunity ID
- Employer, title, location, work model, and employment type
- Employer job URL, board URLs, and requisition ID
- Source, date found, posted date, and last verified
- Fit score, priority, strongest match, and largest gap
- Stage, status confidence, next action, owner, and due date

## Application fields

- Application date and account
- Resume and packet filenames
- Screening-answer version or notes
- Confirmation ID, confirmation URL, and receipt path
- Submission state: awaiting approval, submitted verified, submission unverified, withdrawn, or rejected

## Relationship fields

- Recruiter or contact name, role, company, public profile URL, and last interaction
- Outreach status, authorized message, response, follow-up date, and attachment

## Interview and outcome fields

- Stage, scheduled date, format, participants, prep packet, debrief, thank-you status
- Offer details, deadline, decision, rejection reason when known, or withdrawal reason

## Audit rules

- Keep dates and source links for every material stage change.
- Do not downgrade `submitted verified` to an earlier state when adding notes.
- Use `submission unverified` when no confirmation is available.
- Keep rejected or closed roles for learning and duplicate detection rather than deleting them.
