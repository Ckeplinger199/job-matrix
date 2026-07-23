---
name: submit-application
description: Complete a job application through Browser or Chrome, upload verified materials, answer supported fields, stop for missing or sensitive information, present a final preview, and submit only after explicit approval. Use for LinkedIn Easy Apply, employer career sites, and ATS forms such as Workday, Greenhouse, Lever, or iCIMS.
---

# Submit Application

Operate the real application surface in concierge mode.

## Preconditions

- Confirm the job is still live and the destination is legitimate.
- Load the canonical candidate profile and the exact approved application packet.
- Verify the intended candidate account before exposing private information.
- Read `references/ats-playbook.md` before the first unfamiliar ATS flow.

## Browser routing

- Honor an explicit Browser or Chrome request.
- Use Browser for normal application navigation and visible UI work.
- Use Chrome when an existing Chrome login, tab, profile, LinkedIn session, or extension is required.
- Prefer purpose-built connectors only for semantic resource operations when browser interaction was not requested.
- Do not use scraping to submit forms or bypass authentication, CAPTCHAs, access controls, or rate limits.

## Fill workflow

1. Open the canonical application URL and verify company, role, and domain.
2. Create or sign into an account only when the user has authorized that external action and the correct account is known.
3. Fill only verified fields. Preserve exact spelling, dates, phone, email, and employment history.
4. Upload the intended resume and other approved materials. Read back the visible filename and inspect parsing when shown.
5. Pause on missing facts, unsupported qualifications, salary, work authorization, sponsorship, availability, relocation, references, background questions, signatures, assessments, and voluntary self-identification.
6. Review every page for auto-filled errors, duplicate employment, date changes, unchecked required boxes, and unintended consent.
7. At the final review page, present a concise summary of destination, documents, sensitive answers, certifications, and remaining uncertainties.
8. Do not activate the final submit control until the user explicitly authorizes this specific application after the preview.
9. After authorization, submit once. Do not retry blindly if the result is ambiguous.

## Stop conditions

Stop for CAPTCHA, identity verification, payment, legal attestation not yet authorized, unsupported answer, wrong account, suspicious domain, or uncertain submission state. Ask the user to complete or clarify the blocking item on the selected surface.

## Receipt

Capture the confirmation text or ID, company, title, submitted timestamp, URL, account, document filenames, screenshot when available, and tracker update. If confirmation is ambiguous, label the application `submission unverified` rather than assuming success.
