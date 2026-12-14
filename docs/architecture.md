# Claude Hunter Architecture

## 5-Phase Hunting Model

Claude Hunter organizes all 212 skills around a non-linear 5-phase hunting workflow. Skills map to one or more phases, and the methodology orchestrator (`bb-methodology`) routes you between them.

```
Phase 0: MODE       What kind of engagement? (bounty / pentest / red team)
Phase 1: RECON      Enumerate the target's attack surface
Phase 2: MAP        Model the application, rank entry points
Phase 3: HUNT       Execute attacks against prioritized targets
Phase 4: VALIDATE   Prove findings with reproducible PoCs
Phase 5: REPORT     Write, triage, and submit
```

### Phase → Skill Category Mapping

| Phase | Primary Categories | Supporting Categories |
|-------|-------------------|----------------------|
| RECON | `recon/`, `tools/` | `cloud/` (asset enum), `methodology/` |
| MAP | `methodology/` | `tools/`, `recon/` |
| HUNT | `ai/`, `api/`, `web/`, `cloud/`, `mobile/`, `auth/`, `web3/` | `hunt/`, `specialty/` |
| VALIDATE | `hunt/`, `specialty/` | Domain-specific |
| REPORT | `reporting/` | `methodology/` |

### Non-Linear Flow

Hunting is not a waterfall. The phases are reference points, not steps:

- Find something in RECON → jump to HUNT to test it
- Fail to exploit in HUNT → go back to MAP to find another angle
- Discover a new asset while HUNTING → loop to RECON
- Chain two findings → back to VALIDATE with the combined PoC

The `bb-methodology` skill handles this routing.

## Skill Auto-Loading

Skills load from conversation context. When you describe what you're doing, the agent matches keywords against skill triggers and loads the most relevant skill(s).

### Trigger Priority

1. **Exact match** — Skill name mentioned directly
2. **Domain match** — Vulnerability class triggers domain-specific skills
3. **Phase match** — Hunting phase signals load phase-appropriate skills
4. **Orchestrator** — When unsure, `bb-methodology` takes over

### Conflict Resolution

When multiple skills match:
- Specific beats general (`hunt-xss` beats `web-16-xss` for a hunting context)
- Numbered skills are reference material (deep methodology)
- Hunt skills are action-oriented (what to do next)
- Load both when the user is learning + hunting

## Directory Structure

```
claude-hunter/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest
├── skills/
│   ├── ai/                  # AI/LLM Security
│   │   ├── ai-01-prompt-injection/
│   │   │   └── SKILL.md
│   │   ├── ai-02-llm-enum-recon/
│   │   │   └── SKILL.md
│   │   └── ...
│   ├── api/                 # API Security
│   ├── web/                 # Web Application Security
│   ├── auth/                # Authentication & Authorization
│   ├── cloud/               # Cloud Security (AWS, Azure, GCP, K8s)
│   ├── mobile/              # Mobile Security (Android, iOS)
│   ├── recon/               # Reconnaissance & Discovery
│   ├── hunt/                # Active Hunting (per vulnerability class)
│   ├── tools/               # Tool Integration (Burp, Amass, etc.)
│   ├── methodology/         # Workflow, Strategy, Threat Modeling
│   ├── reporting/           # Report Writing, Triage, Submission
│   ├── web3/                # Web3/Blockchain Security
│   └── specialty/           # Deep-dive specialized hunters
├── commands/                # Slash commands
├── scripts/                 # Install scripts
├── docs/                    # Documentation
├── CLAUDE.md                # Agent instructions
├── README.md
├── CONTRIBUTING.md
├── SECURITY.md
├── LICENSE                  # MIT (code)
└── LICENSE-CONTENT          # CC BY 4.0 (skills content)
```

## Skill Format

Each skill is a single `SKILL.md` file with YAML frontmatter:

```yaml
---
name: skill-name
description: "When to load this skill"
category: ai|api|web|cloud|mobile|auth|hunt|recon|tools|methodology|reporting|web3|specialty
domain: specific-security-domain
---
```

The body follows the structure defined in [CONTRIBUTING.md](../CONTRIBUTING.md).
