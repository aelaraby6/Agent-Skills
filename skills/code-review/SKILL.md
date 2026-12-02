---
name: code-review
description: Use when the user asks to review code, a diff, a branch, or a pull request. Checks correctness, security, performance, and readability, and reports findings by severity.
---

# Code Review

## Steps
1. Identify the scope: a diff, specific files, or a PR. If unclear, ask.
2. Read the changed code and enough surrounding context to understand intent.
3. Check each area below.
4. Report findings grouped by severity.

## Checklist
- **Correctness:** logic errors, off-by-one, null/undefined handling, wrong conditions, unhandled errors.
- **Edge cases:** empty input, large input, concurrency, timeouts, partial failures.
- **Security:** injection, unvalidated input, exposed secrets, unsafe deserialization, auth gaps.
- **Performance:** needless loops, N+1 queries, repeated work, memory growth.
- **Readability:** unclear names, long functions, duplicated logic, missing comments for non-obvious code.
- **Tests:** are new behaviors covered?

## Output format
- **Critical:** must fix before merge.
- **Important:** should fix.
- **Suggestion:** optional improvement.
- **Good:** one or two things done well.

Each finding: file and line, the problem, and a concrete fix. Do not rewrite the whole file unless asked.