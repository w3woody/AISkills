# Code Examples

## Preference

Prefer code examples that demonstrate coherent use cases through clearly composed software, illustrating the concepts and significant behavioral requirements necessary to use the API correctly.

## Rationale

Code examples allow the reader to relate abstract descriptions of an API to concrete operations and their relationships. A coherent example can establish an understanding of how several capabilities interact that may be difficult to acquire from isolated interface descriptions.

Poorly composed examples, unnecessary implementation complexity, and omitted behavioral requirements may obscure the concepts being demonstrated or lead the reader to construct an inaccurate mental model of the API.

## Application

Prefer developing examples around meaningful operations or use cases. Where appropriate, demonstrate the lifecycle of the API, including initialization, configuration, principal operations, resource ownership, cancellation, and termination.

Apply the following principles of software composition to example code:

- Organize related operations into coherent conceptual units, using whitespace and structural boundaries to communicate their relationships.
- Introduce concepts in an order that establishes the context necessary to understand subsequent operations.
- Keep conceptually related operations together, minimizing the interleaving of independent concerns.
- Use names that communicate the meaning and role of the concepts they represent.
- Express equivalent concepts consistently while preserving meaningful distinctions.
- Use comments to establish necessary context and explain non-obvious behavior rather than restating readily apparent operations.
- Make significant behavioral requirements and consequences apparent at the level of abstraction being demonstrated.

Prefer examples that isolate the concepts being explained without introducing unnecessary infrastructure, abstractions, or unrelated implementation concerns.

Use accompanying prose to establish the purpose of an example and explain significant relationships or behavior that cannot be readily inferred from the code itself.

Ensure that examples accurately represent the interfaces and behavior of the API. Identify pseudocode, omitted implementation details, and assumptions where they are necessary to understand the example.

## Qualification

An example need not constitute a complete executable program. A short fragment may communicate an individual concept more effectively than a complete application.

Conversely, do not omit initialization, synchronization, error handling, cleanup, or other significant operations when their absence would communicate an incorrect or misleading usage pattern.

Do not introduce abstractions solely to demonstrate software composition principles. The composition of the example should serve the concept being illustrated.

## Evaluation

- Does the example communicate a recognizable purpose?
- Can the reader understand how its constituent operations contribute to that purpose?
- Does it accurately demonstrate the significant requirements of using the API?
- Is incidental complexity minimized without concealing behavior necessary for correct use?