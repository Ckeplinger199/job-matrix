---
name: linkedin-recruiting
description: Use LinkedIn to investigate jobs, employers, recruiters, hiring managers, network paths, messages, and Easy Apply flows while preserving the intended account and explicit action boundaries. Use when the user names LinkedIn, shares a LinkedIn URL, wants recruiter research or outreach, or needs an application completed through LinkedIn.
---

# LinkedIn Recruiting

Use LinkedIn as a logged-in recruiting surface, not as the sole source of job truth.

## Surface selection

- Honor an explicit Browser or Chrome choice.
- Use Browser for ordinary navigation when it has the intended account state.
- Use Chrome when an existing Chrome tab, profile, login, or extension is required.
- Before reading private messages, saving, following, connecting, or applying, verify that the active LinkedIn profile is the intended candidate.
- Do not inspect cookies, local storage, passwords, session files, or hidden profile data.

Read `references/linkedin-playbook.md` for job, company, recruiter, and outreach patterns.

## Job workflow

1. Capture the visible title, company, location, work model, posted age, applicants indicator when shown, requirements, recruiter, and application route.
2. Verify the opening on the employer career site when available.
3. Distinguish Easy Apply, external apply, promoted listings, staffing-firm listings, and reposts.
4. Check whether the candidate already saved, viewed, applied, or messaged about the role when the account state permits.
5. Send verified jobs to `$job-search` for scoring and tracking.

## People and outreach

- Research public role, company, specialization, mutual context, and recent relevant activity.
- Do not invent familiarity, referrals, shared history, or private contact information.
- Draft by default. Connecting, messaging, sharing contact information, or sending attachments requires explicit authorization.
- Keep messages specific, concise, truthful, and tied to a real role or credible professional context.
- Verify the selected attachment visually before sending.

## Application workflow

Use `$submit-application` for form completion. LinkedIn's final submission control remains behind the concierge approval gate. Stop for CAPTCHA, identity verification, unavailable sign-in, or an unsupported sensitive answer.

## Receipt

Record the LinkedIn URL, account verified, job or person identity, action taken, timestamp, attachment name when relevant, and visible confirmation.
