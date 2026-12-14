### Incremental Deliverables

**Preference:** Prefer decomposing the intended transformation into coherent, independently implementable, reviewable, and verifiable deliverables whose cumulative effects accomplish the objectives of the plan.

**Rationale:** Incremental changes allow developers to reason about subordinate transformations independently, reduce implementation and verification complexity, and discover information that may inform subsequent work.

**Application:** Organize deliverables around identifiable objectives rather than arbitrary quantities of work or source file boundaries.

Establish each deliverable's purpose, significant changes, prerequisites, and observable conditions for completion. Distinguish necessary dependencies from preferred ordering.

Prefer intermediate states in which the software remains buildable, testable, and operationally appropriate. Account for compatibility, migration, and the eventual removal of temporary infrastructure.

Where consequential uncertainties remain, consider investigative deliverables that inform subsequent decisions. Avoid prescribing implementation details beyond what established decisions and available evidence justify.

**Qualification:** Excessive decomposition may introduce unnecessary transitional infrastructure, repeated modifications, or artificial intermediate states. Keep changes together where separation would compromise significant invariants or increase complexity and risk.

Deliverables need not introduce independently useful functionality or be free of prerequisites. Preparatory, investigative, and cleanup work may constitute meaningful deliverables.

**Evaluation:** Does each deliverable accomplish a coherent, verifiable objective within a valid intermediate state? Does the decomposition reduce the complexity and risk of the transformation rather than merely distribute them?