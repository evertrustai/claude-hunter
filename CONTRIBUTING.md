# Contributing to Claude Hunter

## Adding a New Skill

### Directory Structure

```
skills/<category>/<skill-name>/
└── SKILL.md
```

### Frontmatter Standard

Every `SKILL.md` must start with YAML frontmatter:

```yaml
---
name: skill-name
description: "One-line description of when this skill should trigger"
category: web|api|ai|cloud|mobile|auth|hunt|recon|tools|methodology|reporting|web3|specialty
domain: security-domain
triggers:
  - "keyword that should auto-load this skill"
  - "another trigger phrase"
phase: recon|map|hunt|validate|report
---
```

### Skill Quality Bar

Before submitting a skill, verify:

- [ ] **Real-world tested** — Based on actual testing experience or disclosed reports, not theoretical knowledge
- [ ] **Actionable** — Contains specific detection patterns, payloads, or steps a hunter can follow
- [ ] **Reproducible** — Any PoC template can be followed by someone with zero prior context
- [ ] **Scoped** — Covers one attack surface or technique, not a broad overview
- [ ] **No boilerplate** — No OWASP introductions, no "validate user input" generic advice
- [ ] **Bypass tables** — If applicable, includes filter/WAF bypass techniques
- [ ] **Report section** — Ends with a report template or finding structure

### Skill Structure (Recommended)

```markdown
# Title

## Shortcut
Quick 3-5 step attack flow for experienced hunters.

## Detection
How to identify if the target is vulnerable. Confirm probes, indicators.

## Attack Methodology
Step-by-step exploitation. Include specific payloads and commands.

## Bypass Techniques
Table of common filters/defenses and how to bypass each.

## Chaining
How to chain this finding with other vulnerabilities for higher impact.

## Report Template
Pre-structured finding report with sections for:
- Title, Severity, CVSS
- Description, Steps to Reproduce
- Impact (proven, not theoretical)
- Remediation
```

## Pull Request Process

1. Fork and create a branch: `feat/skill-name` or `fix/skill-name`
2. Add your skill in the correct category directory
3. Ensure frontmatter is complete and accurate
4. Test that the skill loads correctly in Claude Code
5. Open a PR with:
   - What the skill covers
   - What testing it's based on (disclosed reports, personal experience, CTF)
   - Any tools required

## Code of Conduct

- Skills are for authorized testing only
- Do not include credentials, tokens, or private target information
- Do not include tools or techniques designed solely for malicious use
- Respect responsible disclosure timelines
