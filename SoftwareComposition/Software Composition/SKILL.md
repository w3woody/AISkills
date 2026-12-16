---
name: software-composition
description: >
  Principles of clear composition for software design and source code:
  hierarchy, locality, ordering, naming, and cohesion. Use when writing,
  reviewing, refactoring, or restructuring code, or when asked whether
  code is well-organized, readable, or well-composed. Covers the structure
  of the code itself — not its documentation (software-documentation) or
  its plans (software-planning).
---

# Software Composition

## Philosophy

Software serves two audiences: the machine that executes it and the human who must understand it. Correct execution is a necessary property of software, but it does not establish the quality of its composition.

Software is, to the human reader, a form of composition. As with good prose, ideas should be developed in a coherent order, relationships should be apparent, terminology should be consistent, and each element should contribute meaningfully to the larger composition.

The author bears responsibility for organizing and expressing these ideas rather than leaving the reader to reconstruct their meaning, relationships, or intent.

Good software composition facilitates the construction of an accurate mental model of the software's behavior while minimizing unnecessary cognitive effort.

Readability is therefore a property of the design and organization of software, not merely its presentation.

**The reader should not have to mentally reorganize the software in order to understand it.**

## Human Cognition

Human working memory can accommodate only a limited number of independent ideas at a time. Humans overcome this limitation by grouping related information into meaningful conceptual units. Once understood, a conceptual unit can itself be treated as a single idea within a larger composition.

Good prose facilitates this process through hierarchical organization. Words form sentences, sentences form paragraphs, paragraphs form sections, and sections contribute to the larger work. Each level of composition allows the reader to reason about ideas without simultaneously retaining all their constituent details.

Software benefits from the same organization. Statements express individual operations; related statements form conceptual paragraphs; functions express coherent concerns; and types and modules organize those concerns into larger conceptual structures.

Whitespace, comments, naming, and structural boundaries communicate this organization to the reader. These elements are not merely matters of presentation: they assist the reader in constructing and retaining an accurate mental model of the software.

Prefer organizing software so that, at any given level of composition, the reader is presented with a manageable number of meaningful conceptual units.

## Application of Principles

The following principles describe desirable qualities of software composition. They are not mechanical rules, nor are they individually sufficient measures of software quality.

Treat each principle as a rebuttable presumption: prefer following it unless there is a substantive reason to depart from it.

Principles may conflict. Resolve such conflicts by considering their underlying purposes rather than attempting to maximize compliance with each principle independently.

The governing objective is to minimize the cognitive effort required for a reader to construct an accurate mental model of the software's behavior, subject to correctness, security, performance, compatibility, and explicit requirements.

Exercise judgment. A deliberate departure from a principle may represent better composition than its mechanical application.

Evaluate the quality of the resulting composition, not the number of principles satisfied.

# Principles of Composition

- [Hierarchical Composition](references/hierarchical-composition.md): Prefer organizing software into successive levels of coherent conceptual units, each presenting a manageable number of ideas that the reader can comprehend as a whole.

- [Conceptual Locality](references/conceptual-locality.md): Prefer arranging conceptually related operations together, minimizing the interleaving of independent ideas so that the reader can understand each without retaining unrelated information.

- [Contextual Ordering](references/contextual-ordering.md): Prefer presenting concepts in an order that establishes the context necessary to understand subsequent concepts, allowing the reader to construct an accurate mental model incrementally.

- [Meaningful Reuse](references/meaningful-reuse.md): Prefer consolidating substantially repeated behavior into shared conceptual units when doing so reduces the effort to understand, maintain, and modify the software.

- [Contextual Commentary](references/contextual-commentary.md): Commentary (code comments) should supply the context that the reader needs, at the level of abstraction and at the point in the composition where that context is needed, with no more detail than is useful and no less than is necessary.

- [Semantic Naming](references/semantic-naming.md): Prefer names that accurately communicate the meaning and role of the concepts they represent at the level of abstraction in which they are used.

- [Conceptual Cohesion](references/conceptual-cohesion.md): Prefer composing conceptual units whose constituent elements collectively express a coherent purpose or responsibility.

- [Local Reasoning](references/local-reasoning.md): Prefer composing software so that individual conceptual units can be understood using their immediate context and the established contracts of their dependencies.

- [Behavioral Transparency](references/behavioral-transparency.md): Prefer expressing software so that its significant behavior, guarantees, and consequences are apparent at the appropriate level of abstraction.

- [Consistent Expression](references/consistent-expression.md): Prefer expressing conceptually equivalent ideas using consistent terminology, structure, and conventions, while preserving meaningful distinctions between concepts.