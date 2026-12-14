---
name: hunter-status
description: Show Claude Hunter version, skill count, and health check
---

# /hunter-status

Show the current Claude Hunter installation status.

## Instructions

1. Count all SKILL.md files under the `skills/` directory
2. List each category with its skill count
3. Report the version from `.claude-plugin/plugin.json`
4. Format as a clean status table

## Output Format

```
Claude Hunter v1.0.0
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Category        Skills  Status
─────────────────────────────
ai              27      ✓
api             37      ✓
web             46      ✓
hunt            24      ✓
cloud           13      ✓
auth            2       ✓
mobile          4       ✓
recon           6       ✓
tools           5       ✓
methodology     13      ✓
reporting       4       ✓
web3            2       ✓
specialty       26      ✓
─────────────────────────────
Total           208     Ready
```
