---
name: spec
description: Write or change technical specifications (programming languages, libraries and APIs, CLIs, file and wire formats, protocols) and decide the requirement questions they leave open; use when spec text must be drafted, a spec gap or contradiction is found, or options go to the owner. Not for architecture docs (use design).
---

# Spec

## When to Use

Technical specifications: a programming language, a library or API, a
command-line tool, a file or wire format, a protocol (the specs named in
profile §Paths; find the profile per `../references/project-profile.md`).
Four kinds of work:

- **Answering a question** (Process, below): a spec is silent, ambiguous or
  self-contradictory on behavior a user of the product can observe; preparing
  a requirement question for the owner, or recording the answer.
- **Writing a new spec** (Writing a New Spec).
- **Revising a spec**: deliberately changing what part of it means (Revising
  a Spec).
- **Restructuring a spec** without changing any meaning (Restructuring).

Architecture and implementation choices are not spec questions: decide them
with a recorded rationale (see `design`).

## Inputs

1. The relevant spec files and their neighbors that state the same rule
2. The decision record (profile §Decisions): every earlier ruling on the topic
3. The current implementation's behavior on concrete examples, measured, not
   assumed
4. `references/spec-quality.md`: what makes a good spec
5. `../references/source-of-truth.md`

For a new spec, the owner's statement of purpose, functionality and goals
(Writing a New Spec, step 1) and the precedent survey take the place of an
existing spec and the implementation's measured behavior.

## Process

1. **Derive first.** State the few core rules that govern the question and
   derive the answer from them, citing each. If the spec and earlier rulings
   decide it unambiguously, apply that answer and say so; don't ask.
2. **Measure.** Run the current implementation on the concrete examples.
   Record what it does today, including errors and crashes, as evidence, not
   as the answer.
3. **Classify** each open point. A question raised by implementation work
   arrives in implementation terms: first restate it as something a user can
   observe, or classify it as engineering.
   - *settled*: derivable from the spec and rulings, so write the text.
     Settled text only restates what existing text and rulings already
     decide; cite them and record it as a reading. A case no rule decides is
     an owner question;
   - *owner*: observable to a user, and the spec is silent, ambiguous or
     contradicts itself, so ask;
   - *engineering*: not observable to a user, so decide and record why.
4. **Choose a recommendation** by the criteria below.
5. **Ask** owner questions one at a time (below).
6. **Record** the ruling (below), then write the text.

## Decision Criteria

Recommend the option that:

1. **Is consistent with decisions already made.** It follows from the existing
   rules and rulings. A conflict with an earlier ruling is a finding to bring
   to the owner, never a choice made silently.
2. **Least surprises a reader of the input.** Prefer the behavior a user
   predicts from the input in front of them and from how the same construct
   behaves elsewhere in the product. An edit elsewhere (a new method, a new
   case) should not silently change what unchanged input means.
3. **Introduces the fewest special cases.** Prefer the uniform rule, plus an
   explicit construct where it is used, over a carve-out, even when the
   carve-out looks locally convenient. A form that is sugar in one place
   should not become a new kind of type or value everywhere.

Semantic clarity and usefulness come first. These criteria serve them, and
none is a hard rule. Say which criterion a recommendation rests on. When the
criteria disagree, name the trade-off.

Never weigh migration cost: how much existing code, how many tests or how
many packages would change.

## Asking the Owner

- One question at a time, standing on its own: the owner may see only the
  question.
- One short, concrete example (a program, a call, a command line, a
  message). Show today's behavior and quote the spec text in question.
- Before asking, check the example against every other rule in the spec, so
  it is valid or invalid only because of the point asked. Check that each
  option can be written as stated, and quote any earlier ruling an option
  claims to follow from.
- Use the spec's own terms, never implementation vocabulary.
- Bring precedent: how comparable languages, libraries, tools or standards
  answer the same question, and what went wrong for them (principle 1). For a
  new rule, include how two or three comparable products answer it.
- Put the recommended option first, with its criterion. Each option says what
  it means, what it lets users do, and what it rules out or costs them.
- Ask only real gaps. Never re-ask an approved rule.
- If the owner answers with a criterion or a question instead of an option
  ("what is least surprising?"), answer it in their terms, apply the
  criterion, and say which option it selected. Don't ask again.
- If the owner says they don't follow, explain with one concrete program in
  their terms and say what changes for them in practice, then re-ask once.
