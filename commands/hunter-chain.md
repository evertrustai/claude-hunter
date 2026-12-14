---
name: hunter-chain
description: Build attack chains from individual findings
---

# /hunter-chain

Combine individual findings into higher-impact attack chains.

## Instructions

1. Load `methodology/attack-chain-composer` and `methodology/attack-path-builder`
2. Ask the user to list their individual findings
3. For each finding, assess:
   - What access/capability does it give?
   - What does it need as a prerequisite?
   - What can it enable as a next step?
4. Build chain candidates:
   - Map finding → capability → next finding
   - Identify the highest-impact path
   - Calculate combined severity
5. Common high-value chains:
   - Open Redirect → OAuth token theft → Account Takeover
   - SSRF → Cloud metadata → AWS key extraction → Full compromise
   - XSS → CSRF → Admin action → Privilege escalation
   - IDOR → PII access → Account takeover
   - SQL Injection → Data extraction → Authentication bypass
6. For each viable chain:
   - Build a combined PoC
   - Write the chain narrative
   - Assess whether to report as one chain or separate findings
