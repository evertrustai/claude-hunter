---
name: hunter-api
description: Start API security audit
---

# /hunter-api

Start an API security audit. Load API-specific skills based on the API type.

## Instructions

1. Ask the user for API details:
   - Type: REST, GraphQL, gRPC, WebSocket, SOAP
   - Auth: JWT, OAuth, API key, session, none
   - Documentation: OpenAPI/Swagger, GraphQL schema, manual
2. Load skills based on API type:
   - Always: `api/api-01-spec-ingestion`, `api/api-03-auth-profiling`
   - REST: `api/api-04-bola`, `api/api-06-mass-assignment`, `api/api-07-bfla`
   - GraphQL: `api/api-32-graphql`
   - gRPC: `api/api-16-grpc`
   - WebSocket: `api/api-17-websocket`
   - JWT auth: `api/api-29-jwt`, `auth/auth-01-jwt`
   - OAuth: `api/api-30-oauth`, `auth/auth-02-oauth-oidc`
3. Walk through OWASP API Top 10:
   - API1: Broken Object Level Authorization (BOLA)
   - API2: Broken Authentication
   - API3: Broken Object Property Level Authorization
   - API4: Unrestricted Resource Consumption
   - API5: Broken Function Level Authorization (BFLA)
   - API6: Unrestricted Access to Sensitive Business Flows
   - API7: Server Side Request Forgery (SSRF)
   - API8: Security Misconfiguration
   - API9: Improper Inventory Management
   - API10: Unsafe Consumption of APIs
4. Test injection points: `api/api-10-sqli`, `api/api-11-nosql-injection`, `api/api-12-xxe`
