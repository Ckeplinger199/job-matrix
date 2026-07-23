# Job lead signal playbook

## Source hierarchy

### Confirmed demand

- Employer career pages and official ATS listings
- Public recruiter postings tied to an identifiable employer or requisition
- Company statements that explicitly announce hiring for a team, site, or function

### Demand signals

- New facility, office, terminal, product line, market, or service expansion
- Acquisition, divestiture, integration, reorganization, or rapid growth
- Public contract award, capital project, or operational launch
- New finance, accounting, operations, HR, controller, or executive leadership
- ERP, finance-system, reporting, compliance, audit, or controls initiative
- Multiple adjacent openings suggesting a team build-out
- A role repeatedly reposted, materially revised, or newly localized
- Specialized staffing firms newly representing similar roles in the target market

### Access signals

- Relevant recruiter specialization
- Alumni, former-colleague, vendor, customer, or professional-association path supported by public or authorized account context
- Hiring manager or team identity confirmed from public sources
- Employee referral program or public recruiting event

### Risk signals

- Listing is old, duplicated, or absent from the employer site
- Role is perpetually reposted without evidence of active hiring
- Company has current layoffs, closure, severe financial distress, or hiring freeze signals
- Compensation, work model, commute, schedule, or level conflicts with candidate preferences
- Recruiter identity, domain, or request appears suspicious

## Investigation patterns

### Employer-universe search

Build a list of employers whose operations naturally require the candidate's transferable processes. Search each employer's career surface, not only general job boards.

### Duty-first search

Search for distinctive duties, systems, business processes, or outcomes from the candidate profile. This finds roles with unexpected titles.

### ATS-first discovery

Use public official ATS listings and employer career pages to identify fresh requisitions before they propagate to aggregators. Browser verification remains the final check when visible state matters.

### Description diffing

Compare posting date, requisition ID, responsibilities, requirements, location, and compensation across versions. Label a role fresh only when evidence supports a new or changed requisition.

### Signal correlation

Require at least two independent public signals before labeling an unposted target a `strong lead`. Example: a new facility plus several adjacent finance openings. One press release alone is a `weak signal`.

## Lead score

- Candidate fit: 25
- First-party demand evidence: 20
- Freshness or timing advantage: 15
- Independent corroboration: 15
- Employer quality and stability: 10
- Credible recruiter or network path: 10
- Source completeness: 5

Subtract up to 25 for stale, speculative, duplicate, inaccessible, or contradictory evidence.

## Output fields

Employer, Lead Type, Likely Role Family, Geography, Evidence Links, Observed Facts, Interpretation, Confidence, Lead Score, Candidate Fit, Timing Advantage, Risk, Last Checked, and Next Verification Action.

## Tool routing

- Use Browser for normal visual research and employer career pages.
- Use Chrome when existing logged-in account state is required.
- Use official feeds, APIs, or public extraction for bounded comparison when appropriate.
- Fall back to Browser or Chrome when extraction is blocked, incomplete, inappropriate, or cannot prove visible state.
- Never bypass authentication, CAPTCHA, robots controls, rate limits, or technical access restrictions.
