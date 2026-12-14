---
name: hunter-scan
description: Run targeted vulnerability checks based on attack surface
---

# /hunter-scan

Run targeted vulnerability checks against the mapped attack surface.

## Instructions

1. Review the attack surface model from `/hunter-map` (or ask for target details)
2. Based on the technology stack, load relevant hunt skills:
   - Web app → `hunt/` skills matching the tech (hunt-xss, hunt-sqli, etc.)
   - API → `api/` skills for the API type
   - Cloud → `cloud/` skills for the provider
   - AI/LLM → `ai/` skills for the model type
3. For each vulnerability class, run through:
   - Detection probes (from the skill's Detection section)
   - Confirm indicators
   - Note potential findings for validation
4. Prioritize findings by:
   - Confirmed vs. suspected
   - Severity (P1-P4)
   - Exploitability
5. Output a findings list with status: Confirmed / Needs Validation / Likely False Positive
