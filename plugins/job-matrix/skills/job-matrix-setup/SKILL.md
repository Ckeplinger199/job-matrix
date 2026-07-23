---
name: job-matrix-setup
description: Initialize a private Codex Job Matrix workspace from blank plugin templates without overwriting existing files. Use when the user installs Job Matrix, asks to set it up, has no canonical profile or workbook, or wants to migrate an existing career workspace safely.
---

# Job Matrix Setup

Create the smallest complete private workspace and then onboard the candidate from verified sources.

## Setup workflow

1. Read the nearest `AGENTS.md` and inspect the destination for existing candidate profiles, resumes, trackers, and instructions.
2. Use `../../scripts/bootstrap-workspace.sh <destination>` to copy blank templates. The script never overwrites an existing file.
3. If an unrelated `AGENTS.md` already exists, merge the Job Matrix operating sections from `../../assets/workspace-template/AGENTS.md` into it carefully. Preserve all unrelated instructions.
4. Confirm that `context/candidate-profile.md`, `context/CURRENT_STATE.md`, and `outputs/job-search/Job_Matrix.xlsx` exist and are excluded by the destination's `.gitignore`.
5. Read the candidate's real resume or profile source with `$candidate-profile`. Fill only verified facts. Leave unknown and sensitive answers explicitly missing.
6. Ask for only the search preferences needed to begin: target roles, geography, work model, level, employment type, compensation boundary, and hard exclusions.
7. Render the Search Profile and Job Matrix sheets. Confirm the workbook is legible and contains no formula errors.
8. Offer, but do not silently create, the optional weekday Job Matrix automation after the exact Gmail identity is recorded and the user requests a schedule.

## Migration rule

When an existing tracker is present, preserve it and map its fields into the canonical workbook. Do not copy an old tracker into Git, discard history, or create two active ledgers. Record the migration source and date in `context/CURRENT_STATE.md`.

## Privacy rule

The `.template` files are public blanks. The live profile, current state, workbook, resumes, receipts, emails, screenshots, and job packets are local-only and ignored by Git. Verify `.gitignore` before importing personal data.

## Completion

Return the exact private workspace paths, sources used, missing facts, workbook render result, Gmail readiness, and first recommended action.
