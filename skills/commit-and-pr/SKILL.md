---
name: commit-and-pr
description: Use when the user asks to write a commit message, commit changes, or write a pull request title and description.
---

# Commit and PR

## Commit messages
Use Conventional Commits:

`type(scope): short summary`

Types: feat, fix, docs, style, refactor, perf, test, chore.

Rules:
- Summary in imperative mood, under 72 characters, no trailing period.
- Body (optional) explains why, not what.
- One logical change per commit. If the diff mixes concerns, suggest splitting it.
- Read the actual diff (`git diff --staged`) before writing. Never guess.

## Pull request description
Structure:
1. **Summary:** what changed and why, in 2-3 sentences.
2. **Changes:** short bullet list.
3. **How to test:** exact steps.
4. **Notes:** breaking changes, migrations, follow-ups.

Never commit or push unless the user explicitly asks.