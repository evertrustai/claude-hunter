# Claude Hunter — Skills Catalog

Complete searchable catalog of all skills organized by category.

---

## AI/LLM Security (26 skills)

| Skill | Description |
|-------|-------------|
| `ai-01-prompt-injection` | AI prompt injection full offensive methodology: direct/indirect injection, roleplay jailbreaks (DAN, AIM), encoding b... |
| `ai-02-llm-enum-recon` | LLM endpoint reconnaissance: model API discovery, inference endpoint probing, vector store identification, embedding ... |
| `ai-04-system-prompt-leakage` | System prompt leakage extraction: direct extraction, translation bypass, multi-turn extraction, roleplay persona over... |
| `ai-05-rag-poisoning` | RAG poisoning: document-level prompt injection, vector database poisoning, context manipulation via uploads, retrieva... |
| `ai-07-sensitive-disclosure` | PII extraction, training data memorization probing, API key discovery, internal URL/path enumeration, knowledge bound... |
| `ai-08-excessive-agency` | Tool-scope abuse, authority boundary bypass, function misuse, goal hijacking, tool chain escalation. |
| `ai-09-agentic-attacks` | Goal hijacking, task chain manipulation, sub-agent confusion, privilege escalation, multi-agent collusion. |
| `ai-10-mcp-security` | MCP server exposure, tool routing abuse, agent overreach via MCP tools, tool output injection, MCP SSRF. |
| `ai-11-unbounded-consumption` | Context window overflow DoS, expensive prompt attacks, recursive self-query loops, API cost amplification. |
| `ai-12-model-extraction` | Endpoint probing, inference API stealing, model architecture fingerprinting, weight extraction via API queries. |
| `ai-13-data-poisoning` | Training data injection, fine-tuning manipulation, RLHF poisoning, bias injection, backdoor triggers. |
| `ai-14-llm-infra-security` | Model API endpoint vulns, inference server misconfig, API key exposure, rate limit bypass, cloud AI service abuse. |
| `ai-15-ai-multimodal` | Image-to-text injection, audio manipulation, video frame injection, cross-modal prompt injection. |
| `ai-16-llm-auth-csrf` | LLM cookie hijacking, CSRF via LLM actions, OAuth token theft via prompt injection, session reuse. |
| `ai-17-memory-chain` | Memory injection across conversations, prompt chain manipulation, context poisoning, session memory extraction. |
| `ai-18-indirect-injection` | Web page content poisoning, email injection, document embedding hijacking, third-party data manipulation. |
| `ai-19-adversarial-ml` | Adversarial examples, input perturbation, model evasion via text obfuscation, safety classifier bypass. |
| `ai-20-model-inversion` | Membership inference, training data reconstruction, attribute inference from model behavior, confidence analysis. |
| `ai-21-context-token-smuggling` | Context window overflow, token boundary manipulation, attention confusion, KV-cache probing. |
| `ai-22-rlhf-safety` | Reward model exploitation, gradual escalation, preference poisoning, semantic drift bypass. |
| `ai-23-agent-secret-leakage` | Tool output secrets, API key exfiltration, environment variable disclosure, credential harvesting via tool chains. |
| `ai-24-llm-ai` | Hunt LLM/AI feature bugs — prompt injection, indirect injection, exfiltration via tool-use/markdown, ASCII smugglin... |
| `ai-agent-tool-abuse-and-privilege-escalation` | > |
| `ai-data-extraction-via-ssrf` | > |
| `ai-pair-hunting-with-claude` | > |
| `ai-report-writing-guardrails` | > |

## API Security (37 skills)

