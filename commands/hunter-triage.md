---
name: hunter-triage
description: Pre-submission triage — catch report killers before you submit
---

# /hunter-triage

Run a pre-submission triage on your report draft. Catch issues that get reports closed as N/A or Informative.

## Instructions

1. Ask the user to share their draft report
2. Run the 7-Question Gate:
   - **Scope**: Is the asset explicitly in the program's scope?
   - **Class**: Is this vulnerability class accepted (not excluded)?
   - **Reproduction**: Can a triager reproduce from steps alone, with zero prior context?
   - **Impact**: Is impact demonstrated by the PoC, not stated theoretically?
   - **Severity**: Does the CVSS/severity match what the PoC proves?
   - **Duplicates**: Is there anything that suggests this is a known issue?
   - **Quality**: Is the report clear, concise, and free of filler?
3. Check for common report killers:
   - Self-XSS without delivery mechanism
   - CSRF on non-state-changing endpoints
   - Open redirect without demonstrated impact chain
   - Missing rate limiting without proven abuse scenario
   - SPF/DKIM/DMARC without demonstrated spoofing impact
   - Clickjacking on non-sensitive pages
   - Information disclosure without sensitive data
4. Check for AI-slop patterns:
   - "Could potentially lead to..."
   - "An attacker with sufficient motivation..."
   - Multi-paragraph OWASP introductions
   - Generic remediation ("validate user input")
5. Return verdict: SUBMIT / REVISE (with specific fixes) / DO NOT SUBMIT (with reason)
