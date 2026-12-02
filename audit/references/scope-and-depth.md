# Scope and Depth

How an audit decides what changed and how deep to check it.

## Base and diff

Find the base in this order, and record which source it came from:

1. A base commit supplied by the caller (the orchestrator passes one).
2. The base recorded in the project's STATUS.md, BRIEF.md, or PLAN.md.
3. For a single uncommitted fix (the `fix-test` flow): `HEAD`.
4. Otherwise `git merge-base HEAD @{upstream}`. If that fails, stop and ask
   for a base — do not guess.

Audit the working tree, not just commits — work is usually audited before it
is committed:

- `git diff <base>` — committed, staged, and unstaged changes to tracked files
- `git status --porcelain` — untracked files, which `git diff` omits; read
  every new file that belongs to the change

## Depth

Pick a depth, record it and the reason, and run only its checks. Depth never
skips an audit: small changes are where shortcuts hide. When unsure, use full.

| Depth | Use when | Run |
|---|---|---|
| Focused | one component, no public contract or interface change, not a refactor or migration (typically one test fix) | functional criteria, Architecture, Repairs, Prior Classes, Integrity, Scope; Patterns and Function Size on touched lines; forward impact in one line. Skip the completion matrix, Refactoring Integrity and the Abstraction survey of neighbouring files |
| Full | everything else, including a milestone gate, or a focused check that finds a structural problem | every check |
| Re-audit | after a fix round | Prior Classes over every prior finding's class, plus regressions; other checks at focused depth on the fix diff. Never focused alone |
