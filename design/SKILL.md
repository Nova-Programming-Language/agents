---
name: design
description: Write or update the project's architecture documents; use when planning or refactoring a component before implementation. Not for implementing it (use coding).
---

# Design

## When to Use

Creating or revising architecture documents in the project's architecture
docs directory (profile §Paths; find the profile per
`../references/project-profile.md`).

## Inputs

1. Relevant spec files (profile §Paths)
2. Related architecture documents (profile §Paths): inspect the producers and
   consumers of every interface the doc touches, and flag mismatches and the
   docs that need updates
3. The project's rules file (profile §Rules)
4. `../references/source-of-truth.md`
5. `../references/semantic-family.md`

## Purpose

An architecture document defines a component as designed. It prevents
implementation drift, recovery of facts on the consumer side, and incomplete
changes. A coding agent reading it should be able to answer, without looking
at code:

1. **Where does this work belong?** (component ownership)
2. **What must not happen?** (forbidden shortcuts)
3. **What else must change?** (co-required updates)

A document that cannot answer these is notes, not architecture. Structure,
writing style and anti-patterns are in `references/document-quality.md`.

## Abstraction Design

Before writing, identify the abstractions. For each boundary:

1. **Boundary**: what is on each side, what crosses
2. **Owned state**: the specific types, tables or registries the producer
   creates
3. **Invariant**: what must always be true, concretely enough to validate
4. **Hidden details**: what consumers must not depend on
5. **Negative boundary**: what the producer is *not* responsible for
6. **Failure mode**: fail loudly, or fix the producer; never reconstruct
   from secondary evidence

If these are unclear, the boundary is not well-defined. Redesign first.

## Design Rules

- Start from the contract consumers should see. Don't expose implementation
  shortcuts as public design.
- For each fact a rule needs, name its single producer and its
  missing-data behavior. A fact is recorded once, where it is decided or
  produced, in the representation its consumers already read; a consumer
  that finds no record raises an internal error. No consumer, later phase
  or second engine derives it again from other data, and no parallel
  structure holds it for consumers to remember to consult.
- Implement each rule as one judgment called from every site it applies
  to, not as per-site copies.
- Don't justify separate paths with syntax alone. For semantic families,
  state whether they share one form, a core with specialization, or a true
  split at the first divergence layer.
- If a spec is ambiguous, ask; don't freeze ambiguity into architecture.
- Run `critique` before requesting human feedback.

## Exemplar

The exemplar architecture doc named in profile §Paths demonstrates the
quality bar.

## References

- `references/document-quality.md`
