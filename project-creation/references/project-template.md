# PROJECT.md Template

```md
# Project Backbone

## Summary

- problem:
- intended outcome:

## Current Lifecycle Stage

- requirements | architecture | implementation_plan | implementation | validation

## Required Links

- PRD:
- Architecture docs:
- Implementation plan:

Use `N/A` with a reason when a link does not apply.

## Acceptance Criteria

- AC1:
- AC2:

## Completion Semantics

- `scaffolded`: declarations or structure exist; behavior is incomplete
- `implemented-but-not-exposed`: all committed branches work internally but
  are not public
- `exposed`: the independently usable public boundary and all promised
  branches are implemented and tested
- `release-verified`: all acceptance criteria, completion-matrix cells, package
  checks, and final regression gates pass

Only `release-verified` may be reported as fully complete.

## Delivery Context

### Affected Command Surfaces

- [one line per surface listed in profile §Command surfaces]:

Mark `yes`, `no`, or `N/A` and add short notes when useful.

### Authoritative Sources

- spec docs:
- architecture docs:
- contract docs:
- project-specific sources (profile §Delivery checks):

### Observable Semantic Change

- user-visible behavior changing:
- behavior that must remain unchanged:

### Missing-Data / Invalid-State Behavior

- what must fail loudly:
- where fallback is forbidden:

### Design Sections in Scope

- [design doc, section]: the semantic families, shared cores and divergence
  points this project implements (cited, not restated)

## Review Gates

- Architecture draft critique: pending | ready_for_human_review | revise_before_human_review | N/A
- Architecture human feedback: pending | received | acted_on | N/A
- Implementation plan critique: pending | ready_for_human_review | revise_before_human_review | N/A
- Implementation plan human feedback: pending | received | acted_on | N/A

## Scope

- In scope:
- Out of scope:

## Owning Components

- [components from the architecture map (profile §Paths) that own this work]

## Locked Decisions

- decision:
- Spec rulings are recorded in the decision record (profile §Decisions), not
  here; list here only the project's own scope and approach decisions.

## Open Questions / Blockers

- blocker:
- question:

## Validation Proof Summary

- exact commands:
- cross-surface checks:
- negative checks:
```
