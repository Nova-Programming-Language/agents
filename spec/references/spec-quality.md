# What Makes a Good Spec

These principles apply to specifications of programming languages, libraries
and APIs, command-line tools, file and wire formats, protocols and other
technical interfaces. A spec defines what users of the interface can rely on
and what implementations must do.

1. **A collaboration.** The spec is written by the owner and the agent
   together. The owner decides. The agent brings its broad experience to
   inform those decisions: how other languages, libraries, tools, formats and
   standards handle the same question, the pitfalls they met, and what users
   will expect. It cites the precedent when it recommends. Experience informs
   the options; it never replaces the owner's decision (principle 12).

2. **Determinate.** Every input has exactly one specified outcome: accepted or
   rejected, the result produced, and where and how each error is reported.
   A case the spec does not decide is a defect, not freedom for the
   implementation. Behavior that is deliberately left open is labeled as
   such, with its bounds stated.

3. **Derived from a few core rules.** A small set of rules governs the
   interface, and other text follows from them and cites them. Examples
   illustrate rules and never stand in for one.

4. **Consistent.** No two statements contradict each other, and every example
   agrees with the rules around it. Each rule has one home; other sections
   point to it rather than restating it.

5. **Uniform.** A construct behaves the same everywhere it appears, and a
   general construct defines its special forms. Convenience syntax or
   shorthand stays shorthand: it does not become a new kind of value, type or
   message. An exception needs an observable reason, which the spec states.

6. **Least surprise.** A reader can predict what an input means from the
   input in front of them and from how the same construct behaves elsewhere.
   Adding or changing something elsewhere (a new method, a new option, a new
   field) never silently changes what unchanged input means.

7. **Complete at the edges.** It says what happens at the boundaries users
   will reach: limits and overflow, empty and absent values, mixed kinds,
   unknown or extra input, errors inside errors, concurrency and ordering.
   It covers the forms people actually write, not only the canonical ones.

8. **Errors are part of the interface.** It says when input is rejected, where
   the error is reported, and that one mistake gives one error, at the place
   that needs to change.

9. **Written for its users.** It uses the interface's own terms, never an
   implementation's internals, and describes the interface as it is: no
   history, migration notes, or planned behavior written as a rule.

10. **Brief, but never at the cost of clarity or precision.** Say each thing
    once, in the fewest words that keep it exact: no restating, padding,
    hedging or narrative. A precise sentence and one example beat a paragraph.
    Never shorten by dropping a condition, a case, a definition or an error,
    or by leaving the reader to infer what the text could state.

11. **Testable.** Every rule can be checked by a short, concrete example, and
    examples state their expected outcome: valid, or the error and its
    message.

12. **Faithful to what the owner decided.** The spec states what the owner
    asked for, and nothing more. Don't infer rules, extend a ruling to cases
    it didn't cover, or add behavior, generality or restrictions they didn't
    ask for. Where their guidance is ambiguous, or would have consequences
    they may not have intended (other cases it changes, a conflict with an
    earlier decision, an input that becomes an error or stops being one),
    raise it with them before writing it, with a concrete example. Text the
    agent proposes is marked as proposed until the owner approves it.
