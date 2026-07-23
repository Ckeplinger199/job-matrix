# Job Matrix

**A complete job-search system for Codex.**

Job Matrix scans for new roles every day, verifies the listings, ranks them against your experience, updates an Excel pipeline, watches for recruiter and application movement, and prepares the best opportunities for action.

![Job Matrix workbook with pipeline metrics, ranked opportunities, stages, and next actions](docs/assets/job-matrix-workbook.png)

## Install

```bash
codex plugin marketplace add Ckeplinger199/job-matrix
codex plugin add job-matrix@job-matrix
```

Open your career folder in Codex and say:

> Set up Job Matrix here. Use my resume to build my profile and search criteria.

Job Matrix creates the candidate profile, workbook, current-state file, and folder structure it needs. Existing files are preserved.

## Turn on the automations

Say:

> Install the standard Job Matrix automations at 9:00 AM local time.

That installs the two core recurring jobs:

### Job Matrix Daily Search

Runs every day by default.

- Rechecks every active opportunity against the employer or official hiring page
- Archives expired, filled, duplicate, and excluded roles without deleting history
- Finds and verifies up to 10 new matches
- Searches adjacent titles and target employers instead of repeating one query
- Scores each role against supported resume evidence
- Updates the Job Matrix workbook and pipeline totals
- Prepares application briefs for the three strongest new opportunities
- Refreshes interview preparation and drafts overdue follow-ups

If there are fewer than 10 good matches, it reports the shortfall instead of filling the tracker with junk.

### Job Matrix Morning Brief

Runs every weekday by default.

- Checks the configured Gmail account for recruiter and application movement
- Reconciles confirmations, rejections, interviews, assessments, offers, and deadlines
- Flags applications that are missing receipts or overdue for follow-up
- Returns the three highest-value actions for the day

Both schedules can be changed during installation.

## What Job Matrix can do

| Capability | Outcome |
| --- | --- |
| Daily market scan | New, verified opportunities appear in the matrix automatically |
| Fit scoring | Every role has a supported match, visible gap, priority, and next action |
| Lead intelligence | Searches employer sites, hiring systems, title variants, company signals, and recruiter paths |
| Gmail reconciliation | Turns recruiter and application emails into pipeline updates |
| Application tailoring | Creates truthful resume variants, cover letters, recruiter notes, and screening answers |
| Application staging | Fills legitimate applications through Codex and stops at final review |
| Pipeline management | Tracks opportunities, receipts, contacts, follow-ups, interviews, offers, and outcomes |
| Interview preparation | Builds role-specific questions, STAR stories, research, and follow-up drafts |
| LinkedIn workflow | Researches jobs and recruiters using the intended signed-in profile |

## Use it naturally

You do not need to remember skill names. Ask Codex for the outcome:

> Find the 10 strongest new accounting jobs for me and update Job Matrix.

> Check my recruiter and application emails, then tell me what changed.

> Prepare the top three roles for applications.

> Stage the application for this job and stop before submitting.

> Review my pipeline and work the most valuable next actions.

> Prepare me for tomorrow’s recruiter screen.

The workspace `AGENTS.md` routes those requests through the appropriate Job Matrix skills automatically.

## How the system fits together

```mermaid
flowchart LR
    A["Resume and candidate profile"] --> B["Daily job scanner"]
    B --> C["Verified and scored opportunities"]
    C --> D["Job Matrix workbook"]
    E["Gmail, LinkedIn, and recruiter signals"] --> D
    D --> F["Application packets"]
    D --> G["Follow-ups and interview prep"]
    D --> H["Morning brief and next actions"]
```

The workbook is the source of truth. Browser tabs, Gmail, LinkedIn, and hiring portals supply evidence and actions; Job Matrix keeps the durable campaign state.

## The workbook

[`Job_Matrix.template.xlsx`](outputs/job-search/Job_Matrix.template.xlsx) includes six coordinated sheets:

- **Job Matrix** — ranked opportunities, stages, deadlines, next actions, and pipeline totals
- **Opportunity Details** — source quality, fit evidence, gaps, requirements, and canonical URLs
- **Applications** — submission state, document versions, confirmation IDs, and receipts
- **Recruiter Signals** — verified recruiter, email, hiring-system, and interview events
- **Closed** — rejected, withdrawn, duplicate, expired, and passed opportunities
- **Search Profile** — search settings and the auditable 100-point fit rubric

The template ships with filters, frozen panes, dropdowns, formulas, conditional formatting, and room for 100 active opportunities.

## Included Codex skills

Job Matrix installs 13 coordinated skills:

- `job-matrix`
- `job-matrix-setup`
- `job-matrix-automations`
- `job-matrix-daily-brief`
- `candidate-profile`
- `job-search`
- `lead-intelligence`
- `gmail-job-signals`
- `linkedin-recruiting`
- `tailor-application`
- `submit-application`
- `manage-job-pipeline`
- `prepare-interview`

## Application controls

Job Matrix can research roles, update the workbook, create materials, draft messages, and fill application fields. It stops before final submission.

Sending messages, connecting with recruiters, creating accounts, scheduling, and submitting an application require an explicit instruction. It also stops for missing sensitive answers, CAPTCHA, identity checks, signatures, assessments, and ambiguous submission results.

## Bring your own accounts

Job Matrix works with the Gmail, LinkedIn, browser, and other career surfaces available in your Codex environment. It verifies the intended account before reading account-bound information.

Your resume, profile, live workbook, email evidence, and application packets remain in your workspace. The public repository contains only the plugin, blank templates, and automation definitions.

## Use the repository as a workspace

```bash
gh repo clone Ckeplinger199/job-matrix
cd job-matrix
./scripts/bootstrap-workspace.sh .
codex
```

The bootstrap script is non-overwriting and safe to run again.

## Repository layout

```text
.
├── AGENTS.md
├── automations/
│   ├── job-matrix-daily-search.md
│   └── job-matrix-morning-brief.md
├── context/
├── outputs/job-search/
├── plugins/job-matrix/
└── scripts/
```

## Verify a checkout

```bash
./scripts/privacy-audit.sh
```

## License

Job Matrix is available under the [MIT License](LICENSE).
