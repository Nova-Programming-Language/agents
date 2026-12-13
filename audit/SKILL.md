---
name: audit
description: Audit finished work against its brief, plan and architecture docs, appending the verdict to AUDIT.md; use after implementation, before commit. Not for drafts or plans (use critique).
---

# Audit

## Dimensions

Every audit evaluates three dimensions, with criteria in
`references/structural-checks.md`. A finding blocks unless it is under
Patterns or Function Size; those are notes. Any blocking finding fails the
audit.

1. **Functional** — does the code meet every acceptance criterion and the
   rest of the brief? (Completeness)
2. **Structural** — architecture, repairs, abstraction, semantic families,
   patterns, function size, integrity, refactoring, scope
3. **Forward impact** — does this help or hinder upcoming work?

A repair is clean only when it sits in the component whose contract was
violated — even when every test passes. See `../references/failure-attribution.md`.

Never certify a tested subset while original acceptance criteria remain.
Report one truthful state: `scaffolded`, `implemented-but-not-exposed`,
`exposed`, or `release-verified`. Only the last counts as fully complete.

### When the design needs work, not the code

An audit may conclude that the design needs work rather than the code: the
code follows the design, or cannot be fixed site by site, because the design
lacks a component, a single home for a decision, or a rule. Say so in the
verdict and name the area of the design; do not convert it into a list of
site fixes.

Recurring problems in the same area are a sign the design needs to be
reconsidered. When findings in one component or one decision recur across
audits or fix rounds — the same class reopened, new sites of an old class,
or each fix breaking a neighbour — treat the recurrence itself as a finding:
name the area, the audits it recurred in, and the structural cause, and set
the remedy to design. Read the component as a whole for this, not only the
diff or one file at a time.

### Pre-existing problems

A problem counts against this change unless the approved brief, design or
rule text already allowed it *and* it was present at the last audited close of
the code that owns it (the project's recorded base if none). Never compare
against the previous fix round's commit. A pre-existing problem goes to its
owner's class (structural-checks, "Prior Classes") and does not block this
change.

## Inputs

0. Read `references/structural-checks.md` and `references/audit-template.md`
   before evaluating.
1. **What was asked** — BRIEF.md, commit message, or user description
2. **What changed** — the diff from the base to the working tree; find the
   base and pick a depth per `references/scope-and-depth.md`.
   Depth never skips an audit: small changes are where shortcuts hide.
3. **What comes next** — PLAN.md's milestones after this one, or user context
4. Read when present: PROJECT.md "Shared Semantic Families" and "Owning
   Components" only

## Output

Append a dated section to `project-notes/<slug>/AUDIT.md` (standalone:
`project-notes/fix-<issue-or-branch>/`) per `references/audit-template.md`.
The audit reports findings only: it never fixes code, and AUDIT.md is the
only file it writes. To spawn it as an agent, use
`references/audit-prompt.md`.
