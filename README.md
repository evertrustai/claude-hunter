<p align="center">
  <img src="assets/claude-hunter-banner.png" alt="Claude Hunter" width="800"/>
</p>

<h1 align="center">Claude Hunter</h1>

<p align="center">
  <strong>The Complete Bug Bounty & Security Research Skill Arsenal for Claude Code</strong>
</p>

<p align="center">
  <a href="#installation"><img src="https://img.shields.io/badge/skills-208-blue?style=flat-square" alt="Skills"></a>
  <a href="docs/skills.md"><img src="https://img.shields.io/badge/categories-13-purple?style=flat-square" alt="Categories"></a>
  <a href="#commands"><img src="https://img.shields.io/badge/commands-16-green?style=flat-square" alt="Commands"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-orange?style=flat-square" alt="License"></a>
</p>

<p align="center">
  <a href="#installation">Install</a> •
  <a href="#quick-start">Quick Start</a> •
  <a href="#skills-catalog">Skills</a> •
  <a href="#commands">Commands</a> •
  <a href="docs/architecture.md">Architecture</a> •
  <a href="CONTRIBUTING.md">Contributing</a>
</p>

---

## What is Claude Hunter?

Claude Hunter transforms Claude Code into a fully-equipped bug bounty hunting companion. It loads **208 battle-tested skills** across **13 security domains** — from AI/LLM security to Web3 smart contract auditing — directly into your Claude terminal or any compatible AI agent.

Skills activate automatically from plain English. Describe what you're hunting, and the right methodology loads.

```
You: "I'm testing this API for BOLA vulnerabilities"
→ Claude loads api-04-bola, api-08-advanced-bola, hunt-idor
→ You get: detection patterns, bypass tables, proof-of-concept templates, report structure
```

### Why Claude Hunter?

| Feature | Claude Hunter | Others |
|---------|--------------|--------|
| **AI/LLM Security** | 27 dedicated skills (prompt injection → model extraction) | 0-2 skills |
| **API Security** | 35+ skills covering OWASP API Top 10 and beyond | Partial coverage |
| **Report-ready output** | Every skill ends with PoC template + report section | Generic advice |
| **Hunting phases** | Skills map to Recon → Map → Hunt → Validate → Report | Flat lists |
| **Tool integration** | Burp Suite, Amass, Arjun, BeEF methodology skills | Standalone tips |
| **Cloud + Mobile** | AWS, Azure, GCP, Kubernetes, Android, iOS | Web-only |
| **Web3** | Smart contract auditing, DeFi bounty methodology | None |
| **Zero config** | One command install, skills auto-trigger on context | Manual loading |

---

## Installation

### Option A: Claude Code Plugin (Recommended)

```bash
/plugin marketplace add evertrustai/claude-hunter
/plugin install claude-hunter@evertrustai
```

Restart Claude Code. All skills and commands load namespaced under `claude-hunter:`.

