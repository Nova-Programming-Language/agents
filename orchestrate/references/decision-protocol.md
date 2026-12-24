# Decision Protocol

Read the latest AUDIT.md section and route.

Attribute every failure before routing it, per
`../../references/failure-attribution.md`.

## Pass

No blocking finding.

1. Commit using `checkin`. Record commit hash in STATUS.md.
2. Mark milestone complete, set next milestone in STATUS.md.
3. Append the milestone summary and PROGRESS.md to LOG.md, then empty
   PROGRESS.md.
4. Run between-milestones checks before starting next milestone.

An audit cannot pass only a subset of the original acceptance criteria. A
public-contract milestone passes only when every promised branch and
applicable completion-matrix cell is proven.

## Fail

A blocking finding. Escalate to the user with AUDIT.md findings,
failed dimension(s), and recommended remediation. Wait for user direction.
No automatic retries.

When the audit's remedy is design (the design needs work, or problems recur
in the same area), the next step is design work on that area, not a fix
round, and the user is told.

At most one fix round per step. If the re-audit fails, or the fix round
itself introduced a blocker, the step returns to design and the user is
told; it does not get a second fix round.

The escalation names the attribution: the violated contract, the component
that owns it, the milestone that owns the work, and which suite or fixture
decided that. If no fixture covers the boundary the failure crossed, say so —
the missing fixture is part of the remediation, because without it the next
failure on that seam is attributed by argument again.

- Every audit prompt lists the prior blocking classes (rule + fact) from this
  step and earlier steps. Never narrow a re-audit below them or redefine
  pre-existing.
- A fix round gets its own brief with a test grid over each axis of every
  class it fixes; the re-audit uses the same grid.
- An accepted engineering call does not waive a structural finding.

A recommended remediation that repairs a lower layer's defect in the current
layer is not a remediation. Say plainly that the fix belongs elsewhere.

## Structural Issues (functional pass)

Functional criteria pass but structural issues exist. Present findings
to user — they decide whether to fix now or accept.

## Incomplete (progress without completion)

The worker returned findings or diagnosis instead of a patch + verification
or a concrete blocker. This is not a valid exit.

**Special case — returned mid-verification.** If the patch is complete in the
working tree and the last `[checkpoint]` says a long verification was started
or pending, this is a premature exit, not a scope problem: recover it per
`../SKILL.md`, "Long-Running Verification", rule 2.

Otherwise, do NOT re-run the same brief. Instead:

1. Read PROGRESS.md for what was accomplished vs remaining.
2. Keep the remaining work in the current milestone. Sequential failures are
   not new phases.
3. Propose a plan split only per `brief-template.md`, "Scope validation" and
   "Size by risk and reward", and obtain approval before creating it.
4. Never audit a verified subset as satisfying the original criteria.
5. Update PLAN.md only after an approved split or a real scope change.

## Between Milestones

After commit, before next milestone:

### 1. Assigned validation gate

Run the owning suite or broader gate assigned to this milestone in PLAN.md and
compare against the baseline in STATUS.md. Choose tiers per
`../../regressions/SKILL.md`, "When to Run What". The baseline shows what
changed, not which side is right. Classify each change by the spec or design
line that decides it, and cite the line; if none decides it, ask the user.

- **Correct change** — the line requires or allows the new behavior. Fix any
  test that says otherwise.
- **Defect** — the code breaks the line. Attribute it, then escalate, unless
  it is a declared regression: named in PLAN.md before implementation, with a
  resolving milestone that still exists, and recorded in STATUS.md.

Never settle a classification by weakening a test, compensating in the current
milestone's code, or re-running until it passes. Update the baseline only
after every change is classified.

### 2. Plan coherence

Compare AUDIT.md against PLAN.md. Update PLAN.md to match reality. If a
resolving milestone for a declared regression was removed, escalate it. No
retroactive declarations.

### 3. Cumulative progress

Re-read PROJECT.md criteria. Verify remaining milestones cover all
criteria. Add milestones or escalate if gaps exist. Update STATUS.md.
