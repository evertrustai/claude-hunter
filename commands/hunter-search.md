---
name: hunter-search
description: Search skills by keyword or vulnerability class
---

# /hunter-search

Search the Claude Hunter skill catalog by keyword, vulnerability class, or category.

## Instructions

1. Take the user's search query
2. Search across:
   - Skill names
   - Skill descriptions (from frontmatter)
   - Category names
   - Vulnerability class names
3. Return matching skills with:
   - Skill name
   - Category
   - One-line description
   - File path
4. If no exact match, suggest related skills
5. Offer to load any matching skill directly

## Example

```
User: /hunter-search ssrf
Results:
  api/api-13-ssrf       — SSRF detection, bypass, and exploitation for APIs
  web/web-27-ssrf       — Server-side request forgery full methodology
  hunt/hunt-ssrf        — SSRF hunting workflow from disclosed reports
  cloud/aws-metadata-ssrf-exploitation — AWS metadata SSRF to credential extraction
  cloud/aws-imdsv2-ssrf-bypass — IMDSv2 bypass techniques for SSRF
  ai/ai-data-extraction-via-ssrf — AI-specific SSRF data extraction
```
