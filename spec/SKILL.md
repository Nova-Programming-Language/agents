---
name: spec
description: Write or change technical specifications (programming languages, libraries and APIs, CLIs, file and wire formats, protocols) and decide the requirement questions they leave open; use when spec text must be drafted, a spec gap or contradiction is found, or options go to the owner. Not for architecture docs (use design).
---

# Spec

## When to Use

- Drafting or revising a technical specification: a programming language, a
  library or API, a command-line tool, a file or wire format, a protocol (the
  specs named in profile §Paths; find the profile per
  `../references/project-profile.md`).
- A spec is silent, ambiguous or self-contradictory on behavior a user of the
  product can observe.
- Preparing a requirement question for the owner, or recording the answer.

Architecture and implementation choices are not spec questions: decide them
with a recorded rationale (see `design`).

## Inputs

1. The relevant spec files and their neighbors that state the same rule
2. The decision record (profile §Decisions): every earlier ruling on the topic
3. The current implementation's behavior on concrete examples, measured, not
   assumed
4. `references/spec-quality.md`: what makes a good spec
5. `../references/source-of-truth.md`

## Process

1. **Derive first.** State the few core rules that govern the question and
   derive the answer from them, citing each. If the spec and earlier rulings
   decide it unambiguously, apply that answer and say so; don't ask.
2. **Measure.** Run the current implementation on the concrete examples.
   Record what it does today, including errors and crashes, as evidence, not
   as the answer.
3. **Classify** each open point:
   - *settled*: derivable from the spec and rulings, so write the text;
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
- Use the spec's own terms, never implementation vocabulary.
- Bring precedent: how comparable languages, libraries, tools or standards
  answer the same question, and what went wrong for them (principle 1).
- Put the recommended option first, with its criterion. Each option says what
  it means and what it lets users do.
- Ask only real gaps. Never re-ask an approved rule.
- If the owner answers with a criterion or a question instead of an option
  ("what is least surprising?"), answer it in their terms, apply the
  criterion, and say which option it selected. Don't ask again.
- If your own option wording was wrong after it was approved, say so and
  correct it with the owner; don't silently reinterpret.

## Recording Rulings

- Quote the owner verbatim, with the date and the question.
- Mark your own readings and consequences separately from the ruling.
- Before recording, check the ruling against earlier ones. If it reverses one,
  say so in both entries.
- A stated preference is not a decision. Only an explicit choice is.

## Writing Spec Text

- Write only what the owner decided. Raise ambiguity and unintended
  consequences before writing them down (`references/spec-quality.md`,
  principle 12).
- Normative and specific: say what is valid, what is an error, and where the
  error is reported.
- Every example agrees with the rules around it. Search the whole spec for
  other statements of the same rule, and fix or remove the ones that are now
  stale.
- One rule, one home. Other sections cite it rather than restating it.
- The spec states the language as it is: no history, no migration notes, no
  local paths or tracker IDs.
- Self-check short texts. Run `critique` once on long texts or new rules, not
  in loops.
