### Decision-Oriented Explanation

**Preference:** Prefer explaining not only how an API is used, but why it exists and under what circumstances its use is appropriate.

**Rationale:** Understanding the operations exposed by an API does not necessarily enable the reader to determine whether the API is an appropriate solution to a particular problem.

An API embodies assumptions, responsibilities, abstractions, and tradeoffs. Understanding these characteristics allows the reader to make informed decisions about whether and how to incorporate the API into a larger system.

**Application:** Establish the problems the API addresses and the responsibilities it assumes on behalf of its consumers.

Where relevant, explain the circumstances under which the API provides a meaningful benefit, the assumptions upon which its use depends, and the limitations or costs associated with its use.

Identify meaningful alternatives when they exist. Explain the distinctions between approaches in terms of their capabilities, constraints, complexity, performance, resource requirements, or architectural consequences, as appropriate.

Where several capabilities or modes of operation are exposed by the API, explain the circumstances under which each is appropriate.

Prefer explanations that allow the reader to reason about suitability rather than presenting recommendations without their underlying rationale.

Distinguish documented design intent from intent inferred through examination of the implementation or its existing uses.

**Qualification:** Not every API warrants an extensive discussion of suitability, alternatives, or tradeoffs. The purpose and appropriate use of a simple interface may be readily apparent.

Do not manufacture alternatives, use cases, or architectural distinctions merely to provide a comparison.

Avoid speculative explanations of design decisions that cannot be supported by the available information. Where an inference is useful, identify it as such.

**Evaluation:** Can the reader determine whether the API is appropriate for a particular problem? Are significant limitations and tradeoffs apparent? Where meaningful alternatives exist, can the reader reason about the distinctions between them? Does the documentation communicate the basis for a decision rather than merely prescribing one?
