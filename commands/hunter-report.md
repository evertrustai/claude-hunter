---
name: hunter-report
description: Generate a structured bug bounty report
---

# /hunter-report

Generate a structured, submission-ready bug bounty report.

## Instructions

1. Load `reporting/bug-bounty-report-writer` and `reporting/triage-validation`
2. Gather from the user:
   - Target asset and program
   - Vulnerability class
   - Steps to reproduce (the validated PoC)
   - Observed impact (proven, not theoretical)
3. Generate report with these sections:

```
## Title
[Vuln Class] in [Component] allows [Impact] — [Asset]

## Severity
[Critical/High/Medium/Low] — CVSS:3.1/AV:N/AC:L/...

## Description
One paragraph. What the vulnerability is, where it exists, what it allows.

## Steps to Reproduce
1. [Exact steps a triager can follow]
2. [Include full HTTP requests where applicable]
3. [Include responses that prove the behavior]

## Impact
[What the PoC demonstrates. Not what could happen — what does happen.]

## Affected Assets
- [URL/endpoint]

## Remediation
[Specific fix for this instance, not generic advice]
```

4. Run the triage checklist before submission:
   - Is the asset in scope?
   - Is the vuln class not excluded?
   - Is impact proven, not theoretical?
   - Can a triager reproduce from the steps alone?
   - Is severity claim justified by the PoC?
