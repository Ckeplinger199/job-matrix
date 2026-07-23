# Candidate profile schema

Keep the profile readable Markdown unless the owning workspace requires another format.

## Required sections

- Identity and preferred name
- Contact information
- Location and work-model preferences
- Target roles, industries, seniority, and exclusions
- Professional summary
- Employment history with exact titles, employers, dates, locations, duties, and supported achievements
- Education, certifications, licenses, and languages
- Tools and skills with truthful proficiency boundaries
- Resume and portfolio source files
- Common application answers
- Sensitive fields and authorization boundaries
- Missing or conflicting facts
- Verification date and evidence sources

## Field states

Use one of these states when ambiguity matters:

- `confirmed`: stated by the candidate or verified from an authoritative personal record
- `preference`: a current job-search choice, not a biographical fact
- `historical`: appeared in an older source and needs revalidation
- `inferred`: reasonable but not authorized for application use
- `missing`: unknown and must not be guessed
- `sensitive`: reveal only when the active application requires it and the user authorizes use

## Sensitive fields

Treat street address, work authorization, sponsorship, government identifiers, salary, background answers, disability, veteran status, demographics, references, and signatures as sensitive. Do not include actual values in general reports or plugin assets.

## Change receipt

For each durable correction, record the date, changed field, new confirmed value, and evidence source without duplicating unrelated private data.
