# Job Matrix

Job Matrix is a Codex-native, privacy-first career operating system. It combines one verified candidate profile, one Excel pipeline, live first-party job research, Gmail and recruiter signals, truthful application tailoring, approval-gated form filling, follow-ups, and interview preparation.

The repository contains no real candidate data. Profiles, resumes, live workbooks, receipts, and application packets are local-only and ignored by Git.

## Install in Codex

```bash
codex plugin marketplace add Ckeplinger199/job-matrix
codex plugin add job-matrix@job-matrix
```

Create or open a private workspace in Codex, then say:

> Set up Job Matrix in this folder. I will give you my resume and search preferences.

The `$job-matrix-setup` skill creates the private candidate profile, current-state note, and live workbook from blank templates without overwriting existing files.

To install the two included Codex automations after onboarding, say:

> Install the standard Job Matrix automations for this workspace at 9:00 AM local time.

You can also clone this repository and use it as the workspace:

```bash
gh repo clone Ckeplinger199/job-matrix
cd job-matrix
./scripts/bootstrap-workspace.sh .
codex
```

## What Codex can do

- Onboard a candidate from a real resume without inventing missing facts.
- Search multiple role families and verify every serious lead on the employer or official ATS surface.
- Score fit while keeping unsupported hard requirements visible.
- Reconcile Gmail recruiter, application, interview, rejection, and deadline signals after verifying the exact mailbox account.
- Keep the Job Matrix workbook current across opportunities, details, applications, recruiter signals, and closed roles.
- Tailor resumes, letters, recruiter notes, and screening answers from supported evidence.
- Fill legitimate application forms and stop at final review for explicit approval.
- Prepare interview packets and evidence-based STAR stories.
- Produce a read-only daily brief and identify the three highest-value next actions.

## Safety model

Research, local analysis, artifacts, drafts, and tracker updates are safe defaults. Sending messages, connecting on LinkedIn, creating accounts or alerts, scheduling, and final application submission require explicit authorization. Job Matrix stops for identity checks, CAPTCHA, signatures, assessments, sensitive unknowns, suspicious domains, and ambiguous submissions.

## Optional weekday brief

After Gmail is connected and `context/candidate-profile.md` contains the exact application email, ask Codex:

> Create a weekday 9:00 AM Job Matrix automation. Verify my Gmail identity, reconcile job and recruiter signals read-only, update the matrix only from strong evidence, and give me the top three next actions. Do not send messages or submit applications.

Codex will use its native automation surface. Job Matrix includes sanitized source prompts for a daily search/audit and a weekday morning brief; live schedules, project IDs, and account details remain user-local and are never stored in this repository.

## Repository layout

- `AGENTS.md`: durable Codex operating contract.
- `.agents/plugins/marketplace.json`: Git marketplace definition.
- `plugins/job-matrix/`: installable Codex plugin and skills.
- `context/*.template.md`: blank private-state templates.
- `outputs/job-search/Job_Matrix.template.xlsx`: blank canonical workbook.
- `automations/`: sanitized Codex automation prompt templates.
- `scripts/bootstrap-workspace.sh`: safe, non-overwriting setup.
- `scripts/privacy-audit.sh`: repository privacy and secret guard.

## Development checks

```bash
python3 /path/to/plugin-creator/scripts/validate_plugin.py plugins/job-matrix
./scripts/privacy-audit.sh
```

The privacy audit is intentionally conservative. Review the staged diff before every public push even when the script passes.
