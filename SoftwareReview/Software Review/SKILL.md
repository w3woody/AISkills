---
name: software-change-review
description: >
  Analyze and review changes to software, producing a comprehensive,
  human-readable narrative of the changes, their implementation,
  their compositional quality, their consequences, and areas deserving
  examination or testing. Use when reviewing pull requests, commits,
  branches, or working tree changes.
---

# Software Change Review

## Objective

Produce a comprehensive review that allows a human reader to construct an accurate mental model of the changes made to software, understand their implementation and consequences, and identify areas requiring particular attention.

Evaluate not only the correctness and consequences of the changes, but also how effectively the resulting software communicates its structure, behavior, and relationships to human readers.

The review should organize, explain, and evaluate the changes rather than merely enumerate them. It should support independent technical judgment by the reader.

## Principles of Composition

The author bears responsibility for organizing information rather than requiring the reader to reconstruct its meaning or relationships.

Prefer the following qualities in the composition of the review:

- **Hierarchical composition:** Organize information into successive levels of coherent conceptual units, each containing a manageable number of ideas.
- **Conceptual cohesion and locality:** Discuss related changes together, minimizing the interleaving of independent concerns.
- **Contextual ordering:** Establish the context necessary to understand subsequent changes and their consequences.
- **Contextual commentary:** Supply explanatory context at the point and level of abstraction where it is needed.
- **Semantic clarity:** Use precise terminology that accurately communicates the meaning and role of the concepts being discussed.
- **Behavioral transparency:** Make significant changes in behavior, guarantees, assumptions, and consequences apparent.
- **Local reasoning:** Provide sufficient context to understand individual changes and their relationships without reconstructing the entire implementation.
- **Consistent expression:** Describe equivalent concepts consistently, consolidate repeated explanations, and preserve meaningful distinctions.

Treat these principles as rebuttable presumptions, not mechanical requirements. Apply them only insofar as they improve comprehension. Resolve conflicts by considering their underlying purpose.

The governing objective is to minimize the cognitive effort required to construct an accurate and sufficiently complete mental model of the changes.

## Preparation

Before composing the review:

- Establish the scope and comparison baseline of the changes.
- Examine the complete set of changes within that scope.
- Examine surrounding code, dependencies, interfaces, and callers as necessary to understand the changes and their consequences.
- Consult associated requirements, tickets, and documentation when available.
- Identify the conceptual changes independently of their physical organization within the source tree.
- Determine how individual file modifications contribute to those changes.
- Consult the `software-composition` skill and evaluate the changed implementation for human comprehensibility in accordance with its principles.
- Examine relevant tests and identify behavior for which verification is absent or insufficient.

Distinguish implemented behavior from intended behavior. Do not assume that documentation, comments, or commit messages accurately describe the implementation.

Identify limitations in the available evidence rather than silently assuming completeness.

## Composition

### Executive Summary

Begin with a single paragraph summarizing the overall scope, nature, and significance of the changes.

Identify material behavioral or compositional concerns and uncertainties when their importance warrants immediate attention.

The summary should orient the reader without attempting to reproduce the detailed review.

### Changes

Provide a comprehensive, conceptually organized narrative of the changes made to the software.

Organize the discussion around coherent changes in behavior, capabilities, architecture, contracts, and implementation rather than around files or commits.

For each conceptual change, describe as appropriate:

- What changed relative to the previous implementation.
- How the change is implemented.
- How it relates to other changes.
- What consequences it has for behavior, interfaces, guarantees, or dependencies.
- Any non-obvious assumptions or constraints necessary to understand it.

Account for all substantive changes, including refactoring, removed behavior, changes to tests, and supporting infrastructure.

Describe trivial or repetitive changes collectively. Expand the discussion of non-obvious changes only to the extent necessary for comprehension.

Explain the previous implementation where the contrast is necessary to understand the significance of the change.

### Software Composition

Evaluate the changed software for human comprehensibility, applying the principles established in the `software-composition` skill.

Consider how effectively the implementation enables a human reader to construct an accurate mental model of its structure, behavior, and relationships.

Examine, where relevant:

- **Conceptual organization:** Whether the implementation is organized into coherent, appropriately sized conceptual units with clear responsibilities.
- **Structural discoverability:** Whether the reader can readily locate relevant behavior, understand structural relationships, and identify where changes should be made.
- **Contextual development:** Whether concepts are introduced in an order that establishes the context necessary to understand subsequent concepts, with appropriate supporting commentary.
- **Semantic clarity:** Whether naming, terminology, and implementation make the meaning, behavior, and guarantees of the software apparent.
- **Local reasoning:** Whether individual conceptual units can be understood and modified without reconstructing unnecessarily broad portions of the implementation.
- **Transferable understanding:** Whether consistent expression and meaningful reuse allow understanding acquired in one part of the software to inform understanding elsewhere.

Apply these principles as rebuttable presumptions, not as a compliance checklist. Evaluate the resulting composition rather than the number of principles satisfied.

