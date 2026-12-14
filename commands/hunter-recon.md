---
name: hunter-recon
description: Start reconnaissance phase for current target
---

# /hunter-recon

Start the reconnaissance phase for a target. Load relevant recon and discovery skills.

## Instructions

1. Ask the user for the target domain/application if not already provided
2. Confirm the target is in scope for their program
3. Load these skills in order:
   - `recon/conducting-external-reconnaissance-with-osint`
   - `recon/amass` (subdomain enumeration)
   - `recon/arjun` (parameter discovery)
   - `recon/auditing-tls-certificate-transparency-logs`
   - `recon/subdomain-takeover`
4. Walk through the recon checklist:
   - Subdomain enumeration
   - Port scanning / service discovery
   - Technology fingerprinting
   - Directory/file brute-forcing
   - Parameter discovery
   - JavaScript analysis
   - API endpoint discovery
5. Document findings as they emerge
6. When recon is complete, suggest transitioning to `/hunter-map`
