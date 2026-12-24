# BRIEF.md Template

The briefing agent writes `project-notes/<slug>/BRIEF.md`.

**What a brief holds.** Only what is specific to this work: the design
sections it implements (cited, not restated), measured facts the design does
not contain, the rulings that apply (cited), acceptance (gate, thresholds,
stop rules), and the project's test tools by tier. It restates no skill,
profile or design text, and gives no implementation order: structure comes
from the design, process from the skills. If the design does not state a
construct's semantic family and shared core, stop and send it to `design`
before writing the brief.

One brief = one cohesive milestone outcome. Keep co-required branches,
engines, and lifecycle work together when they form one public contract.
Do not reduce the approved outcome merely to make a smaller brief.

## Scope validation

Split only when measurements establish independent root causes or each result
is independently auditable and releasable. Time, file count, context size,
component count, or one failing test is insufficient. Never invent `a`/`b`,
pilot, cleanup, or follow-up phases; propose a split to the orchestrator and
preserve the original acceptance criteria until approved.

## Size by risk and reward

Milestones that are too small slow progress: each one costs another brief,
audit and gate. Milestones that are too large make a failure hard to trace to
its cause. Split one only where the split makes failures traceable in a way
the single milestone could not. Within a milestone, the worker keeps each
concern a separable change and runs its owning tests after each, so a later
failure traces to one concern. Each worker commits its own edits; the
milestone is accepted after the audit.

## Agent handoffs

Estimate the size of the change. If it is more than one implementation agent
can carry through its gates, plan the handoffs in the brief: agents run one
after another on the same branch, each with its own edits, checks and a full
gate at its end, and the milestone gets one audit after the last. A handoff
is not a split: the outcome and acceptance criteria stay the milestone's. Do
not divide a planned handoff further.

## Template

```md
# Task Brief: [milestone name]

## Objective

[One sentence: what this milestone achieves and why.]

## Acceptance Criteria

[Numbered, verifiable. Exact command, expected output, or observable behavior.]

1. ...

For a broad public contract, reference its completion-matrix rows. Include
success/failure behavior, all promised engines/surfaces, lifecycle, and
packaging. A subset cannot satisfy the original criteria.

## Relevant Files

- `path/to/file` — [role: defines X / implements Y / tests Z]

## Implementation Approach

[Key steps from PLAN.md. Each step should map to roughly one function.
If a step needs "and" or "then" joining unrelated concerns, split it.
If the architecture doc has a matching Common Change Pattern, list the
co-required component updates here.]

1. ...

## Constraints

- Design decisions, forbidden approaches, dependencies, files not to modify
- Naming conventions — note existing patterns and flag inconsistencies

## Validation Tiers

- [tool or command]: targeted | exhaustive
- Name every test tool this work uses. Tiers and when each runs follow
  `../../regressions/SKILL.md`, "When to Run What"; for each tool, state what
  its run can show that is not already known.

## Done When

- [ ] [command] produces [expected output]
- [ ] [behavior] is observable via [method]
- [ ] no production placeholder, unconditional unsupported branch, empty
  success, ignored error, or promised-but-unreachable path remains

## Components to Complete

[One row per component this milestone builds or refactors, in the order to
complete them, per `../../coding/SKILL.md`, "Architecture-Driven Work".]

| Component (design section) | Invariants not yet held | Consumers left | Replaces (if anything) |
|---|---|---|---|

## Behavioral Inventory (refactoring only)

[Required when moving, extracting, or consolidating code. List every
discrete behavior from the caller/user perspective. Cross-reference test
coverage: "covered by `test_name`" or "no test coverage".]

- [ ] [behavior] — in `path/to/old.ext` (~lines N-M)

## Abstraction Context

[Read architecture doc and neighboring modules. List existing abstractions
this milestone touches with health assessment.]

### Existing abstractions

- `path::to::abstraction` — [what, who calls it]
  - Health: [complete | incomplete | leaky | duplicated by X]

### Requirements for this milestone

- **Must use**: [abstraction] — do not reimplement
- **Must extend**: [abstraction] to cover [new case]
- **Must not duplicate**: [concept] already has [abstraction]
- **Must fix**: [abstraction] (only if in scope)

[Default is inline code — only abstract when multiple call sites exist.]

## Attribution Context

[Which components this milestone sits between, and which suite proves each.
A worker that knows the layer below it is green at a named commit can localize
its own failures instead of guessing. Fill this from the failure-attribution
reference.]

- Layer below: [component] — proven green by [command] at [commit]
- Layer above / consumers: [component] — proven by [command]
- Boundary fixtures this milestone owns: [producer-side test],
  [consumer-side test]
- Out-of-scope components: [list] — defects here are filed and reported as
  blockers, never worked around in this milestone's code

## Declared Regressions

[Must be declared BEFORE implementation. Each names a resolving milestone.]

- [ ] `[test]` will regress because [reason]. Resolved by: [M#].

If none: "None."

## Open Questions

[The orchestrator resolves these before launching implementation by
rewriting the sections each answer changes and deleting the question. Do
not append an answers section. An answer that arrives after launch goes to
the running agent as a dated note, and is written into the body before the
next agent reads the brief.]
```
