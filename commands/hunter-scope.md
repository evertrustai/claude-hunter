---
name: hunter-scope
description: Check if target and vulnerability class are in scope for a program
---

# /hunter-scope

Verify that your target and finding are within the program's scope before investing time.

## Instructions

1. Ask the user for:
   - The program name and platform (HackerOne, Bugcrowd, YesWeHack, etc.)
   - The target asset (domain, IP, app)
   - The vulnerability class they plan to test/report
2. Check against program scope:
   - Is the asset in the in-scope list (or matching a wildcard like *.target.com)?
   - Is the vulnerability class on the excluded list?
   - Are there severity caps for this class?
   - Are there special rules (no automated scanning, testing hours, etc.)?
3. If the user hasn't shared the scope page, ask them to
4. Return a clear verdict:
   - IN SCOPE — safe to test and report
   - OUT OF SCOPE — do not test
   - UNCLEAR — recommend confirming with the program before testing
5. Flag any gotchas:
   - "*.target.com is in scope but admin.target.com is explicitly excluded"
   - "Self-XSS is excluded for this program"
   - "Maximum severity for this asset type is Medium"
