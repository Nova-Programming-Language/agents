# Document Quality Standards

Agents default to terse bullet lists. These standards produce documents
that guide implementation.

## Readers

Two audiences: orientation readers (executive summary and overview, a few
minutes) and implementation readers (components and change patterns, a
careful read). The summary answers "what and why"; the detail answers "how
and what else".

## Writing

State the rule, explain why, and state what breaks when it is violated.
Use paragraphs for reasoning and lists only for enumerations: a bullet list
of decisions loses the causal links between them. Use bold callouts
(**Invariant:**, **Not responsible for:**, **Input:**/**Output:**) as
landmarks, with prose around them giving the reasons.

Weak: `- owns the index` / `- invariant: entries are available`

Strong: "The catalog owns the index. Readers take entries from it and never
rebuild them from file names, because the two can disagree after a rename;
a missing entry is an internal error."

## Document Structure

Write these sections, in this order:

1. **Header.** Title, links to related docs and specs. Add or update this
   doc's rows in the project's architecture map
   (`../../references/architecture-docs.md`).
2. **Executive summary.** A few paragraphs, written last: what the
   component does, its output contract, its key invariant, and the most
   common implementation mistake. Explain what the architecture prevents,
   not only its purpose. Test: can an agent tell where a bug belongs from
   this alone?
3. **Overview.** How data or control moves through the component, with a
   diagram where it helps and prose on the guarantees at each stage. Test:
   can an agent trace input to output?
4. **Components.** Per component: what it owns, reads and writes (name the
   types), an **Invariant:** and a **Not responsible for:**. Explain why
   each boundary is where it is. Test: does every component have all three?
5. **Key internal abstractions.** Supporting structures that do not cross
   the output boundary, with the same treatment.
6. **Detailed behavior.** Per stage or operation: input, output and rules,
   at architecture level. Point to specs for exhaustive detail.
7. **Common Change Patterns.** Required. For each common kind of change,
   which components must be updated and in what order. Test: does an agent
   know every file to touch?
8. **Error model and missing data.** How errors propagate, how missing data
   is handled, and the forbidden fallbacks, with concrete examples.
9. **Cross-document concerns.** Behavior that crosses components, citing
   the authoritative docs.

Add other sections when the component needs them, as long as each holds
architecture (a mechanism, an invariant, an algorithm, a boundary) and has
one clear subject. Review findings, decision records, progress status and
migration plans are never sections.

## Anti-Patterns

- **Keyword document**: bullet lists of terms that pass presence checks
  but don't guide implementation.
- **Specification as architecture**: exhaustive variant or field listings
  instead of boundaries and invariants. Point to spec docs.
- **Prose-free invariant**: "all entries are present" without saying what
  breaks downstream or what the forbidden recovery is.
- **Process history and outside context**: rulings, who decided what and
  when, review or audit rounds, dates, commit hashes, and names a reader of
  the repo cannot resolve (review rounds, notes files, internal labels).
  State the rule itself and cite the spec section it rests on. History goes
  in project notes.
- **Migration in the doc**: migration steps, what gets deleted, a
  description of the current implementation, or text that holds only until
  a step lands. Define the component as designed; the plan for reaching it
  goes in project notes. An older design may appear only as a contrast that
  explains a choice in the new one.
- **Machine-local references**: absolute or scratch paths, and `file:line`
  citations. Cite repo-relative paths and name functions or types.
