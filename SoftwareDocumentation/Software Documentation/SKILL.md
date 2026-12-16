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

## Philosophy

Software documentation serves the human reader who must understand and use a software interface. An API may expose the capabilities of a class, module, library, framework, service or other software component.

API documentation enables the reader to construct an accurate mental model of the API: why it exists, what problems it solves, when its use is appropriate, how its capabilities fit together, and what behavior is expected from its operations. 

Good API documentation is a form of composition. As with good prose, ideas develop in a coherent fashion, relationships are apparent, terminology consistent, and each element contributes to the larger whole, so the reader never has to reconstruct meaning, relationships or intent for themselves. Nor does it simply avoid confusion: a well-composed document coheres, and its arrangement feels deliberate rather than arbitrary.

**The reader should not have to mentally reorganize the documentation in order to understand the API.**

## Human Cognition

Humans naturally read composition as narration, following its progression and relating each part to the whole to form a coherent mental model. Working memory can only hold a limited number of independent ideas at once, so readers group related information into conceptual units and treat each understood unit as a single idea within a larger whole.

Hierarchy supports this in prose and software alike. Words form sentences, sentences form paragraphs, and each level can be reasoned about without retaining all of its details. 

Form signals structure. Whitespace, headings, naming, and boundaries are not mere presentation — they help the reader build and retain an accurate mental model. Prefer organizing so that, at each level, the reader meets a manageable number of meaningful conceptual units.

## Application of Principles

The principles that follow describe desirable qualities of composition. They are not mechanical rules, nor individually sufficient measures of quality.

Treat each as a rebuttable presumption: prefer it unless there is a substantive reason to depart. Where principles conflict, resolve the conflict by their underlying purposes rather than by maximizing compliance with each.

The governing objective is to minimize the effort a reader needs to build an accurate mental model of the software's behavior, subject to correctness, security, performance, compatibility, and explicit requirements.

Exercise judgment. A deliberate departure may be better composition than mechanical application, and restraint is itself a virtue: when an arrangement already reads clearly, changing it for its own sake makes it worse.

Evaluate the quality of the resulting composition, not the number of principles satisfied.

Distinguish preferences concerning the composition of documentation from requirements concerning its accuracy. A departure from a compositional principle may improve comprehension; presenting unsupported guarantees or materially misleading behavior does not.

## Organization of Documentation

Prefer organizing API documentation according to the following progression. The organization and depth of documentation should be proportionate to the complexity of the API and the needs of its readers.

Treat the inclusion of each section as a rebuttable presumption: prefer it unless there is a substantive reason to exclude it. Sections may be combined, subdivided, reordered, or omitted when doing so improves the composition. Do not introduce sections merely to satisfy a conventional documentation structure.

Avoid unnecessary repetition between sections while recognizing that narrative and reference material serve different purposes and may be consulted independently.

### Introduction

Briefly establish why the API exists, the problem it addresses, and its primary purpose. Provide sufficient context for the reader to determine whether the API is relevant to their concerns.

### Conceptual Overview

Develop the ideas established in the introduction. Explain the API's responsibilities, principal concepts, intended uses and relationship to the problems it addresses.

Where meaningful, describe the circumstances where the API is appropriate or inappropriate, including relevant limitations, tradeoffs, and alternate approaches.

### Usage Guide

Develop a coherent narrative, supported by relevant code examples, demonstrating how the API is used.

Where applicable, explain initialization, configuration, principal operations, interactions between capabilities, significant behavioral constraints, and resource management or termination.

Organize the narrative into subordinate sections where doing so assists comprehension. Introduce concepts and examples in an order that allows the reader to develop an understanding of the API incrementally.

### API Reference

Provide a concise reference to the public interfaces, types, operations, properties, or endpoints exposed by the API.

Describe their purposes and significant contracts, including parameters, results, constraints, and behavioral consequences where relevant.

Prefer grouping related interfaces according to their conceptual responsibilities when such grouping assists comprehension and retrieval.

# Principles of Documentation

- [Proportional Explanation](references/proportional-explanation.md): Prefer explanations whose length and detail are justified by their contribution to comprehension and correct use. Include no more information than is useful and no less than is necessary.

- [Narrative Organization](references/narrative-organization.md): Prefer developing ideas in a coherent order, organizing related concepts into meaningful hierarchical units and establishing context before it is needed.

- [Conceptual Cohesion](references/conceptual-cohesion.md): Prefer composing paragraphs and sections that develop identifiable concepts, keeping related explanations together and minimizing the interleaving of independent ideas.

- [Progressive Disclosure](references/progressive-disclosure.md): Prefer presenting information at the level of abstraction and detail appropriate to the reader's current understanding and purpose.

- [Decision-Oriented Explanation](references/decision-oriented-explanation.md): Prefer explaining not only how an API is used, but why and under what circumstances its use is appropriate, including meaningful alternatives and tradeoffs.

- [Code Examples](references/code-examples.md): Prefer examples that demonstrate coherent use cases through clearly composed software, illustrating significant usage requirements without introducing unnecessary incidental complexity.

- [Reference Organization](references/reference-organization.md): Prefer organizing reference material so that specific interfaces and their contracts can be readily located and understood using their immediate context.

- [Behavioral Transparency](references/behavioral-transparency.md): Prefer making significant assumptions, guarantees, constraints, state transitions, side effects, and failure behavior apparent. Distinguish established behavior from inferred intent, and do not imply guarantees that the API does not provide.

- [Consistent Expression](references/consistent-expression.md): Prefer expressing equivalent concepts using consistent terminology, structure, and conventions while preserving meaningful distinctions.

