---
name: security-audit
description: Use when the user asks for a security review, vulnerability check, or to find exposed secrets and risky dependencies in a project.
---

# Security Audit

## Checks
- **Secrets:** API keys, tokens, passwords, private keys in code, config, and git history.
- **Injection:** SQL, command, template, and path traversal.
- **Input handling:** missing validation and sanitization, unsafe file uploads.
- **Auth:** missing checks, weak session handling, insecure password storage.
- **Dependencies:** outdated or known-vulnerable packages (use `npm audit`, `pip-audit`, or similar).
- **Config:** debug mode on, permissive CORS, missing HTTPS, overly broad permissions.
- **Data exposure:** sensitive data in logs or error messages.

## Output
For each finding: severity (Critical/High/Medium/Low), location, why it matters, and how to fix it.

## Rules
- Never print full secret values. Show only the first few characters.
- Only analyze the user's own code. Do not write exploits.