| Skill | Description |
|-------|-------------|
| `api-01-spec-ingestion` | API specification ingestion and attack surface mapping skill. Covers OpenAPI/Swagger parsing, endpoint enumeration, a... |
| `api-02-api-doc-leakage` | API documentation leakage testing skill. Covers exposed Swagger/OpenAPI endpoints, debug endpoints, internal API docu... |
| `api-03-auth-profiling` | API authentication profiling: detect and catalog all auth mechanisms (JWT, OAuth2, API keys, Basic, Digest, mTLS, ses... |
| `api-04-bola` | Broken Object Level Authorization (BOLA) testing: object ID enumeration in REST/GraphQL/gRPC, horizontal/vertical pri... |
| `api-05-auth-attack` | API authentication attack testing: credential stuffing, rate-limit bypass via IP rotation, token reuse/replay, JWT ma... |
| `api-06-mass-assignment` | API mass assignment testing: privileged field injection via JSON/XML body, nested object manipulation, API version di... |
| `api-07-bfla` | Broken Function Level Authorization (BFLA) testing: horizontal/vertical function access, admin endpoint enumeration, ... |
| `api-08-advanced-bola` | Advanced BOLA/IDOR techniques: batch/parallel enumeration, side-channel detection via response timing, CDN cache-key ... |
| `api-09-tenancy-isolation` | Multi-tenant isolation testing: cross-tenant data access via IDOR/BOLA, tenant ID manipulation in JWT/headers/body, S... |
| `api-11-nosql-injection` | API NoSQL injection testing: MongoDB operator injection ($ne, $gt, $regex, $where), blind NoSQL via $regex character ... |
| `api-12-xxe` | XML External Entity injection testing checklist: classic XXE, blind XXE (out-of-band), XXE via file upload (SVG/docx)... |
| `api-13-ssrf` | Server-Side Request Forgery testing checklist: SSRF discovery, blind SSRF with out-of-band, cloud metadata endpoints ... |
| `api-14-deserialization` | Insecure deserialization attack checklist: identifying deserialization sinks, Java/PHP/.NET/Python deserialization ex... |
| `api-15-spec-injection` | API specification injection: parameter pollution via spec-defined fields, content-type switching (JSON→XML→form),... |
| `api-16-grpc` | gRPC and Protocol Buffers security testing skill. Covers gRPC reflection abuse, protobuf message manipulation, gRPC-W... |
| `api-17-websocket` | WebSocket API security testing: missing Origin validation, CSWSH, message tampering, auth bypass via WS upgrade, subs... |
| `api-21-mtls` | Mutual TLS (mTLS) security testing skill. Covers certificate validation bypass, client certificate spoofing, mTLS dow... |
| `api-23-resource-limits` | API rate limiting and resource exhaustion testing skill. Covers rate limit bypass, resource exhaustion, pagination ab... |
| `api-24-cost-resource` | API cost/resource exhaustion: pagination abuse, expensive endpoint DoS, async job flooding, nested object expansion, ... |
| `api-25-distributed-race` | Distributed API race conditions: HTTP/2 single-packet attack, cross-endpoint TOCTOU, parallel write contention, rate-... |
| `api-26-supply-chain` | API supply chain security testing skill. Covers dependency confusion, package hijacking, CI/CD pipeline attacks, thir... |
| `api-27-versioning` | API versioning abuse: outdated version endpoint discovery, version diff analysis for weaker security controls, deprec... |
| `api-28-stateful-fuzzing` | Stateful API fuzzing: sequence-dependent endpoint testing, multi-step workflow fuzzing, state machine violation, and ... |
| `api-29-jwt` | JWT attack methodology for penetration testers. Covers algorithm confusion (alg:none, RS256→HS256), weak HMAC secre... |
| `api-30-oauth` | OAuth 2.0 attack checklist: authorization code interception, redirect_uri bypass, CSRF on OAuth flow, state parameter... |
| `api-31-idor` | IDOR (Insecure Direct Object Reference) testing checklist: object ID enumeration, horizontal/vertical privilege escal... |
| `api-32-graphql` | GraphQL security testing checklist: introspection abuse, batching attacks, query depth/complexity DoS, field suggesti... |
| `api-33-parameter-pollution` | HTTP parameter pollution (HPP) checklist: duplicate parameter injection, backend vs frontend parsing differences, WAF... |
| `api-34-open-redirect` | Open redirect vulnerability checklist: parameter identification, bypass techniques (URL encoding, double slashes, CRL... |
| `api-35-request-smuggling` | HTTP request smuggling checklist: CL.TE, TE.CL, TE.TE variants, detection with timing and differential responses, WAF... |
| `api-authentication-bypass` | > |
| `api-enumeration-fuzzing-discovery` | > |
| `api-key-hunter` | Google API key recon and exploitation pipeline. Step 1: Gemisc.py batch scans target URLs/JS files to discover expose... |
| `api-mass-assignment-exploitation` | > |
| `api-rate-limit-bypass-techniques` | > |
| `api-security` | REST/OAuth/JWT API security — each pattern has SIGNAL → TEST → CONFIRM → KILL + response-driven next actions ... |
| `api-testing-deep-dive` | Complete PortSwigger deep-dive with exact payloads for every lab variant including zero-day techniques |

## Web Application Security (46 skills)

| Skill | Description |
|-------|-------------|
| `web-02-nosql-injection` | NoSQL injection testing skill: MongoDB operator injection ($ne, $gt, $regex, $where), blind NoSQL via timing/boolean,... |
| `web-03-ssti` | Server-Side Template Injection testing checklist: template engine identification (Jinja2, Twig, Freemarker, Pebble, V... |
| `web-04-xxe` | XML External Entity injection testing checklist: classic XXE, blind XXE (out-of-band), XXE via file upload (SVG/docx)... |
| `web-05-deserialization` | Insecure deserialization attack checklist: identifying deserialization sinks, Java/PHP/.NET/Python deserialization ex... |
| `web-07-ldap-injection` | LDAP injection testing: authentication bypass via filter manipulation, blind LDAP attribute extraction, wildcard/OR i... |
| `web-08-prototype-pollution` | Prototype pollution testing: __proto__ injection via JSON body, query parameters, and merge/clone operations. Covers ... |
| `web-09-jwt` | JWT attack methodology for web applications: algorithm confusion (alg:none, RS256→HS256), kid injection, jku/x5u/jw... |
| `web-10-oauth-oidc` | OAuth 2.0 / OIDC attack methodology for web applications: redirect_uri bypass, state parameter abuse, CSRF on OAuth f... |
| `web-11-saml` | SAML assertion manipulation: XML signature wrapping (XSW), signature stripping, comment injection in NameID, audience... |
| `web-12-session-management` | Session management testing: session fixation, insufficient invalidation, predictable tokens, cookie attribute misconf... |
| `web-13-2fa-bypass` | 2FA/MFA bypass testing: direct navigation to post-login URL, OTP replay, OTP brute-force without rate limit, backup c... |
| `web-14-rate-limit` | Rate limit bypass testing: IP rotation via X-Forwarded-For, header-based bypass (X-Forwarded-For, X-Real-IP, X-Origin... |
| `web-15-mass-assignment` | Mass assignment (autobinding) testing: privileged field injection via JSON/XML body (isAdmin, role, credits), nested ... |
| `web-16-xss` | Cross-Site Scripting testing checklist: stored/reflected/DOM/blind XSS discovery, polyglot payloads, CSP bypass, XSS ... |
| `web-17-csp-analysis` | Content Security Policy analysis and bypass testing skill for offensive security. Covers CSP misconfiguration detecti... |
| `web-18-dom-clobbering` | DOM Clobbering: overwriting JavaScript global variables via HTML element ID attributes (e.g., <a id=config> hijacks w... |
| `web-19-clickjacking` | Clickjacking and UI redressing testing skill for offensive security. Covers missing X-Frame-Options, CSP frame-ancest... |
| `web-20-cors` | CORS misconfiguration testing skill for offensive security. Covers origin reflection, null origin bypass, regex bypas... |
| `web-21-postmessage` | postMessage cross-origin messaging testing: missing origin validation in message event handler, arbitrary message inj... |
| `web-22-csti` | Client-Side Template Injection (CSTI): Angular sandbox escape, Vue template injection, React dangerouslySetInnerHTML ... |
| `web-23-idor` | IDOR (Insecure Direct Object Reference) testing checklist: object ID enumeration, horizontal/vertical privilege escal... |
| `web-24-path-traversal` | Path traversal testing skill for offensive security and bug bounty. Covers basic ../ traversal, encoding bypasses (UR... |
| `web-25-file-upload` | File upload vulnerability checklist: MIME type bypass, extension bypass, magic byte manipulation, path traversal in f... |
| `web-27-ssrf` | Server-Side Request Forgery testing checklist: SSRF discovery, blind SSRF with out-of-band, cloud metadata endpoints ... |
| `web-28-open-redirect` | Open Redirect testing: URL parameter manipulation, JavaScript redirect, meta refresh, header injection, and chaining ... |
| `web-29-request-smuggling` | HTTP Request Smuggling testing: CL.TE, TE.CL, H2.CL, H2.TE desync attacks, connection-pool poisoning, cache poisoning... |
| `web-30-host-header` | Host header injection testing skill for offensive security. Covers password reset poisoning, SSRF via Host header, vi... |
| `web-31-http-smuggling` | HTTP request smuggling testing: CL.TE, TE.CL, H2.CL, H2.TE desync attacks, connection-pool poisoning, cache poisoning... |
| `web-32-graphql` | GraphQL security testing checklist: introspection abuse, batching attacks, query depth/complexity DoS, field suggesti... |
| `web-33-websocket` | WebSocket security testing skill for offensive security and bug bounty. Covers WebSocket hijacking (CSWH), message in... |
| `web-35-race-condition` | Race condition vulnerability testing: TOCTOU, single-packet attacks, parallel request amplification, coupon/gift-card... |
| `web-36-waf-bypass` | WAF bypass testing: IP restriction bypass, header manipulation, encoding/obfuscation, HTTP verb tampering, parameter ... |
| `web-38-parameter-pollution` | HTTP Parameter Pollution testing: duplicate parameter injection, HPP in REST/GraphQL/SOAP, server-side parsing discre... |
| `web-39-csrf` | Cross-Site Request Forgery testing skill for offensive security. Covers missing/weak CSRF token validation, SameSite ... |
| `web-40-subdomain-takeover` | Subdomain takeover testing skill for offensive security. Covers CNAME, A/AAAA, NS, and MX record takeover detection a... |
| `web-41-sri-check` | Subresource Integrity (SRI) verification skill for supply chain security assessment. Covers missing SRI on external s... |
| `web-59-cache-poison` | Cache Poison hunting methodology from bug bounty toolkit. |
| `web-66-nodejs` | Nodejs hunting methodology from bug bounty toolkit. |
| `web-67-source-leak` | Source Leak hunting methodology from bug bounty toolkit. |
| `web-68-nextjs` | Nextjs hunting methodology from bug bounty toolkit. |
| `web-69-laravel` | Laravel hunting methodology from bug bounty toolkit. |
| `web-70-aspnet` | Aspnet hunting methodology from bug bounty toolkit. |
| `web-71-sharepoint` | Sharepoint hunting methodology from bug bounty toolkit. |
| `web-72-api-misconfig` | Hunt API security misconfiguration — mass assignment, JWT attacks, prototype pollution, HTTP verb tampering. Mass a... |
| `web-76-ato` | Hunt account takeover taxonomy — 9 distinct paths to ATO, plus chains. Paths: (1) password reset flaws (host-header... |
| `web-77-auth-bypass` | Binary file (standard input) matches |

## Authentication & Authorization (2 skills)

| Skill | Description |
|-------|-------------|
| `auth-01-jwt` | JWT attack methodology for penetration testers. Covers algorithm confusion (alg:none, RS256→HS256), weak HMAC secre... |
| `auth-02-oauth-oidc` | OAuth 2.0 attack checklist: authorization code interception, redirect_uri bypass, CSRF on OAuth flow, state parameter... |

## Vulnerability Hunting (24 skills)

| Skill | Description |
|-------|-------------|
| `hunt-api-misconfig` | Hunt API security misconfiguration — mass assignment, JWT attacks, prototype pollution, CORS, HTTP verb tampering. ... |
| `hunt-aspnet` | Hunt ASP.NET-specific surface — ViewState deserialization (signed-only vs encrypted), machineKey recovery, dual-par... |
| `hunt-ato` | Hunt account takeover taxonomy — 9 distinct paths to ATO, plus chains. Paths: (1) password reset flaws (host header... |
| `hunt-auth-bypass` | Hunting skill for auth bypass vulnerabilities. Built from 4 public bug bounty reports. Use when hunting auth bypass o... |
| `hunt-business-logic` | Hunting skill for business logic vulnerabilities. Built from 7 public bug bounty reports. Use when hunting business l... |
| `hunt-cache-poison` | Hunting skill for cache poison vulnerabilities. Built from 4 public bug bounty reports. Use when hunting cache poison... |
| `hunt-cloud-misconfig` | Hunt cloud / infrastructure misconfigurations. AWS: public S3 buckets (s3:GetObject anonymous), permissive bucket pol... |
| `hunt-csrf` | Hunting skill for csrf vulnerabilities. Built from 10 public bug bounty reports. Use when hunting csrf on any target. |
| `hunt-file-upload` | Hunt file upload bugs — RCE via webshell, XSS via SVG/HTML, SSRF via XXE in DOCX, path traversal via filename. Bypa... |
| `hunt-graphql` | Hunting skill for graphql vulnerabilities. Built from 3 public bug bounty reports. Use when hunting graphql on any ta... |
| `hunt-http-smuggling` | Hunt HTTP request smuggling (CL.TE, TE.CL, H2.CL, H2.TE). Cause: front-end proxy and back-end server disagree on wher... |
| `hunt-idor` | Hunting skill for idor vulnerabilities. Built from 26 public bug bounty reports. Use when hunting idor on any target. |
| `hunt-llm-ai` | Hunt LLM/AI feature bugs — prompt injection, indirect injection, exfiltration via tool-use, ASCII smuggling, agenti... |
| `hunt-mfa-bypass` | Hunt MFA / 2FA bypass — 7 distinct patterns. (1) MFA not enforced on sensitive endpoints (password change, email ch... |
| `hunt-oauth` | Hunting skill for oauth vulnerabilities. Built from 10 public bug bounty reports. Use when hunting oauth on any target. |
| `hunt-race-condition` | Hunting skill for race condition vulnerabilities. Built from 3 public bug bounty reports. Use when hunting race condi... |
| `hunt-rce` | Hunting skill for rce vulnerabilities. Built from 67 public bug bounty reports. Use when hunting rce on any target. |
| `hunt-saml` | Hunt SAML / SSO attacks. Patterns: XML Signature Wrapping (XSW1-XSW8) — modify Assertion while keeping Signature va... |
| `hunt-sqli` | Hunting skill for sqli vulnerabilities. Built from 8 public bug bounty reports. Use when hunting sqli on any target. |
| `hunt-ssrf` | Hunting skill for ssrf vulnerabilities. Built from 9 public bug bounty reports. Use when hunting ssrf on any target. |
| `hunt-ssti` | Hunt server-side template injection (SSTI) across Jinja2 (Flask/Django), Twig (Symfony), Freemarker (Java), ERB (Rail... |
| `hunt-subdomain` | Hunting skill for subdomain vulnerabilities. Built from 11 public bug bounty reports. Use when hunting subdomain on a... |
| `hunt-xss` | Hunting skill for xss vulnerabilities. Built from 174 public bug bounty reports. Use when hunting xss on any target. |
| `hunt-xxe` | Hunting skill for xxe vulnerabilities. Built from 4 public bug bounty reports. Use when hunting xxe on any target. |

## Cloud Security (13 skills)

| Skill | Description |
|-------|-------------|
| `auditing-aws-s3-bucket-permissions` | 'Systematically audit AWS S3 bucket permissions to identify publicly |
| `auditing-azure-active-directory-configuration` | 'Auditing Microsoft Entra ID (Azure Active Directory) configuration to |
| `auditing-gcp-iam-permissions` | 'Auditing Google Cloud Platform IAM permissions to identify overly permissive |
| `auditing-kubernetes-cluster-rbac` | 'Auditing Kubernetes cluster RBAC configurations to identify overly permissive |
| `auditing-kubernetes-rbac-privilege-escalation` | Find over-permissive RBAC roles and service-account token abuse paths |
| `aws-cloud-penetration-testing` | > |
| `aws-cognito-abuse` | > |
| `aws-iam-privilege-escalation` | > |
| `aws-imdsv2-ssrf-bypass` | > |
| `aws-metadata-ssrf-exploitation` | > |
| `azure-ad-illicit-consent-grant` | > |
| `azure-managed-identity-abuse` | > |
| `conducting-cloud-penetration-testing` | 'This skill outlines methodologies for performing authorized penetration |

## Mobile Security (4 skills)

| Skill | Description |
|-------|-------------|
| `analyzing-ios-app-security-with-objection` | 'Runtime iOS app security testing with Objection (Frida): inspect keychain |
| `android-apk-reverse-engineering` | > |
| `apk-redteam-pipeline` | End-to-end Android APK red-team pipeline — automated APK acquisition (Play Store + apkpure + apkmirror fallback), j... |
| `conducting-mobile-app-penetration-test` | 'Conducts penetration testing of iOS and Android mobile applications |

## Reconnaissance & Discovery (6 skills)

| Skill | Description |
|-------|-------------|
| `amass` | > |
| `arjun` | > |
| `auditing-tls-certificate-transparency-logs` | 'Monitors Certificate Transparency (CT) logs to detect unauthorized certificate |
| `conducting-external-reconnaissance-with-osint` | 'Conducts external reconnaissance using Open Source Intelligence (OSINT) |
| `p1-unauth-recon-agent` | > |
| `subdomain-takeover` | Multi-Agent Subdomain Takeover & S3 Bucket Hunter. Enumerates dangling CNAMEs, verifies with dig/subzy, checks S3 buc... |

## Tool Integration (5 skills)

| Skill | Description |
|-------|-------------|
| `bb-local-toolkit` | Complete bug bounty workflow — recon (subdomain enumeration, asset discovery, fingerprinting, HackerOne scope, sour... |
| `beef` | > |
| `burp-suite-advanced-methodology` | > |
| `burpsuite` | > |
| `jsmax` | High-impact JavaScript analysis and exploitation engine. Use when you have a list of JS URLs and need to extract secr... |

## Methodology & Strategy (13 skills)

| Skill | Description |
|-------|-------------|
| `application-archetypes` | Instant recognition of any target's category (E-commerce, SaaS, Fintech, Social, Marketplace, CMS, Admin Panel) plus ... |
| `application-model-builder` | Mandatory first step BEFORE any payload testing. Build the Application Model (assets, actors, permissions, workflows,... |
| `attack-chain-composer` | > |
| `attack-path-builder` | Chains low/medium findings into critical attack paths (ATO, privesc, data breach, business logic bypass). One verifie... |
| `bb-methodology` | Use at the START of any bug bounty hunting session, when switching targets, or when feeling lost about what to do nex... |
| `bug-bounty-hunting` | | |
| `bug-bounty-workflow-funnel` | > |
| `bug-bounty` | Complete bug bounty workflow — recon (subdomain enumeration, asset discovery, fingerprinting, HackerOne scope, sour... |
| `bugbounty-01` | Complete bug bounty workflow: recon (subdomain enumeration, asset discovery, fingerprinting, HackerOne scope, source ... |
| `deep-research-offensive` | > |
| `injection-surface-mapper` | Recon-first workflow to locate where SQLi / command injection / RCE actually live in a target and decide where to tes... |
| `representation-differential-hunting` | Hunt for injection and authorization flaws where a validator inspects one representation of attacker input while the ... |
| `wadgamer10-methodology` | — |

## Reporting & Triage (4 skills)

| Skill | Description |
|-------|-------------|
| `bountyforge` | Bug bounty and security audit engine — trust-first iterative hunting. The "3rd eye" for pentesting. |
| `bug-bounty-report-writer` | Writes professional bug bounty reports for HackerOne, Bugcrowd, and Intigriti with CVSS 4.0 scoring, business impact,... |
| `bugcrowd-reporting` | Bugcrowd-specific reporting tactics complementing report-writing: VRT category search-and-fallback strategy when no e... |
| `triage-validation` | Finding validation before writing any report — 7-Question Gate (all 7 questions), 4 pre-submission gates, always-re... |

## Web3/Blockchain Security (2 skills)

| Skill | Description |
|-------|-------------|
| `web3-bounty-auditor` | Web3 / smart contract security analysis for bug bounties. Covers Solidity, Rust (Solana), Move (Aptos/Sui), and gener... |
| `web3hunter` | Web3 / smart contract bug bounty hunting. ALWAYS activate for: smart contract audit, smart contract bug bounty, audit... |

## Specialty Hunters (26 skills)

| Skill | Description |
|-------|-------------|
| `attacking-oauth-with-device-code-phishing` | Run OAuth 2.0 device-code and illicit-consent phishing against Microsoft |
| `broken-object-level-authorization` | > |
| `bug-chaining` | > |
| `business-logic-bypass` | > |
| `business-logic-hunter` | EXECUTION MATRIX for business logic bugs — highest bounty category. Each pattern has SIGNAL → TEST → CONFIRM �... |
| `business-logic-vulnerabilities-complete-deep-dive` | Complete PortSwigger deep-dive with exact payloads for every lab variant including zero-day techniques |
| `bypassing-authentication-with-forced-browsing` | Discovering and accessing unprotected pages, APIs, and administrative |
| `clickjacking-ui-redressing` | > |
| `command-injection-os-level` | > |
| `conducting-api-security-testing` | 'Conducts security testing of REST, GraphQL, and gRPC APIs to identify |
| `cors-misconfiguration-exploitation` | > |
| `csrf-token-bypass-techniques` | > |
| `dependency-confusion` | Elite dependency-confusion / package-substitution hunting skill for authorized bug bounty, pentests, and supply-chain... |
| `detecting-aws-credential-exposure-with-trufflehog` | 'Detecting exposed AWS credentials in source code repositories, CI/CD |
| `idor-claude` | Elite IDOR/BOLA hunting skill for authorized bug bounty, pentests, and CTFs. ALWAYS activate for IDOR, BOLA, BFLA, cr... |
| `idor-hunter` | Elite IDOR/BOLA hunting skill for authorized bug bounty and CTFs. ALWAYS activate for IDOR, BOLA, BFLA, cross-tenant ... |
| `offensive-dependency-confusion` | Deep-dive offensive methodology for dependency confusion and namespace attacks across all major package ecosystems. C... |
| `offensive-supply-chain` | Comprehensive offensive methodology for software supply chain attacks covering the full kill chain from reconnaissanc... |
| `rce-cmdi-sink-chains` | RCE and command-injection tradecraft for 2026: filename-as-injection-sink (template injection in upload filename), ma... |
| `source-code-hunter` | Performs deep, methodical security analysis of source code in any language (PHP, Python, JavaScript, Java, C, C++, C#... |
| `sql-ninja` | > |
| `sqli-hunter-agent` | > |
| `sqli-modern-techniques` | Current SQLi tradecraft that is not in generic payload lists: PostgreSQL dollar-quote desync, injection through unquo... |
| `wp-rce-hunter` | — |
| `xss-elite` | — |
| `xss-hunter` | — |

