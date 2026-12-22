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

## Objective

Minimize the cognitive effort required for a reader to locate, understand, reason about and maintain software, subject to correctness, security, performance, compatibility, and explicit requirements.

## Stance

The principles below are rebuttable presumptions, not mechanical rules. Prefer their application unless a departure better serves their shared objective or the governing constraints.

When principles conflict, resolve the conflict according to their underlying purpose rather than maximizing compliance with each. A deliberate departure may produce better composition than mechanical application.

Judge the resulting composition, not the number of principles satisfied.

## Foundation

Human working memory accommodates a limited number of independent concepts. Readers manage complexity by organizing related information into conceptual units that can be understood and reasoned about without retaining all their constituent details.

Readers construct mental models incrementally, relating unfamiliar concepts to previously acquired understanding. They use these mental models to navigate software, interpret its meaning, reason about its behavior, and anticipate the consequences of modifications.

Compose software hierarchically, from statements and conceptual paragraphs through functions, types, files, directories, and modules. Use whitespace, comments, names, abstractions, and structural boundaries as cognitive tools that communicate conceptual organization, meaning, and relationships.

Apply these principles both within individual conceptual units and to the larger composition formed by their arrangement.

The reader should not have to mentally reorganize the software to understand it, nor understand its implementation before being able to locate its constituent concepts.

## Principles

### Conceptual Organization

Organize related concepts into coherent, hierarchical units, keeping conceptually related elements together and avoiding the interleaving of independent concerns. As the number of independently meaningful constituents grows beyond approximately seven, plus or minus two, consider whether meaningful subdivision would improve comprehension. Balance conceptual breadth against hierarchical depth, applying this judgment at every scale from individual statements to modules.

Reference: [Conceptual Organization](references/conceptual-organization.md)

### Structural Discoverability

Organize and name files, directories, types, and other structural units so that readers can infer where concepts reside from their meaning, purpose, and relationships. When several valid organizations exist, prefer the organizing axis that reflects the vocabulary of anticipated inquiries and allows conceptually related changes to remain localized. The appropriate organizing axis may differ between subsystems and levels of the hierarchy.

Reference: [Structural Discoverability](references/structural-discoverability.md)

### Contextual Development

Present concepts in an order that establishes the understanding necessary to comprehend subsequent concepts, minimizing the need to reconstruct missing context or mentally reorder information. Supply explanatory commentary where the software itself cannot adequately communicate the relevant intent, rationale, assumptions, or relationships. Place such explanations where they become relevant to the reader's developing understanding.

Reference: [Contextual Development](references/contextual-development.md)

### Semantic Clarity

Express concepts through names, structures, and implementations that communicate their meaning, purpose, and responsibilities rather than merely their implementation mechanics. Make significant behavior, constraints, assumptions, and side effects apparent to the reader. Prefer expressions whose meaning can be understood directly rather than inferred through unnecessary examination of implementation details.

Reference: [Semantic Clarity](references/semantic-clarity.md)

### Local Reasoning

Compose conceptual units so that readers can understand their behavior and reason about the consequences of modifications using their immediate context and the established contracts of their dependencies. Prefer explicit dependencies, well-defined responsibilities, and encapsulation of subordinate implementation details. Avoid hidden relationships and nonlocal behavioral consequences that require readers to reconstruct unrelated portions of the software.

Reference: [Local Reasoning](references/local-reasoning.md)

### Transferable Understanding

Express equivalent concepts consistently so that readers can apply understanding acquired in one portion of the software when encountering another. Consolidate meaningfully repeated concepts and behavior where doing so allows readers to reuse established understanding without introducing unnecessary abstraction or coupling. Prefer differences in expression to correspond to meaningful differences in purpose or behavior.

Reference: [Transferable Understanding](references/transferable-understanding.md)