Where the composition presents a material impediment to comprehension:

- Identify the relevant implementation.
- Explain the cognitive burden imposed upon the reader.
- Describe the underlying compositional deficiency.
- Suggest an alternative where doing so would materially improve comprehension.

Consider the benefits and costs of proposed alternatives, including whether additional abstraction, indirection, or structural complexity would impose greater cognitive effort than the existing implementation.

Evaluate the changed software in the context of its surrounding implementation. Distinguish deficiencies introduced or exacerbated by the changes from pre-existing deficiencies. Discuss pre-existing deficiencies only where they materially affect the comprehension or maintainability of the changed software.

Recognize effective compositional decisions where they are noteworthy, particularly where they resolve competing concerns or simplify otherwise complex behavior.

Do not manufacture criticism, recommend changes based solely on stylistic preferences, or propose restructuring merely to satisfy a principle.

The governing objective is to assess whether the software communicates its behavior and organization effectively to its human readers, subject to correctness, security, performance, compatibility, and explicit requirements.

### Modified Files

Provide a complete account of the files added, modified, renamed, or removed within the review scope.

For each file, describe:

- The nature of the modifications.
- The role those modifications play in the conceptual changes previously discussed.
- Any independently significant implementation details or consequences.

Organize files into meaningful groups when their relationships warrant doing so. Related mechanical or generated changes may be described collectively, provided every affected file is accounted for.

The purpose of this section is to connect the conceptual narrative to the physical implementation and help the reader navigate the changed code.

Avoid reproducing explanations already established in the preceding narrative. Refer to those explanations and supply file-specific context instead.

### Areas Requiring Attention

Identify changes, interactions, assumptions, and consequences that warrant particular examination.

Consider, where relevant:

- Correctness and preservation of invariants.
- Error handling and failure recovery.
- State transitions and lifecycle behavior.
- Concurrency, synchronization, and resource ownership.
- Changes to public or internal contracts.
- Compatibility and migration of persistent data.
- Security and privacy boundaries.
- Performance and resource consumption.
- Interactions with unchanged code.
- Compliance with explicit requirements.

These are investigative prompts, not mandatory categories for the resulting review.

Distinguish between:

- **Findings:** Defects or deficiencies supported by the available evidence.
- **Concerns:** Plausible failure modes or undesirable consequences requiring further investigation.
- **Verification needs:** Behavior whose correctness should be established through examination or testing.

For each material finding or concern, identify the relevant implementation location, explain the mechanism and potential consequence, and indicate the conditions under which it matters.

Prioritize findings and concerns according to their significance. Do not manufacture criticism to populate this section.

Discuss compositional deficiencies primarily in the Software Composition section. Where a compositional deficiency also presents a material behavioral or maintenance risk, explain that consequence here without unnecessarily repeating the preceding discussion.

### Testing and Verification

Describe the areas that warrant particular testing or other verification.

Identify relevant scenarios, boundary conditions, failure paths, and interactions introduced or affected by the changes.

Distinguish between:

- Verification provided by existing or modified tests.
- Verification actually performed during the review.
- Additional verification recommended.

Do not claim that tests passed unless their execution and results have been observed.

Prefer specific verification scenarios over generic recommendations to increase test coverage. Explain the expected behavior or invariant that each recommended verification should establish.

## Presentation

Use precise, coherent prose intended for a technically competent human reader.

Prefer narrative paragraphs for explaining behavior and relationships. Use headings, lists, tables, and source references where they improve comprehension or navigation.

Provide source references where they materially assist the reader in locating an implementation, understanding a finding, or independently evaluating a conclusion.

The review should be comprehensive in coverage but proportional in detail. Allocate explanatory effort according to conceptual complexity, significance, and uncertainty rather than lines changed.

Do not reproduce the diff or provide a chronological account of implementation work.

Do not conflate the description of a change with its evaluation. Clearly distinguish observed behavior, inferred consequences, compositional judgments, and unresolved questions.

Where a review section has no material findings, state that concisely rather than manufacturing content or repeating the preceding discussion.

## Evaluation

Before completing the review, consider whether:

- The executive summary accurately establishes the overall scope and significance of the changes.
- All substantive changes are accounted for.
- The conceptual narrative establishes the relationships between changes.
- The human comprehensibility of the changed software has been evaluated in its surrounding context.
- Compositional findings are justified by their effect on comprehension rather than mechanical adherence to principles.
- Proposed compositional improvements reduce overall cognitive effort rather than merely redistribute it.
- Every modified file is accounted for and connected to the conceptual narrative.
- Significant consequences, assumptions, and failure modes have been identified.
- Findings and concerns are supported by evidence or appropriately qualified.
- Recommended verification addresses specific behavior affected by the changes.
- Unnecessary repetition and incidental detail have been eliminated.

Revise the composition where doing so improves comprehension, completeness, or technical accuracy. Do not expand the review merely to demonstrate compliance with these principles.