- If your own option wording was wrong after it was approved, say so and
  correct it with the owner; don't silently reinterpret.

## Recording Rulings

- Quote the owner verbatim, with the date and the question.
- Mark your own readings and consequences separately from the ruling.
- Before recording, check the ruling against earlier ones. If it reverses one,
  say so in both entries, and sweep the text written from the earlier ruling
  (Revising a Spec, step 7).
- A stated preference is not a decision. Only an explicit choice is.

## Writing Spec Text

- Write only what the owner decided. Raise ambiguity and unintended
  consequences before writing them down (`references/spec-quality.md`,
  principle 12).
- Normative and specific: say what is valid, what is an error, and where the
  error is reported.
- Every example is valid or invalid under the whole spec as stated, not just
  the rule it illustrates. Search the whole spec for other statements of the
  same rule, and fix or remove the ones that are now stale.
- When applying several rulings, triage the points the work raises (settled
  reading, owner question, engineering) before writing more text.
- One rule, one home. Other sections cite it rather than restating it.
- The spec states the language as it is: no history, no migration notes, no
  local paths or tracker IDs.
- Self-check short texts. Run `critique` once on long texts or new rules, not
  in loops.

## Writing a New Spec

1. **Agree what the spec defines, with the owner.** Before drafting, discuss
   and record:
   - what the product is for: the problems it solves and for whom;
   - the intended functionality: what users can do with it, and what is
     deliberately out of scope;
   - who reads the spec: its users, implementers, or both, and what each
     relies on it for;
   - what conformance means: what an implementation must do to claim it
     follows the spec;
   - the goals that will settle later trade-offs (for example safety over
     brevity, or compatibility with an existing product), in the owner's
     words.
   Record the owner's answers verbatim as the spec's first rulings.
2. **Survey precedent.** How comparable products define the same area, what
   worked for their users, and what went wrong. Bring it to the owner with
   the core rules.
3. **Propose the core rules.** State the few rules everything else will
   derive from, each with a short example and the precedent behind it. The
   owner approves them before any construct is specified.
4. **Draft from the core rules.** Overview and terms, then the core rules,
   then each construct with its edge cases and errors, then grammar or
   format, then examples. Where the core rules and goals do not decide a
   case, write the recommended answer and mark it as proposed.
5. **Bring the owner the choices that matter.** One at a time, as in
   "Asking the Owner". The rest stay marked as proposed until the owner
   approves the section that holds them.
6. **Record approvals.** Approving a section is a ruling: record it, then
   remove its proposed marks. Unapproved text never reads as decided.

## Revising a Spec

A revision changes what part of an existing spec means. It is a deliberate
redesign of an area: not a gap to fill (answer the question instead), and not
a reorganization that keeps every meaning (see Restructuring).

1. **Agree the revision with the owner.** Before drafting, discuss and record:
   - the problem with the current rules: what users cannot do, or what
     surprises them, with a concrete example;
   - what the revision should achieve, in the owner's words;
   - its scope: which areas change, and which must stay as they are;
   - which of the spec's existing goals and core rules it must keep.
2. **Map the current state.** Every passage, example and ruling in the area,
   the rules elsewhere that depend on it, and the implementation's measured
   behavior on concrete examples.
3. **Survey precedent.** How comparable products define the area, and what
   went wrong for those that changed it.
4. **Propose the revised rules.** State the area's new core rules and how they
   fit the spec's global core rules. A conflict with a global rule or an
   earlier ruling is named, never resolved silently.
5. **Show what changes for users.** For each kind of input whose meaning
   changes (valid becomes an error, an error becomes valid, a different
   result), give one example, before and after. The owner confirms each kind.
   These are semantic consequences; do not count or weigh how much existing
   code they affect.
6. **Draft and approve.** Write the revised text, marked as proposed until the
   owner approves it. Record the approval as a ruling, and in the decision
   record mark each earlier ruling it reverses or refines, in both entries.
7. **Sweep.** Fix or remove every passage, example and cross-reference written
   from the old rules, across the whole spec and the documents that cite it.

## Restructuring

Restructuring moves, merges or splits text without changing what any input
means.

- Make no change in meaning.
- For each rule that moves or is merged, check the old and new text against
  the same examples: each must decide them the same way.
- A difference found is a question for the owner, never fixed quietly.
