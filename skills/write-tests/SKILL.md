---
name: write-tests
description: Use when the user asks to write, add, or improve tests for existing code or a new feature.
---

# Write Tests

## Steps
1. Detect the existing test framework, folder layout, naming, and style. Follow them exactly.
2. Read the code under test and list its behaviors.
3. Write tests for: the normal path, edge cases, error cases, and boundary values.
4. Run the tests and fix failures caused by the tests themselves.

## Rules
- One behavior per test, with a clear descriptive name.
- Arrange, Act, Assert structure.
- Mock only external boundaries (network, database, clock), not the code under test.
- Tests must be deterministic: no random data or time dependence without control.
- If a test fails because of a real bug, report it instead of changing the test to pass.
- Do not add a new test framework unless the project has none.