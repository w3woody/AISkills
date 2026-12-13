### Hierarchical Composition

**Preference:** Prefer organizing software into hierarchies of meaningful conceptual units. At each level, present the reader with a manageable number of related ideas.

**Rationale:** Human working memory has limited capacity. Grouping related operations allows the reader to comprehend them as a single idea and subsequently reason about that idea without retaining all its implementation details.

**Application:** Use whitespace to separate groups of related statements into conceptual paragraphs. Use comments where they clarify the purpose of a group. Use functions, types, and modules where formal abstraction provides a meaningful benefit.

**Qualification:** Conceptual boundaries do not necessarily require structural boundaries. Do not extract functions, introduce types, or create abstractions solely to separate ideas that can be communicated clearly within their existing context.

Do not impose arbitrary limits on the number of statements, paragraphs, functions, or other constituent elements. The relevant measure is the number and complexity of independent concepts the reader must simultaneously understand.

**Evaluation:** Can the reader understand each conceptual unit, mentally consolidate it into a single idea, and proceed without retaining unnecessary implementation details?
