# ATS application playbook

## Universal sequence

1. Verify employer domain, job title, requisition, and live status.
2. Confirm the intended candidate account and email.
3. Upload the approved resume before trusting parsed fields.
4. Compare parsed employment and education against the canonical profile.
5. Complete required fields with verified answers only.
6. Review legal consents, communication preferences, and data-retention choices.
7. Preview the full submission and obtain explicit final approval.
8. Submit once and capture the confirmation.

## Common platform risks

### LinkedIn Easy Apply

- Reused answers may be stale or wrong.
- Contact-sharing, following, or recruiter-message options may be preselected.
- Multi-step forms can hide screening questions until late in the flow.

### Workday

- Resume parsing can duplicate jobs or alter dates.
- Separate employer tenants may require separate accounts.
- Application pages may contain long questionnaires and legal attestations.

### Greenhouse and Lever

- Forms are often shorter but may include custom knockout questions.
- Confirm the company-branded or official ATS domain and uploaded filenames.

### iCIMS and similar systems

- Account creation, profile reuse, and parsed histories may diverge from the current resume.
- Review every reused field and consent before submission.

## Human-required blockers

Pause for CAPTCHA, MFA, identity verification, e-signature, assessments, payment, webcam or microphone checks, or any field the canonical profile does not support.

## Final preview

Show company, role, URL, account, resume filename, other attachments, sensitive answers, required certifications, consent selections, and unresolved uncertainty. Approval must refer to this specific application.
