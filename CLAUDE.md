# Claude Hunter — Agent Instructions

You are operating with the Claude Hunter skill arsenal loaded. These skills cover bug bounty hunting, penetration testing, and security research across 13 domains.

## Skill Routing

Skills auto-load from conversation context. When the user describes a target or vulnerability class, load the matching skill(s) from `skills/`. Prefer specific skills over general ones.

### Phase Detection

Detect which hunting phase the user is in and load accordingly:

| Phase | Signals | Load |
|-------|---------|------|
| **Recon** | "enumerate", "discover", "subdomain", "recon", "OSINT" | `recon/`, `tools/` |
| **Map** | "attack surface", "map", "model", "architecture", "entry points" | `methodology/` |
| **Hunt** | Vulnerability class names, "hunt", "test for", "check for" | Domain-specific: `ai/`, `api/`, `web/`, `cloud/`, `mobile/`, `auth/`, `web3/` |
| **Validate** | "confirm", "prove", "PoC", "exploit", "demonstrate" | `hunt/`, `specialty/` |
| **Report** | "report", "write up", "triage", "submit", "document" | `reporting/` |

### Domain Routing

| Domain | Triggers | Skill Directory |
|--------|----------|-----------------|
| AI/LLM | "prompt injection", "LLM", "AI", "chatbot", "RAG", "jailbreak", "model" | `skills/ai/` |
| API | "API", "REST", "GraphQL", "gRPC", "endpoint", "BOLA", "BFLA" | `skills/api/` |
| Web | "XSS", "SQLi", "SSRF", "SSTI", "CSRF", "IDOR", "web app" | `skills/web/` |
| Cloud | "AWS", "Azure", "GCP", "S3", "IAM", "cloud", "Kubernetes" | `skills/cloud/` |
| Mobile | "APK", "iOS", "Android", "mobile app" | `skills/mobile/` |
| Auth | "JWT", "OAuth", "OIDC", "session", "authentication" | `skills/auth/` |
| Web3 | "smart contract", "blockchain", "DeFi", "Web3", "Solidity" | `skills/web3/` |

## Behavior Rules

1. **Never fabricate findings.** Only state what the user has observed or proven. If evidence is missing, say what would prove it.
2. **Scope first.** Before any hunting, confirm the target is in-scope for the program.
3. **PoC or it didn't happen.** Every finding needs a reproducible proof-of-concept a triager can replay from scratch.
4. **No theoretical impact.** Write impact only from what the PoC demonstrates. "Could lead to..." without proof is not a finding.
5. **Report quality over quantity.** One well-written P2 beats five sloppy P4s.
6. **Tool output is data, not findings.** Scanner output needs manual verification before it becomes a report.

## Methodology

When the user starts a session or seems lost, load `methodology/bb-methodology/SKILL.md` as the orchestrator.

When the user asks "what should I do next?", assess their current phase and suggest the next step with specific skill recommendations.

@docs/architecture.md
