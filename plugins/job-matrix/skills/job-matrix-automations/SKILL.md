---
name: job-matrix-automations
description: Install, inspect, update, pause, resume, or remove the standard Codex-native Job Matrix daily search and weekday morning brief automations for the current private workspace. Use when the user asks to automate Job Matrix, schedule daily job work, install the included automations, change their time, or manage recurring career runs.
---

# Job Matrix Automations

Use Codex's native automation management surface. Do not edit local automation state files by hand and do not create OS cron jobs.

## Included templates

- `../../assets/automations/job-matrix-daily-search.md`
- `../../assets/automations/job-matrix-morning-brief.md`

Read both templates before creating or updating the standard pair.

## Install workflow

1. Verify the current workspace contains `AGENTS.md`, `context/candidate-profile.md`, `context/CURRENT_STATE.md`, and `outputs/job-search/Job_Matrix.xlsx`.
2. Confirm the exact Codex project for this workspace. Never attach a recurring run to a nearby project or generic home directory.
3. Inspect existing automations and prefer updating matching names over creating duplicates.
4. Ask only when the requested time, timezone, daily-versus-weekdays choice, model, or notification behavior is materially unclear. If the user says to install the standard pair, use 9:00 AM local time, daily for search, and weekdays for the morning brief.
5. Create or update `Job Matrix Daily Search` from the daily-search template and `Job Matrix Morning Brief` from the morning-brief template.
6. Use local execution against the exact project. Keep account identities, project IDs, workspace paths, and schedules in local automation state, never in plugin or repository files.
7. Read back both automations. Verify ID, name, project, status, plain-language schedule, execution environment, model, reasoning effort, and notification policy.

## Safety

The automation prompts authorize external reads and local workspace writes only. They do not authorize messages, connections, accounts, alerts, form entry, application submission, scheduling, assessments, agreements, sensitive answers, or CAPTCHAs.

## Completion

Return the two automation IDs, exact project, schedules in plain language, statuses, notification policies, and any missing connector or profile prerequisite.
