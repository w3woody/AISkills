---
name: pull-request-authoring
description: >
  Author concise, human-readable pull request descriptions that
  communicate the substantive changes made to software. Use when
  preparing pull requests or summarizing changes for submission.
---

# Pull Request Authoring

## Objective

Produce a concise description of the changes made to software that allows a human reader to construct an accurate mental model of those changes before examining the code.

The description should communicate the changes, not reproduce the diff, recount the development process, or restate the requirements that motivated the work.

## Principles of Composition

The author bears responsibility for organizing information rather than requiring the reader to reconstruct its meaning or relationships.

Prefer the following qualities:

- **Hierarchical composition:** Organize changes into coherent conceptual units at appropriate levels of abstraction.
- **Conceptual cohesion and locality:** Discuss related changes together, even when their implementation spans multiple files or modules.
- **Contextual ordering:** Introduce concepts before discussing changes that depend upon them.
- **Contextual commentary:** Supply explanatory context where it is necessary for comprehension, omitting context that the reader can reasonably be expected to possess.
- **Semantic clarity:** Use precise terminology that communicates the meaning and significance of each change.
- **Behavioral transparency:** Make significant changes in behavior, contracts, and guarantees apparent.
- **Local reasoning:** Provide sufficient context to understand each conceptual change without reconstructing unrelated portions of the description.
- **Consistent expression:** Describe equivalent concepts using consistent terminology and consolidate substantially repeated explanations.

Treat these principles as rebuttable presumptions, not mechanical requirements. Apply them only insofar as they improve comprehension. Resolve conflicts by considering their underlying purpose.

The governing objective is to minimize the cognitive effort required to construct an accurate mental model of the changes.

## Preparation

Before composing the description:

- Establish the scope and comparison baseline of the changes.
- Examine the changes and sufficient surrounding code to understand their behavior.
- Identify the substantive changes and their conceptual relationships.
- Distinguish behavioral changes from supporting implementation changes, refactoring, and incidental modifications.
- Consult associated requirements or tickets when available to establish context, without treating intended behavior as evidence of implemented behavior.

Do not infer changes solely from commit messages, filenames, or stated intentions.

## Composition

### Executive Summary

Begin with a single paragraph summarizing the substantive changes at the highest useful level of abstraction.

The summary should establish the overall scope and nature of the changes, providing the context necessary to understand the subsequent narrative.

### Changes

Describe the substantive changes in a concise, conceptually organized narrative.

Prefer:

- Organizing the discussion around capabilities, behavior, and coherent implementation changes rather than individual files or commits.
- Presenting foundational changes before changes that depend upon them.
- Describing related implementation changes collectively.
- Identifying significant changes to interfaces, contracts, persistent data, or observable behavior.
- Explaining non-obvious implementation choices only when necessary to understand the changes.

Do not ordinarily explain why the work was undertaken. The associated ticket or requirements generally provide that context.

Omit incidental details that do not materially improve the reader's understanding. Do not omit significant changes merely because they are difficult to summarize.

## Presentation

Use concise, direct prose intended for a technically competent human reader.

Prefer short, coherent paragraphs. Use headings and lists when they improve comprehension, rather than as mandatory structural elements.

Do not include:

- An exhaustive inventory of modified files.
- A chronological account of implementation work.
- Routine implementation details apparent from the code.
- Redundant restatements of requirements.
- Unsupported claims about correctness, performance, or testing.
- Generic introductory or concluding remarks.

The length of the description should be proportional to the conceptual complexity of the changes, not the size of the diff.

## Evaluation

Before completing the description, consider whether:

- The executive summary establishes an accurate understanding of the overall changes.
- All substantive changes are represented.
- Related changes are discussed together.
- The reader can understand the changes without first examining the diff.
- Any material could be removed without diminishing understanding.

Revise the composition where doing so improves comprehension. Do not expand the description merely to demonstrate compliance with these principles.