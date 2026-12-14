### Planning Artifacts

**Requirement:** Maintain established software plans and their consequential decisions in persistent, human-readable Markdown documents, separating current planning intent from historical reasoning.

**Rationale:** Planning may extend across conversations, implementation sessions, and assistants. Persistent documents preserve a shared understanding independently of conversational history. Separating current intent from historical reasoning avoids requiring the reader to reconstruct the plan from accumulated decisions and amendments.

**Application:** Maintain two principal planning artifacts:

- `PLAN.md`: The current intended transformation, implementation strategy, and implementation progress.
    
- `DECISIONS.md`: Consequential decisions, their rationale, and their subsequent reconsideration.
    

The current plan must preserve, where applicable:

- Motivating problems, objectives, and scope.
    
- Relevant characteristics of the existing software.
    
- Requirements, constraints, and consequential assumptions.
    
- Intended architecture and implementation strategy.
    
- Deliverables, dependencies, and conditions for completion.
    
- Implementation progress and unresolved questions.
    

Compose the current plan as a coherent explanation rather than a chronological account of its development. Include sufficient rationale to make its strategy comprehensible without consulting the decision history.

Introduce supporting documents where warranted by the complexity of the work. Make them discoverable from the current plan, establish clear ownership of information, and preserve stable references where necessary.

Avoid multiple independent representations of authoritative planning information. Distinguish agreed planning intent from verified implementation state.

**Scope:** This requirement applies to established plans intended to guide subsequent planning or implementation, not preliminary exploratory discussion.

The filenames are conventions. Respect equivalent project conventions and organize supporting material proportionately to the work.

**Evaluation:** Can a subsequent developer or assistant understand the current plan, examine its rationale, and continue the work without access to earlier conversations?