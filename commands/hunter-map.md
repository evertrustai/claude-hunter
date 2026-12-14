---
name: hunter-map
description: Map attack surface and prioritize entry points
---

# /hunter-map

Map the application's attack surface and prioritize entry points for hunting.

## Instructions

1. Load these skills:
   - `methodology/application-archetypes`
   - `methodology/application-model-builder`
   - `methodology/attack-path-builder`
   - `methodology/injection-surface-mapper`
2. Build an application model:
   - Authentication mechanisms
   - Authorization model (RBAC, ABAC, etc.)
   - Data flow (user input → processing → storage → output)
   - API surface (REST, GraphQL, WebSocket, gRPC)
   - Third-party integrations
   - File upload/download paths
   - Admin/privileged functionality
3. Rank entry points by:
   - Attack surface size
   - Complexity of security controls
   - Historical vulnerability patterns for the technology
   - Business impact if compromised
4. Output a prioritized list of what to hunt first
5. Suggest specific `/hunter-*` commands for the top targets
