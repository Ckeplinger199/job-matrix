---
name: candidate-profile
description: Build, verify, and maintain the canonical candidate profile used for resumes, applications, recruiter messages, and interviews. Use when onboarding a job seeker, reconciling resume facts, answering application fields, identifying missing information, or preventing unsupported claims and sensitive-field guesses.
---

# Candidate Profile

Maintain one workspace-owned source of truth. Keep private candidate facts outside the plugin.

## Workflow

1. Find the nearest canonical profile. Prefer workspace instructions, then `context/info.md`, `context/candidate-profile.md`, or a clearly designated equivalent.
2. Read the current resume and any verified supporting artifacts. Treat imported chats, old resumes, and prior application answers as historical evidence until reconciled.
3. Separate every field into confirmed, user preference, inferred, missing, sensitive, or stale.
4. Ask only for missing information that blocks the current application. Ask one precise question at a time.
5. Preserve exact names, dates, titles, employers, education, locations, credentials, contact details, and source wording.
6. Update the canonical profile when the user supplies a correction or new confirmed answer. Record the verification date.
7. Never place private candidate values in plugin source, shared reports, public search queries, or public tools.

Read `references/profile-schema.md` when creating or restructuring a profile.

## Accuracy boundaries

- Do not infer work authorization, sponsorship needs, salary, availability, relocation, travel, criminal history, disability, veteran status, demographic answers, references, or permission to contact employers.
- Do not inflate tool use into ownership, support into leadership, exposure into proficiency, or participation into authorship.
- Use the strongest truthful evidence, not merely the most flattering wording.
- If sources conflict, preserve both values, identify the conflict, and obtain confirmation before application use.

## Handoff

Return the canonical profile path, facts used, gaps that block the current task, stale items, and changes made. Do not repeat unrelated sensitive details.
