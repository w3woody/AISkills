### Conceptual Cohesion

**Preference:** Prefer composing conceptual units whose constituent elements collectively express a coherent purpose or responsibility.

**Rationale:** A reader can mentally consolidate a conceptual unit when its constituent elements contribute to an identifiable whole. Combining independent responsibilities within a unit requires the reader to retain multiple mental models and determine which elements belong to each.

**Application:** Evaluate the relationship between the constituent elements of a conceptual paragraph, function, type, or module in terms of the purpose of the enclosing unit.

Prefer boundaries that reflect meaningful responsibilities rather than incidental similarities in implementation, shared dependencies, or proximity in execution order.

Where a unit combines independent responsibilities, consider whether separating those responsibilities would allow each to be understood more readily. Where a responsibility spans several units, consider whether their relationship is adequately expressed by the enclosing composition.

**Qualification:** A coherent responsibility may encompass several distinct subordinate concerns. Coordination of multiple operations may itself constitute a meaningful responsibility.

Do not interpret cohesion as requiring every function to perform only one operation or every type to serve only one use case. Do not fragment a coherent concept merely because its implementation contains several kinds of operations.

**Evaluation:** Can the reader describe the purpose of the unit without enumerating unrelated responsibilities? Is the contribution of each constituent element to that purpose apparent? Do the boundaries of the unit reflect a meaningful concept?
