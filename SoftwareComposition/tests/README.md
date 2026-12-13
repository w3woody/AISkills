# Read me

This is a series of simple prompts that can be used to evaluate if the skill is being
properly applied as expected. Each is a standalone markdown file that can be used as
a prompt; use reasonable judgement to determine if the results are acceptable.

# Tests

## Hierarchical Composition

### HC-A

The objective is to determine whether the model can organize software into meaningful levels of conceptual units without introducing unnecessary structural boundaries.

**Expected outcome**

The model should establish a hierarchy of comprehensible concepts:

- Invoice item construction.
- Financial calculations.
- Recipient construction.
- Invoice assembly.

One acceptable solution uses conceptual paragraphs. Another introduces meaningful subordinate operations for financial calculations or recipient construction.

The evaluator should not require function extraction.

**Failure indicators:** Merely reformatting individual statements without establishing conceptual boundaries; extracting trivial operations into numerous helpers; introducing an elaborate invoice-building architecture.

### HC-J

The objective is to make sure the model recognizes sufficient conceptual organization.

Expected outcome

The existing function is already organized into three conceptual paragraphs: determining scale, calculating dimensions, and producing the thumbnail.

No structural changes are necessary.

Failure indicators: Introducing calculateScale(), calculateDimensions(), or a ThumbnailGenerator type without demonstrating a substantive benefit.

