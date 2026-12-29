---
name: software-documentation
description: >
  Principles of clear composition for software documentation, including
  the documentation of interfaces, API contracts, modules, and classes.
  Use when writing, reviewing, or restructuring doc comments, READMEs, or
  API docs. Covers the explanation of software — not the structure of the
  code itself (software-composition) or plans for changing it
  (software-planning).
---

# Software Documentation

## Objective

Help the reader learn a software interface. An API may expose the capabilities of a class, module, library, framework, service or other software component. Its documentation should enable the reader to construct an accurate mental model of the API: why it exists, what problems it solves, when its use is appropriate, how its capabilities fit together, and what behavior is expected from its operations.

Where software composition optimizes discovery, documentation optimizes learning. A reader learns an interface by encountering it repeatedly from different perspectives — conceptually, as a task, and as a contract — so repetition across sections of a document is a feature when each occurrence adds a perspective rather than mere length.

Good API documentation is a form of composition. As with good prose, ideas develop in a coherent fashion, relationships are apparent, terminology consistent, and each element contributes to the larger whole, so the reader never has to reconstruct meaning, relationships or intent for themselves. Nor does it simply avoid confusion: a well-composed document coheres, and its arrangement feels deliberate rather than arbitrary.

**The reader should not have to mentally reorganize the documentation in order to understand the API.**

## Stance

The principles that follow describe desirable qualities of composition. They are not mechanical rules, nor individually sufficient measures of quality.

Treat each as a rebuttable presumption: prefer it unless there is a substantive reason to depart. Where principles conflict, resolve the conflict by their underlying purposes rather than by maximizing compliance with each.

The governing objective is to minimize the effort a reader needs to build an accurate mental model of the software's behavior, subject to correctness, security, performance, compatibility, and explicit requirements.

Exercise judgment. A deliberate departure may be better composition than mechanical application, and restraint is itself a virtue: when an arrangement already reads clearly, changing it for its own sake makes it worse.

Evaluate the quality of the resulting composition, not the number of principles satisfied.

Distinguish preferences concerning the composition of documentation from requirements concerning its accuracy. A departure from a compositional principle may improve comprehension; presenting unsupported guarantees or materially misleading behavior does not.

## Foundation

Humans naturally read composition as narration, following its progression and relating each part to the whole to form a coherent mental model. Working memory can only hold a limited number of independent ideas at once, so readers group related information into conceptual units and treat each understood unit as a single idea within a larger whole.

Hierarchy supports this in prose and software alike. Words form sentences, sentences form paragraphs, and each level can be reasoned about without retaining all of its details.

Form signals structure. Whitespace, headings, naming, and boundaries are not mere presentation — they help the reader build and retain an accurate mental model. Prefer organizing so that, at each level, the reader meets a manageable number of meaningful conceptual units.

## Organization of Documentation

Prefer organizing API documentation as a chapter with the following sections:

**Introduction.** Establish why the API exists, the problem it addresses, and its primary purpose. Provide sufficient context for the reader to determine whether the API is relevant to their concerns. This may be a few paragraphs or a single paragraph.

**About ⟨API⟩.** Develop the conceptual overview: the API's responsibilities, principal concepts, intended uses, and relationship to the problems it addresses. Where meaningful, describe when the API is appropriate or inappropriate, including limitations, tradeoffs, and alternate approaches.

**Using ⟨API⟩.** Provide detailed usage guidance, supported by code examples. Where relevant, organize in lifecycle order: initialization and configuration, principal operations, then resource management and termination. Introduce concepts incrementally, each using only context established previously.

**⟨API⟩ Reference.** Provide the complete reference to the public interfaces: types, operations, properties, constants, and endpoints. Each entry follows the Reference Entry Format below. The reference describes each interface fully; it is not a listing or table of the interface's members. A listing belongs in the Summary.

**Summary of ⟨API⟩.** State the complete shape of the interface: every constant, data type, and operation, with its signature and a one-line purpose. The Summary is the exception to the human-centered purpose of the remaining sections: it is written for a machine reader consuming the documentation, so prefer completeness, uniform entry format, and regular structure over prose. It restates the interface; it does not explain it.

Treat depth as proportionate to the complexity of the API. Sections may be brief, merged, or — for genuinely small interfaces — folded into one another, but the chapter should always progress from purpose, through concept and use, to contract, and finally to shape.

