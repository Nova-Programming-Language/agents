# Draft Critique Checklist

Use for architecture drafts and implementation plans before human review.
Read `../../references/delivery-checks.md` first for multi-session
projects. Read `../../design/references/document-quality.md` for standards.

## Architecture Drafts

### Structure
- Executive summary (a few paragraphs, not a one-line purpose statement)?
- Process view or pipeline diagram?
- The project's architecture map has rows for the source paths this doc governs?
- Every component has **Invariant** and **Not responsible for** callouts?
- Common Change Patterns section (not optional)?
- Missing-Data / Forbidden Fallbacks section?

### Prose quality
- Decisions have reasoning (why, what breaks when violated)?
- Component descriptions in prose paragraphs, not keyword bullets?
- Invariants explained with enough context for edge cases?
- Boundaries justified by what changes independently?

### Abstraction design
- Each boundary has: owned state, invariant, hidden details, negative
  boundary, failure mode?
- "Not responsible for" clear enough to prevent misplaced logic?

### Semantic families
- List the constructs the doc covers and group them into semantic families
  (`../../references/semantic-family.md`).
- Each family states one shared core, once; every form cites it and states
  only where it diverges — the layer and the observable reason.
- A form that restates the core, or a family with no stated core, is a high
  finding.
- Run this over the whole document even when the review is scoped to a diff:
  a diff can be locally consistent and still add a parallel path.

### Technical completeness
- Contract definition, affected command surfaces, authoritative doc links
- Source-of-truth ownership, required-data behavior, loud-failure behavior
- Project contract / runtime / backend implications (profile §Delivery checks)
- No fallback-friendly wording, no syntax-shaped special casing
- Divergence points, validation/invariants, cross-surface parity
- Realistic phase sequencing

## Implementation Plans
- Milestones sized and sequenced correctly
- Milestones follow the design's semantic families: a family's shared core
  lands, complete, before any of its forms; no family's core is built in
  parts across milestones
- Cohesive milestones, split only per
  `../../orchestrate/references/brief-template.md`, "Scope validation" and
  "Size by risk and reward"
- Cross-command impact, affected surfaces, authoritative links
- Completion matrix for broad public contracts: success/failure,
  engines/surfaces, lifecycle, packaging, and truthful state
- Public APIs/configuration are exposed only at a complete independently usable
  release boundary
- Proof as exact commands (not test directories)
- Test tiers per `../../regressions/SKILL.md`, "When to Run What"
- Negative validation, loud-failure validation
- Parity across engines/backends (profile §Delivery checks), build
  prerequisites
- Blocker handling, next-step granularity
- Steps don't imply multi-concern functions

## Verdict

`ready_for_human_review` or `revise_before_human_review`

Record major findings, revisions applied/needed, verdict. If the draft
is strong, say so — don't invent weak findings.
