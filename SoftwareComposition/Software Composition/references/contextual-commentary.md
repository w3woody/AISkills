### Contextual Commentary (Code Comments)

**Preference:** Prefer comments that establish the context necessary to understand software, with the nature, scope, and detail of the commentary appropriate to the conceptual unit being described.

**Rationale:** Source code expresses computational behavior but does not necessarily communicate its purpose, motivation, assumptions, constraints, or relationship to the larger system.

Appropriate commentary assists the reader in constructing an accurate mental model by supplying information that would otherwise require inference, investigation, or knowledge external to the software.

Excessive commentary, however, competes with the software itself for the reader's attention. Commentary that merely restates readily apparent behavior increases the volume of material the reader must process without contributing meaningfully to comprehension.

**Application:** Provide commentary at the level of abstraction appropriate to the concept being described.

- At the module, type, or component level, establish the purpose of the component, its responsibilities, its relationship to the larger system, and any significant architectural considerations. Complex components may warrant substantial introductory commentary.
- At the function or method level, communicate the purpose and intended behavior of the operation, including significant assumptions, guarantees, constraints, and side effects where these are not readily apparent.
- Within an implementation, provide localized commentary where it assists the reader in understanding conceptual transitions, non-obvious decisions, edge cases, invariants, workarounds, or unusual behavior.

Place commentary near the concepts to which it applies. Prefer establishing context before the reader encounters the implementation details that depend upon it.

Where understanding depends on external specifications, platform behavior, architectural decisions, algorithms, or other documented material, provide references to the relevant authoritative sources. Summarize the information necessary to understand its local significance rather than unnecessarily reproducing the external material.

**Qualification:** Commentary should be proportionate to the complexity and subtlety of the concept being described, rather than to the physical size of its implementation.

Do not require commentary for every declaration, function, or conceptual paragraph. Simple, readily comprehensible operations may require no commentary, while a single statement with subtle implications may warrant a substantial explanation.

Avoid commentary that merely translates source code into prose. Prefer improving the naming, structure, or composition of the software when doing so would communicate the intended meaning more effectively.

Do not, however, assume that well-composed software eliminates the need for commentary. Motivation, historical context, external constraints, and design rationale often cannot be expressed adequately through source code alone.

Maintain commentary alongside the software it describes. Incorrect or obsolete commentary may be more detrimental to comprehension than its absence.

**Evaluation:** Does the commentary provide information that meaningfully assists comprehension? Is it appropriate to the level of abstraction at which it appears? Is necessary context established before the reader needs it? Are non-obvious decisions and constraints explained where they arise? Does the commentary reduce the reader's cognitive effort sufficiently to justify the attention it requires?