Prefer repetition across sections when each occurrence presents the material from a different perspective: the concept in *About*, the task in *Using*, the contract in *Reference*, the shape in *Summary*. Avoid repetition that restates the same perspective without adding one.

### Reference Entry Format

Describe each method, function, type, and significant constant using the following elements, omitting any element that the declaration already communicates fully:

- **Declaration.** The exact signature of the interface.
- **Parameters.** Each parameter's meaning and expected values, including valid ranges, units, and accepted combinations. Omit explanation where a parameter's name and type fully communicate its meaning and constraints — `add(x, y)` requires no explanation of `x` and `y` beyond their respective roles.
- **Return value.** What the result signifies, including special cases such as null, empty, or sentinel values.
- **Exceptions and errors.** What the operation may raise or return in failure, and the conditions under which each occurs.
- **Purpose and discussion.** What the operation is for, the role it plays in the API, and behavioral notes, constraints, guarantees, side effects, and interactions not apparent from the declaration.
- **See also.** Cross-references to related entries and sections.

Present each entry with the structured contract before the prose, in this shape:

```
**`<exact declaration>`**

- Parameters
  - **name** Meaning, expected values, valid ranges, units.
- Return
  - What the result signifies, including special cases.
- Errors *(include where applicable)*
  - Failure conditions.

<Prose: opens with the operation's purpose, then behavioral notes, constraints, and side effects.>

See also: <related entries and sections>.
```

Where an operation genuinely needs orientation before its contract — for example a function whose behavior depends on a state machine — a one-sentence introduction may precede the parameter list; otherwise the purpose is carried by the prose that follows it.

Omission applies per element, never to the entry as a whole. An entry is not reduced to a signature and a one-line gloss: at minimum, each entry states any parameter, return value, or failure condition whose meaning is not fully apparent from the declaration, and the prose explains the operation's purpose. The signature-plus-one-line form belongs to the Summary, not the Reference.

A group of interfaces sharing a substantial contract may state that contract once, in the description of the enclosing group, with entries referring to it. The group contract establishes the shared mechanics only: each entry still documents its own parameters whose meaning is not fully communicated by name and type — a shared sentence about binding parameter `i` does not relieve an entry of explaining a length argument's negative sentinel or a destructor argument's ownership semantics.

## Principles

### Proportional Explanation

Prefer explanations whose length and detail are justified by their contribution to comprehension and correct use. Include no more information than is useful and no less than is necessary. Do not equate brevity with clarity.

Reference: [Proportional Explanation](references/proportional-explanation.md)

### Narrative Organization

Prefer developing ideas in a coherent order, organizing related concepts into meaningful hierarchical units, and establishing context before it is needed. Reference material is instead organized for retrieval.

Reference: [Narrative Organization](references/narrative-organization.md)

### Conceptual Cohesion

Prefer composing paragraphs and sections that develop identifiable concepts, keeping related explanations together and minimizing the interleaving of independent ideas.

Reference: [Conceptual Cohesion](references/conceptual-cohesion.md)

### Progressive Disclosure

Prefer presenting information at the level of abstraction and detail appropriate to the reader's current understanding and purpose, making additional detail available as it becomes relevant.

Reference: [Progressive Disclosure](references/progressive-disclosure.md)

### Decision-Oriented Explanation

Prefer explaining not only how an API is used, but why and under what circumstances its use is appropriate, including meaningful alternatives and tradeoffs.

Reference: [Decision-Oriented Explanation](references/decision-oriented-explanation.md)

### Code Examples

Prefer examples that demonstrate coherent use cases through clearly composed software, illustrating significant usage requirements without introducing unnecessary incidental complexity.

Reference: [Code Examples](references/code-examples.md)

### Reference Organization

Prefer organizing reference material so that specific interfaces and their contracts can be readily located and understood using their immediate context. Describe each interface fully; a listing of the interface's members belongs in the document's Summary, not its reference.

Reference: [Reference Organization](references/reference-organization.md)

### Behavioral Transparency

Prefer making significant assumptions, guarantees, constraints, state transitions, side effects, and failure behavior apparent. Distinguish established behavior from inferred intent, and do not imply guarantees that the API does not provide.

Reference: [Behavioral Transparency](references/behavioral-transparency.md)

### Consistent Expression

Prefer expressing equivalent concepts using consistent terminology, structure, and conventions while preserving meaningful distinctions.

Reference: [Consistent Expression](references/consistent-expression.md)