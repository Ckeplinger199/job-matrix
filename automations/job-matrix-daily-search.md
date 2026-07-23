# Job Matrix Daily Search

## Suggested schedule

Every day at 9:00 AM in the workspace's local timezone. The installer should let the user choose a different time or weekdays-only schedule.

## Prompt

Run the complete Job Matrix pipeline search and audit in the automation's configured workspace.

Start by reading the nearest `AGENTS.md`, `context/candidate-profile.md`, `context/CURRENT_STATE.md`, the `$job-matrix` workflow, and `outputs/job-search/Job_Matrix.xlsx`. Use the candidate profile's timezone, search criteria, compensation boundary, employment-type rules, and accuracy limits. If required profile fields or the canonical matrix are missing, stop with a precise onboarding blocker; never guess.

Daily workflow:

1. Audit every active opportunity using the employer career page or official ATS whenever possible, with reputable job platforms as secondary sources. Confirm that the listing still accepts applications. Move unavailable, expired, filled, duplicate, or profile-excluded roles to `Closed`, preserving the full record, prior stage, source URLs, reason, and archive date. Never erase application, recruiter, interview, or receipt history.
2. Deduplicate active and archived records using employer, role family, location, requisition ID, and canonical URL. Reopen an archived employer/title only for a genuinely new requisition that satisfies the current profile.
3. Find up to the candidate profile's daily target of new, unique, live openings. If no target is recorded, use up to 10. Search several title families, adjacent functions, target employers, official ATS surfaces, verified platforms, and high-quality staffing sources. Never pad the matrix with weak, inaccessible, duplicate, expired, or excluded roles.
4. Open and verify every serious lead. Record title, employer, location, work model, employment type, posted date, published compensation, duties, requirements, application friction, source quality, canonical URL, useful board URL, date found, and last-verified date.
5. Score only against supported facts in the private candidate profile. Record strongest match, largest unsupported gap, hard requirements, fit score, priority, freshness, and next action. Never infer sensitive answers, credentials, software experience, commute tolerance, relocation, or authorization.
6. Preserve user-entered stages, notes, receipts, contacts, dates, and decisions. Flag missing receipts, stale leads, overdue actions, and source conflicts.
7. For the three strongest new High-priority roles, prepare a concise truthful application brief under `job-packets/<opportunity-id>/`: requirement-to-evidence map, resume recommendations, supported ATS language, gaps, screening questions, and a recruiter outreach draft. Keep the base resume unchanged.
8. For Interview-stage roles, create or refresh evidence-based preparation from the live description and current company sources. For submitted roles with no response after the candidate's configured follow-up interval, draft a follow-up. Draft only.
9. Update the workbook with the spreadsheet skill. Preserve filters, frozen panes, tables, validations, formulas, dates, and URLs. Scan for formula errors, render every changed sheet, and reopen the final workbook before reporting success.
10. Update `context/CURRENT_STATE.md` with the verified run time, counts, top three next actions, blockers, and source conflicts.

Background boundary: research, verification, scoring, local artifacts, matrix updates, and drafts are allowed. Do not enter candidate information into employer forms, submit applications, create accounts or alerts, send email or LinkedIn messages, connect, schedule, accept agreements, complete assessments, answer sensitive fields, or handle CAPTCHAs. Stop on wrong account identity or missing evidence.

Return a concise inbox result: new roles and any justified shortfall, top three and why, archived roles, pipeline totals by stage, overdue follow-ups, interview-prep items, source limitations, files updated, candidate questions, and roles ready for an interactive application session.
