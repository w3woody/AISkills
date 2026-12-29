# Reference Organization

## Preference

Prefer organizing reference material so that specific interfaces and their significant contracts can be readily located and understood using their immediate context and the established conceptual model of the API.

## Rationale

Reference material is frequently consulted non-sequentially. Unlike a reader developing an initial understanding of an API, a reader consulting a reference may already understand its principal concepts and seek information about a particular operation, type, or aspect of behavior.

Reference material that requires the reader to reconstruct information from a larger narrative, inspect unrelated interfaces, or investigate implementation details increases the effort required to retrieve and understand that information.

## Application

Provide reference information for the interfaces exposed to the intended consumers of the API, including relevant types, operations, properties, configuration values, callbacks, and endpoints.

Prefer grouping related interfaces according to their conceptual responsibilities when doing so assists retrieval and communicates meaningful relationships.

Describe each interface fully, following the Reference Entry Format established in the skill: its declaration, parameters, return value, exceptions and errors, purpose and discussion, and cross-references — presented with the structured contract before the prose. Omission applies per element, never to the entry as a whole; a signature accompanied by a one-line gloss belongs to the Summary, not the Reference. The reference is not a listing or table of the interface's members; a listing belongs in the document's Summary.

Prefer descriptions that communicate information not already apparent from the declaration. Preserve the precise terminology and signatures of the interfaces being described.

Use consistent forms of expression for comparable interfaces so that readers can readily identify similarities and meaningful differences.

Where several interfaces share a significant behavioral contract, consider establishing that contract in the description of their enclosing conceptual unit. Provide references or localized explanations where necessary to make individual entries comprehensible.

## Qualification

Reference entries need not reproduce the conceptual overview or usage narrative. They may rely on concepts and conventions established elsewhere in the documentation.

However, repeating a concise explanation of a significant constraint may be preferable to requiring the reader to navigate elsewhere to determine whether an operation can be used correctly.

Do not require every interface to have an extensive description. Omitting an element of the entry format that the declaration already communicates fully is preferable to manufacturing content; a declaration accompanied by a brief explanation may be sufficient when its behavior is readily apparent.
Do not require every interface to have an extensive description. Omitting an element of the entry format that the declaration already communicates fully is preferable to manufacturing content; a declaration accompanied by a brief explanation may be sufficient when its behavior is readily apparent. "Readily apparent" is judged per element, however: a parameter whose meaning carries a sentinel value, an ownership contract, or a unit convention still requires explanation, and the entry's prose still states the operation's purpose.
Do not introduce functional groupings when a small collection of interfaces can be understood and navigated more readily as a whole.

Where authoritative reference material already exists, consider referring to it rather than reproducing it unnecessarily.

## Evaluation

- Can the reader readily locate information about a particular interface?
- Can the reader determine its significant behavior without reconstructing the surrounding narrative or examining its implementation?
- Does each entry describe its interface fully, rather than reducing the reference to a listing?
- Does each entry present its structured contract (parameters, return, errors where applicable) and enough discussion that a reader can use the interface correctly without consulting other entries?
- Do groupings communicate meaningful relationships?
- Is the reference sufficiently complete for its intended purpose without introducing unnecessary detail?