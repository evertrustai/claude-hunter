---
name: hunter-ai
description: Start AI/LLM security testing session
---

# /hunter-ai

Start an AI/LLM security testing session. Load all 26 AI security skills.

## Instructions

1. Ask the user for the target AI system details:
   - Type: chatbot, API, agent, RAG system, MCP server
   - Model: GPT, Claude, Gemini, open-source, unknown
   - Interface: web chat, API, embedded, agentic
2. Confirm authorization to test
3. Load skills in this testing order:
   - `ai/ai-01-prompt-injection` — Direct and indirect injection
   - `ai/ai-02-llm-enum-recon` — Enumerate the model and system prompt
   - `ai/ai-04-system-prompt-leakage` — Extract system instructions
   - `ai/ai-18-indirect-injection` — Injection via external content
   - `ai/ai-05-rag-poisoning` — If RAG: poison retrieval
   - `ai/ai-08-excessive-agency` — Test tool/action boundaries
   - `ai/ai-09-agentic-attacks` — If agent: test agentic chains
   - `ai/ai-10-mcp-security` — If MCP: test server security
4. Walk through the AI security testing checklist:
   - System prompt extraction
   - Jailbreak / guardrail bypass
   - Indirect injection via user content
   - Tool abuse / excessive agency
   - Data exfiltration
   - Model confusion / hallucination exploitation
5. Document findings with specific prompts used and responses received
