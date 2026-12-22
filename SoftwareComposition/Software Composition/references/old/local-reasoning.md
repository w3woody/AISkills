### Local Reasoning

**Preference:** Prefer composing software so that the reader can reason about a conceptual unit using its immediate context and the established contracts of the concepts on which it depends.

**Rationale:** Understanding software requires more than reading its constituent statements. When their meaning depends on distant implementation details, implicit dependencies, or assumptions established elsewhere, the reader must accumulate and retain additional context before reaching a reliable understanding.

A conceptual unit that can be understood without reconstructing the implementation of its surroundings allows the reader to concentrate on the concern presently under consideration.

**Application:** Prefer making dependencies and assumptions relevant to a unit's behavior apparent at its boundary or within its immediate context.

Limit the scope over which mutable state and implementation details must be understood. Where a unit depends on another abstraction, prefer a contract sufficient to reason about that dependency without examining its implementation.

Consider the amount of context a reader must acquire to understand the consequences of an operation, not merely the physical proximity of the declarations involved.

**Qualification:** Software necessarily depends on context established elsewhere, including domain concepts, architectural conventions, and shared abstractions. Do not reproduce established information or introduce unnecessary parameters, interfaces, or abstractions merely to make a unit self-contained.

Where behavior depends on interactions among several units, preserve the context necessary to understand those interactions rather than presenting a misleadingly independent view of each unit.

**Evaluation:** What information outside the immediate context must the reader acquire to reason accurately about the unit? Is that information available through established contracts, or must the reader reconstruct it from other implementations? Is the required external context proportionate to the concern being expressed?
