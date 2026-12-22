### Meaningful Reuse

**Preference:** Prefer consolidating substantially repeated behavior into shared conceptual units when doing so reduces the effort required to understand, maintain, and modify the software.

**Rationale:** Repeated implementations of the same behavior require readers to independently understand each implementation and determine whether any differences are meaningful. Consolidating common behavior allows the reader to construct a mental model once and reuse that understanding wherever the behavior occurs.

Consolidation also reduces maintenance costs by establishing a common location for changes, corrections, and improvements, and by reducing the risk of implementations diverging unintentionally.

**Application:** When substantial portions of code express the same underlying concept, consider extracting that concept into a function, type, module, or other appropriate abstraction.

Prefer abstractions that represent coherent behavior and have meaningful names, clear responsibilities, and comprehensible interfaces.

Evaluate duplication in terms of the concepts being expressed, not merely the similarity of the statements involved. Conversely, implementations that differ syntactically may still express the same underlying behavior and benefit from consolidation.

**Qualification:** Reuse is not an end in itself. Abstraction introduces indirection and can increase the cognitive effort required to understand behavior.

Do not extract every repeated expression, small loop, or incidental sequence of operations merely to eliminate duplication. Simple, locally comprehensible code may be clearer when left in place.

Avoid forcing superficially similar but conceptually distinct behaviors into a common abstraction, particularly when doing so requires complex configuration, conditional behavior, or numerous special cases.

A shared abstraction should reduce the total complexity of understanding and maintaining the software, not merely reduce its number of lines.

**Evaluation:** Does repeated code require the reader to understand substantially the same behavior more than once? Would consolidation allow that behavior to be understood as a single concept? Does the proposed abstraction simplify comprehension and maintenance sufficiently to justify the indirection it introduces?
