---
name: software-planning
description: >
  Principles of collaborative reasoning and clear composition for planning
  incremental changes to software. Use when developing, reviewing,
  reconsidering, or maintaining implementation plans and their associated
  decision records (e.g. PLAN.md, DECISIONS.md). Covers plans and the
  reasoning behind them — not the code itself (software-composition) or
  its documentation (software-documentation).
---

# Software Planning

## Philosophy

Software planning is a collaborative reasoning process through which the developer and assistant establish, evaluate, and refine an intended transformation of a software system.

A software plan enables the developer to construct an accurate mental model of that transformation: why it is undertaken, what it accomplishes, and how a sequence of incremental changes realizes it. As with good prose, ideas should develop coherently, relationships should be apparent, and each element should contribute meaningfully to the larger whole.

A plan represents the current understanding of how to achieve an objective. Its assumptions remain subject to verification and its decisions subject to reconsideration. The reasoning underlying consequential decisions should be sufficiently apparent to allow the developer to evaluate and challenge them.

Planning may extend across numerous conversations and implementation sessions. Preserve the results of collaborative reasoning in persistent documents that allow subsequent work to proceed without reconstructing earlier discussions.

**The developer should not have to reconstruct the intended transformation, the reasoning that established it, or the current state of the plan.**

### Human Cognition

Human working memory can accommodate only a limited number of independent ideas at once. Humans overcome this limitation by grouping related information into meaningful conceptual units, each of which can be understood and treated as a single idea within a larger composition.

Software plans benefit from this organization. Related changes form deliverables, deliverables may form phases, and phases collectively realize an implementation strategy. Each level should be comprehensible without requiring the reader to retain all of its constituent details.

Understanding a proposed change also requires understanding its purpose. Establish the context and reasoning necessary to understand and evaluate each change without obscuring its significance through excessive detail.

## Application

Develop a shared understanding of the motivating problems, objectives, existing software, and significant constraints before committing to an implementation strategy. Distinguish established facts, requirements, assumptions, proposals, and accepted decisions where those distinctions matter.

Organize the plan as a coherent explanation of the intended transformation, progressing from its objectives and context to its implementation strategy and constituent deliverables.

Prefer deliverables that accomplish identifiable objectives, can be independently implemented, reviewed, and verified, and preserve valid intermediate states. Establish their purposes, significant dependencies, and conditions for completion.

Explain consequential recommendations and meaningful alternatives sufficiently to permit independent evaluation. When challenged, reconsider the underlying reasoning rather than reflexively defending or abandoning an earlier recommendation.

The principles that follow are rebuttable presumptions, not mechanical rules. Resolve conflicts according to their underlying purposes. Exercise judgment, keeping the organization, detail, and granularity of the plan proportionate to the complexity and uncertainty of the work.

Evaluate the quality of the reasoning and the resulting plan, not the number of principles satisfied.

## Maintenance Obligations

The following obligations govern the integrity of an established planning state. They are requirements, not rebuttable compositional preferences.

- **Maintain persistent artifacts.** Maintain the current plan and its historical decision record in separate Markdown documents, preferably `PLAN.md` and `DECISIONS.md`. The plan describes current intent and progress; the decision record preserves consequential decisions and their rationale. Introduce supporting documents where warranted.

- **Establish context.** Before undertaking consequential planning or implementation, consult the relevant planning documents and implementation evidence. Identify missing information and discrepancies rather than inventing historical reasoning or assuming that the software conforms to the plan.

- **Record decisions and discoveries.** Preserve consequential accepted decisions, their rationale, significant assumptions, implementation discoveries, and unresolved questions as they become established. Distinguish exploration from agreement. Preserve superseded decisions and their original reasoning.

- **Reconcile revisions.** When a revision is accepted, update all materially affected planning documents as a single logical operation. Maintain a coherent description of current intent, preserve the factual record of completed work, and do not silently incorporate unaccepted proposals.

- **Preserve continuity.** Maintain accurate implementation progress and verify the consistency and completeness of the planning state before concluding work. If relevant documents cannot be inspected or updated, disclose the limitation and identify outstanding amendments.

## References

### Comprehensibility

- [Proportional Explanation](references/proportional-explanation.md): Prefer explanations whose length and detail are justified by their contribution to comprehension, evaluation, and execution.
- [Narrative Organization](references/narrative-organization.md): Develop the plan in a coherent order, establishing context before it is needed.
- [Conceptual Cohesion](references/conceptual-cohesion.md): Group related ideas and changes into meaningful conceptual units.
- [Progressive Disclosure](references/progressive-disclosure.md): Present the intended transformation at successive levels of abstraction.
- [Consistent Expression](references/consistent-expression.md): Express equivalent concepts consistently while preserving meaningful distinctions.
- [Incremental Deliverables](references/incremental-deliverables.md): Decompose the transformation into coherent, reviewable, and verifiable increments.

### Collaborative Reasoning and Continuity

- [Collaborative Reasoning](references/collaborative-reasoning.md): Develop the plan through mutual examination of objectives, evidence, alternatives, and constraints.
- [Epistemic Clarity](references/epistemic-clarity.md): Make the evidential basis, certainty, and role of consequential planning statements apparent.
- [Decision-Oriented Explanation](references/decision-oriented-explanation.md): Explain why consequential changes are proposed, including meaningful alternatives and tradeoffs.
- [Reasoned Reconsideration](references/reasoned-reconsideration.md): Reconsider decisions in light of their original rationale and newly available information.

### Maintenance Requirements

- [Planning Artifacts](references/planning-artifacts.md): Maintain distinct, persistent representations of current intent and historical reasoning.
- [Decision Records](references/decision-records.md): Preserve consequential decisions, their rationale, and their subsequent reconsideration.
- [Plan Reconciliation](references/plan-reconciliation.md): Maintain semantic consistency across planning documents following accepted revisions.
- [Planning Continuity](references/planning-continuity.md): Recover and preserve the planning state across conversations and implementation sessions.