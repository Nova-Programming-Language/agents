# Structural Checks

Evaluate the diff and surrounding code across these categories. Which checks
run depends on the depth chosen per `scope-and-depth.md`.

**What to demand**: the test tiers in `../../regressions/SKILL.md`, "When to
Run What". Do not demand exhaustive runs between commits or checkpoints.

## Architecture

Find the governing doc for every changed path per
`../../references/architecture-docs.md` and record which docs you used. A doc
gap makes this section `unverified — doc gap`, never clean.

- **Component ownership**: does the diff put logic in the component that
  owns that behavior? Code in a component whose **Not responsible for**
  callout names that behavior is in the wrong place.
- **Boundary correctness**: are layer, module, and directory boundaries
  respected? Flag new cross-boundary dependencies.
- **Change pattern completeness**: find the matching pattern in the
  architecture document's Common Change Patterns section and verify every
  listed component was updated — missing updates are the most common cause
  of incomplete work. Flag a change with no matching pattern as missing doc
  coverage.
- **Architectural intent**: does the implementation use the mechanism the
  brief and plan specify? Hardcoded values, direct access, fallback to a
  legacy path, or wrapping instead of migrating are findings even when tests
  pass. For migrations, verify the old path is removed, not supplemented.
- **Invariant preservation**: for each touched component, check its stated
  **Invariant** callouts still hold. Flag weakened invariants (e.g., a
  fallback where the architecture says "fail loudly") even if tests pass.
- **Component completeness**: each component the brief lists does everything
  its document says and holds every invariant, except what the plan assigns to
  a named milestone. Search for consumers that bypass it by searching for,
  rebuilding or guessing what it already decided. A missing part or a bypass
  is a blocking finding, even when all tests pass.
- **Doc currency**: if the diff moves ownership, changes a boundary or
  invariant, adds a change type with no Common Change Pattern, or adds, moves,
  or deletes paths the architecture map covers, the governing doc or map is
  updated in the same change. A missing update is a finding.

## Repairs

Applies when the diff fixes a failure. Read the diagnosis (commit message,
STATUS.md, or BRIEF.md). Reasoning and wrong-layer patterns are in
`../../references/failure-attribution.md`.

- **Placement**: the fix sits in the component whose contract was violated,
  even if a fix elsewhere turns the test green. The tell: the diff changes a
  component the diagnosis never named.
- **Root cause**: the diff's causal chain reaches an identifiable root cause,
  recorded in STATUS.md or the commit message. Symptom suppression and
  batched unrelated changes are findings.
- **Class coverage**: name the rule the defect violated and list every site
  in the codebase (not just the diff) that enforces or depends on it. An
  uncovered site in the class is a finding; several independent
  implementations of one rule are a finding.
- **Regression test layer**: the test pins the violated contract in the
  owning component, not the symptom where it surfaced. If not, name the
  component it belongs in.
- **Recorded**: a fix to another component's defect has a diagnosis, issue,
  or declared-regression record. Absorbing it unrecorded is the finding, even
  if the repair is correct.

## Prior Classes

Every audit. A class is the rule violated plus the fact or check that has no
single home; name both. The prompt lists prior blocking classes from this step
and earlier steps.

- A finding with the same rule and fact as a prior class is **no single
  home**: a structural blocker whose remedy is design, not another site.
- Several independent implementations of one rule block on a first audit
  too.
- In a re-audit, probe every axis of each prior class, not only the flagged
  forms.

## Abstraction

If BRIEF.md has an Abstraction Context section, verify each requirement.
If not, apply the checks below and flag the missing section.

- **Brief requirements**: for each must-use/must-extend/must-not-duplicate/
  must-fix item, verify compliance. Grep for the abstraction in new code.
- **Missing**: semantically similar code in the diff and neighboring files
  that should share a generic, function, or trait.
- **Incomplete**: callers doing extra work around an abstraction (unwrap-
  rewrap, nil-check-then-call, conditional bypass). The repeated work
  belongs inside the abstraction.
- **Leaky**: diff accesses struct fields, internal state, or representation
  details of a type that has a public interface.
- **Duplicative**: new function/trait/module that overlaps an existing one
  (similar names, same input/output shape, overlapping responsibility).
- **Over-abstraction**: single-call-site abstractions that add indirection
  without reuse or clarity. One-time helpers that would be clearer inline.

## Semantic Families

Constructs that share meaning at some layer (see
`../../references/semantic-family.md`).

- Do shared-path constructs stay unified? Flag new special cases that
  should go through a shared path.
- If paths split, is the divergence justified by different observable
  semantics, not just syntax?

## Patterns (notes)

- New code follows established conventions (error handling, naming, control
  flow, data access, test organization).
- Names: generic (`data`, `tmp`, `manager`), misleading, non-predicate
  booleans. Comments: restating code, missing *why*, stale, new TODO/FIXME.

## Function Size (notes)

Over ~50 lines with mixed concerns, 3+ nesting levels, comment-delimited
phases, one function for several brief steps, or 5+ parameters: note a split.
A long match with 1–3 lines per arm is fine.

## Completeness

- **Brief coverage**: every BRIEF.md acceptance criterion, approach step,
  done-when condition and listed file is accounted for; verify STATUS.md
  "Done" claims against the diff.
- **Completion matrix**: for broad public contracts, every applicable cell of
  the plan's matrix (`../../project-creation/references/plan-template.md`) or
  an equivalent inventory; classify per `../SKILL.md`'s truthful states.
- **No deferral**: unfinished work needs a verifiable blocker or explicit
  user descoping (`../../orchestrate/references/brief-template.md`, "Size by
  risk and reward").
- **Placeholders**: search for TODO/unimplemented markers, placeholder
  panics, unconditional unsupported or empty-success results, ignored errors
  and test-only dispatch, then read the control flow. Acceptable only outside
  the committed public contract and unreachable from it.

## Integrity

Code that appears to work but hides problems:

- **Shortcuts**: string matching, heuristics, hardcoded values or test-only
  branches where the architecture names a source.
- **Silent failures**: swallowed errors, default-on-failure, catch-alls.
- **Cover-ups**: checks that hide an upstream contract violation, clamping,
  wrapping buggy code; changed test expectations not shown to be correct.
- **Error paths**: new error conditions without tests; generic messages.

## Refactoring Integrity

Applies when code moves between components; it should reduce lines, and a
net addition is a finding.

- **Behavioral inventory**: each BRIEF.md item exists and is reachable at
  the new location; flag a refactor with no inventory.
- **Deletion balance**: each deleted block has its addition or a stated
  removal.
- **Caller updates**: call sites and consumers are updated; dead code at the
  new location means dropped behavior.

## Scope

- Files outside BRIEF.md scope: flag drive-by refactors and unrelated fixes.
- Formatting churn: flag formatting-only changes to lines not otherwise
  modified, and any formatter run beyond the files the task touched, against
  the formatting rules in `../../coding/SKILL.md`, "Implementation Rules".
