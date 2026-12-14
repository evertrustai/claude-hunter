---
name: hunter-validate
description: Validate a finding with proof-of-concept
---

# /hunter-validate

Validate a suspected finding by building a reproducible proof-of-concept.

## Instructions

1. Ask the user to describe the finding if not provided
2. Load the matching specialty or hunt skill
3. Walk through validation:
   - **Reproduce**: Can you trigger the behavior reliably?
   - **Isolate**: Is this the specific vulnerability, not a side effect?
   - **Impact**: What can an attacker actually achieve? (not theoretical)
   - **Scope**: Does it affect other users/tenants/endpoints?
4. Build a PoC that meets this bar:
   - A triager with zero prior context can replay it from scratch
   - Every step is explicit (no "then exploit the vulnerability")
   - HTTP requests include full headers and body
   - Screenshots/responses prove the impact
5. If validation fails, explain what would be needed to confirm it
6. If validated, suggest `/hunter-report` to write it up
