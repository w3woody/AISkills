---
name: software-composition
description: >
  Apply principles of clear composition to software design,
  implementation, refactoring and review. Use when writing
  or modifying source code.
---

# Software Composition

## Philosophy

Humans are fundamentally story tellers. The best stories are those that are told coherently: ideas are introduced in an order that establishes the context necessary to understand subseqent ideas.

Relationships between ideas are clear both within and between paragraphs. Individual sentences connect naturally using consistent terminology, references and transitions. Individual sentences express ideas meaninfully. And each sentence contributes meaninfully to the development of the paragraph, and each paragraph contributes meaningfully to the development of the essay.

The writer should assume responsibility for organizing information rather than leaving it to the reader to reconstruct the meaning or intent.

Software is, to humans, like a story.

And the same principles apply: each statement should meaningfully contribute to the code without unnecessary ambiguity. Collections of statements within a function that contribute to a single 'idea' (such as populating a structure or calculating values used in a statement) should be separated with a newline whitespace, creating a 'paragraph.' Functions should be treated as short essays or sections in a chapters of a book: expressing an idea or concern, with one or more 'paragraphs' of relataed statements that contribute to that idea.

Classes are like chapters; the sections should reinforce a central tenant or concern, and those chapters should contribute to each other to enforce the central thesis of the application in the same way chapters flow to enforce the ideas of a book.

Like all stories, style guides are just that: **guides**. There area times when style guides need to be broken in order to help with comprension and clarity. There are always exceptions, and nothing here should be read as mandating a particular format.

Over-ridged adherence to a style as if it were a mandatory formula is as bad as not having any sort of style or guide at all.

## Application of Principles

The following principles describe desirable qualities for software composition. They are not mechanical rules, nor are they individually sufficient measures of software quality.

Treat each principle as a rebuttable presumption: favor it unless the circumstances provide a substantive reason to depart form it.

Principles may conflict. Resolve such conflicts by considering the underlying prupose of each principle rather than attempting to maximize compliance.

The governing objective is to minimize the cognitive effort required for a reader to construct an accurate mental model of the software's behavior, subject to correctness, security, performance, compatibility, and explicit requirements.

And to explain *how* a human reader constructs an accurte mental model in the first place.

Exercise judgment. A deliberate departure from a principle may represent better composition than its mechanical application. Evaluate the quality of the resulting composition, not the number of principles satisfied.