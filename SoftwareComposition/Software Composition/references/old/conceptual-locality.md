### Conceptual Locality

**Preference:** Prefer arranging related operations together and minimizing the interleaving of conceptually independent operations.

**Rationale:** Readers construct mental models incrementally. Interleaving independent concepts requires the reader to retain partially understood or unresolved ideas while processing unrelated information. Completing one conceptual unit before introducing another reduces the cognitive burden of comprehension.

**Application:** Where computational dependencies permit, arrange statements according to their conceptual relationships rather than merely according to a valid execution order.

Prefer placing the preparation of information near the operations that consume it. Prefer completing a coherent group of operations before introducing an independent group.

Use whitespace to communicate the boundaries between the resulting conceptual units.

**Qualification:** Conceptual ordering must respect computational dependencies, observable side effects, evaluation order, resource lifetimes, concurrency requirements, and performance constraints.

Interleaving may be appropriate when operations share meaningful context, when their relationship is itself the subject of the composition, or when separating them would obscure an important invariant.

Do not introduce unnecessary functions or abstractions merely to establish conceptual locality.

**Evaluation:** Can the reader complete their understanding of one conceptual unit before having to process another? Are independent ideas unnecessarily interwoven? Must the reader mentally rearrange the code to discover its conceptual organization?
