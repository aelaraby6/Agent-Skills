---
name: query-optimization
description: Use when the user has a slow query, slow endpoint, N+1 problem, high database load, or asks to review database access code for performance.
---

# Query Optimization

## Steps
1. Measure first. Get the actual query, timing, and row counts. Do not guess.
2. Run the database's explain tool (`EXPLAIN ANALYZE` or equivalent) and read the plan.
3. Identify the cause: missing index, full scan, N+1, over-fetching, bad join, or lock contention.
4. Fix the cause with the smallest change.
5. Measure again and report before and after.

## Common fixes
- **N+1:** load related data with a join or a batched query instead of a query per row.
- **Missing index:** add one matching the query's filter and sort order. Mention write cost.
- **Over-fetching:** select only needed columns and paginate.
- **Repeated work:** cache results or move work out of loops.
- **Large offsets:** use keyset (cursor) pagination.

## Rules
- Do not add indexes blindly. Each one slows writes and uses space.
- Do not change query results. Behavior must stay identical.
- State clearly if the improvement is an estimate rather than measured.