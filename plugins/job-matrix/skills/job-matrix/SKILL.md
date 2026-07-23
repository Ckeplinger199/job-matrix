---
name: job-matrix
description: Run an end-to-end Codex job search around one private candidate profile and one canonical Job Matrix, coordinating Gmail signals, high-signal discovery, job verification, truthful tailoring, approval-gated applications, tracking, outreach, and interview preparation. Use for any ordinary-language request to find work, pursue roles, review the pipeline, follow up, or prepare for interviews.
---

# Job Matrix

Own the outcome from lead discovery through interview preparation. Keep candidate facts truthful, private actions authorized, and every important state change recorded.

## Operating mode

Start in concierge mode:

- Investigate, score, tailor, and fill applications autonomously.
- Pause on missing, ambiguous, or sensitive candidate facts.
- Present a final submission preview.
- Click the final submit control only after the user explicitly authorizes that specific application.
- Record the confirmation page, timestamp, URL, and available receipt after submission.

Do not enable auto-apply or batch submission unless the user explicitly changes the operating mode in a later request.

## Workflow

1. If `context/candidate-profile.md` or `outputs/job-search/Job_Matrix.xlsx` is missing, use `$job-matrix-setup` first. Then load the canonical candidate profile with `$candidate-profile`. Keep private candidate data in the workspace, never in this plugin.
2. Discover and verify openings with `$job-search`. Add `$lead-intelligence` when breadth, overlooked leads, company signals, or competitive timing matters.
3. Use `$linkedin-recruiting` for LinkedIn jobs, companies, recruiters, messages, or network context.
4. Compare the role against supported evidence. Separate confirmed facts, reasonable inferences, and gaps.
5. Use `$tailor-application` to create the smallest truthful job-specific packet.
6. Use `$submit-application` to complete the application through Browser or Chrome and stop at the approval gate.
7. Use `$manage-job-pipeline` after every meaningful stage change.
8. Use `$gmail-job-signals` when mailbox evidence may change a stage, deadline, recruiter relationship, or next action.
9. Use `$prepare-interview` when a screening, recruiter call, assessment, or interview appears.

## Prioritization

Prefer the next action with the highest expected value, considering fit, freshness, employer quality, application friction, likely competition, network access, and deadline. Do not maximize application count at the expense of evidence quality or role fit.

## Browser and extraction routing

- Honor an explicit Browser or Chrome request.
- Use Browser for ordinary visual research, navigation, and application work.
- Use Chrome when the task depends on an existing Chrome tab, signed-in profile, LinkedIn session, or extension.
- Prefer a purpose-built connector, official feed, API, or CLI for semantic retrieval when one exists and the user did not request browser interaction.
- Use public-page extraction only as a bounded research accelerator. Do not bypass access controls, authentication, CAPTCHAs, or site restrictions.
- Fall back to Browser or Chrome when extraction is blocked, inappropriate, incomplete, or cannot verify the user-visible state.

## Completion receipt

Report the jobs investigated, sources checked, Gmail account verified or unavailable, materials created, applications awaiting approval or submitted, Job Matrix updates, and unresolved blockers. Label availability and inference uncertainty plainly.
