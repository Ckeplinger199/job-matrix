---
name: job-search
description: Find, verify, score, shortlist, and track current job openings that match a candidate's supported experience. Use when the user asks to find jobs, refresh a job tracker, compare openings, search a specified board or employer, or build an application shortlist.
---

# Job Search

Find live roles through the requested surface, verify them against first-party evidence, and compare them only with facts supported by the canonical candidate profile.

## Required workflow

1. Use `$candidate-profile` to load the workspace's verified candidate facts and search preferences.
2. Honor an explicitly requested surface. Use Browser for ordinary visible research, Chrome when existing Chrome login state is required, and connectors or official structured sources when they are the closer semantic tool and browser use was not requested.
3. Search several relevant title families, synonyms, adjacent roles, and employer-specific terminology rather than repeating one query.
4. Open every candidate listing. Confirm title, company, location, work model, employment type, posting date when available, duties, requirements, compensation when published, and canonical application URL.
5. Prefer the employer career page. Use a verified job-board listing when no employer listing is available and label the limitation.
6. Reject expired, inaccessible, misleading, duplicate, already-filled, or materially mismatched listings.
7. Score fit and record the strongest supported match, largest unsupported gap, freshness, application friction, and source quality.
8. Update the tracker with direct URLs, date found, last verified date, status, and next action.
9. Do not save a job, create an alert, contact anyone, or apply unless the user authorized that external action.

Use `$lead-intelligence` when a normal title search is too shallow or the user wants overlooked opportunities. Read `references/fit-and-tracker.md` for the scoring and tracker contract.

## Browser and extraction rule

Use public-page extraction only for bounded discovery or comparison. Never use it to bypass authentication, access controls, CAPTCHAs, or a user's explicit browser choice. Return to Browser or Chrome to verify user-visible job state and perform interactions.

## Completion check

- The requested number of unique, live openings is present.
- Every listing has a working source URL and verification date.
- Fit claims cite candidate evidence; gaps remain visible.
- The tracker opens cleanly and separates high-priority from stretch roles.
- The handoff identifies any listing not verified on the employer site.
