### Semantic Naming

**Preference:** Prefer names that communicate the meaning and role of the concepts they represent at the level of abstraction in which they are used.

**Rationale:** A name allows the reader to recognize and reason about a concept without repeatedly examining its definition or implementation. Names that describe incidental implementation details, or that admit several materially different interpretations, require the reader to reconstruct the intended meaning from surrounding software.

**Application:** Name values according to what they represent, operations according to their intended behavior, and types according to the concepts they embody.

Prefer names that distinguish concepts whose differences matter to the reader, such as requested and actual state, or pending and completed operations. Where a concept has established terminology within the problem domain, prefer that terminology when it accurately describes the concept.

Choose the specificity of a name in relation to its context. A narrow scope may establish meaning that would need to be expressed explicitly in a broader scope.

**Qualification:** Do not equate descriptive naming with verbosity. A short, familiar name may communicate a concept more effectively than a lengthy description. Include implementation details in a name when those details are significant to the abstraction being expressed.

Do not use a name that implies guarantees or behavior that the software does not provide.

**Evaluation:** Can the reader identify what a named concept represents and distinguish it from related concepts without unnecessarily examining its implementation? Does the name accurately communicate the concept at the level at which the reader encounters it?