### Option B: One-Line Install

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/evertrustai/claude-hunter/main/scripts/install.sh | bash
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/evertrustai/claude-hunter/main/scripts/install.ps1 | iex
```

### Option C: Manual Clone

```bash
git clone https://github.com/evertrustai/claude-hunter.git ~/.claude/skills/claude-hunter
```

### Verify Installation

```
You: /hunter-status
→ Claude Hunter v1.0.0 — 212 skills loaded across 13 categories
```

---

## Quick Start

### Start a hunting session
```
You: "Start a bug bounty session on target.com"
→ Loads bb-methodology → walks you through scope check, recon, attack surface mapping
```

### Hunt a specific vulnerability class
```
You: "Hunt for SSRF on this application"
→ Loads hunt-ssrf + web-27-ssrf → detection, bypass, cloud metadata chains, PoC templates
```

### AI/LLM security testing
```
You: "Test this chatbot for prompt injection"
→ Loads ai-01-prompt-injection → direct/indirect injection, jailbreaks, Unicode smuggling
```

### API security audit
```
You: "Audit this REST API for auth issues"
→ Loads api-03-auth-profiling + api-05-auth-attack + api-29-jwt → full auth attack chain
```

### Generate a report
```
You: "Write a bug bounty report for this IDOR I found"
→ Loads report writer → structured report with impact, PoC steps, remediation
```

---

## Skills Catalog

### 13 Security Domains — 212 Skills

| Category | Skills | Coverage |
|----------|--------|----------|
| **AI/LLM Security** | 26 | Prompt injection, jailbreaks, RAG poisoning, model extraction, agentic attacks, MCP security |
| **API Security** | 37 | OWASP API Top 10, GraphQL, gRPC, WebSocket, JWT, OAuth, BOLA/BFLA, injection |
| **Web Security** | 46 | Full OWASP Top 10, framework-specific (Next.js, Laravel, ASP.NET, Node.js, SharePoint) |
| **Hunt Skills** | 24 | Targeted hunting workflows per vulnerability class, built from disclosed reports |
| **Cloud Security** | 13 | AWS, Azure, GCP, Kubernetes — IAM escalation, SSRF metadata, misconfig |
| **Auth & Identity** | 2 | JWT deep-dive, OAuth/OIDC attack chains |
| **Mobile Security** | 4 | Android APK reversing, iOS Objection, mobile pentesting |
| **Recon & Discovery** | 6 | Subdomain takeover, OSINT, certificate transparency, parameter discovery |
| **Tools** | 5 | Burp Suite methodology, Amass, Arjun, BeEF, JSMax |
| **Methodology** | 13 | Bug bounty workflow, attack chaining, application modeling, threat mapping |
| **Reporting** | 4 | Report writing, triage validation, platform-specific formatting |
| **Web3** | 2 | Smart contract auditing, DeFi bounty methodology |
| **Specialty** | 26 | Business logic, ATO, CORS, CSRF, dependency confusion, supply chain, RCE chains |

> **Full searchable catalog:** [`docs/skills.md`](docs/skills.md)

---

## Commands

| Command | Description |
|---------|-------------|
| `/hunter-status` | Show installed version, skill count, and health check |
| `/hunter-recon` | Start reconnaissance phase for current target |
| `/hunter-map` | Map attack surface and prioritize entry points |
| `/hunter-scan` | Run targeted vulnerability checks |
| `/hunter-validate` | Validate a finding with proof-of-concept |
| `/hunter-report` | Generate a structured bug bounty report |
| `/hunter-triage` | Pre-submission triage — catch report killers before you submit |
| `/hunter-chain` | Build attack chains from individual findings |
| `/hunter-scope` | Check if target/vuln is in scope for a program |
| `/hunter-ai` | Start AI/LLM security testing session |
| `/hunter-api` | Start API security audit |
| `/hunter-cloud` | Start cloud security assessment |
| `/hunter-mobile` | Start mobile app security testing |
| `/hunter-web3` | Start Web3/smart contract audit |
| `/hunter-update` | Check for skill updates |
| `/hunter-search` | Search skills by keyword or vulnerability class |

---

## Architecture

Claude Hunter follows a **5-phase hunting model**:

```
┌─────────┐    ┌─────────┐    ┌─────────┐    ┌──────────┐    ┌──────────┐
│  RECON  │───▶│   MAP   │───▶│  HUNT   │───▶│ VALIDATE │───▶│  REPORT  │
│         │    │         │    │         │    │          │    │          │
│ Scope   │    │ Surface │    │ Attack  │    │ PoC      │    │ Write-up │
│ Recon   │    │ Model   │    │ Execute │    │ Confirm  │    │ Triage   │
│ Enum    │    │ Rank    │    │ Chain   │    │ Impact   │    │ Submit   │
└─────────┘    └─────────┘    └─────────┘    └──────────┘    └──────────┘
     │              │              │               │               │
     ▼              ▼              ▼               ▼               ▼
  recon/        methodology/   ai/ api/ web/   specialty/     reporting/
  tools/        hunt/          cloud/ mobile/  hunt/          methodology/
                               auth/ web3/
```

Skills are **non-linear** — jump between phases as findings emerge. The methodology skills handle routing.

> **Detailed architecture:** [`docs/architecture.md`](docs/architecture.md)

---

## Supported Agents

| Agent | Skills | Commands | Install Method |
|-------|--------|----------|----------------|
| **Claude Code** | Yes | Yes | Plugin or clone |
| **Hermes Agent** | Yes | — | Clone |
| **OpenCode** | Yes | — | Clone |
| **Codex CLI** | Yes | — | Clone |

---

## Authorization & Ethics

Claude Hunter is built for **authorized security testing only**:

- Bug bounty programs (HackerOne, Bugcrowd, Intigriti, YesWeHack)
- Penetration testing with signed scope agreements
- Security research on your own assets
- CTF competitions and security training

**You are responsible** for ensuring you have authorization before testing any target. Skills include scope-checking reminders, but the responsibility is yours.

See [`SECURITY.md`](SECURITY.md) for the full security posture.

---

## Contributing

We welcome new skills, improvements, and bug fixes. See [`CONTRIBUTING.md`](CONTRIBUTING.md) for:

- Skill format and frontmatter standard
- Quality bar for new skills
- Testing and review process

---

## License

Code: [MIT License](LICENSE)

Skills content (methodology, wordlists, detection patterns): [CC BY 4.0](LICENSE-CONTENT)

---

## Credits

Built by [evertrustai](https://github.com/evertrustai)

Inspired by the security research community and the hunters who share their knowledge.

---

<p align="center">
  <strong>Hunt smarter. Report faster. Ship quality.</strong>
</p>
