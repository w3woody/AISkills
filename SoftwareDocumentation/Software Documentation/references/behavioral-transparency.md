# Behavioral Transparency

## Preference

Prefer documenting an API so that its significant behavior, guarantees, assumptions, and consequences are apparent at the level of abstraction at which the reader reasons about it.

## Rationale

A reader may understand how to invoke an operation without understanding the consequences of its execution. Behavior that is implicit in an interface, dependent on unstated assumptions, or apparent only through examination of the implementation may lead the reader to construct an incomplete or inaccurate mental model.

Documentation establishes the behavioral context necessary for the reader to reason about the API without reconstructing its implementation.

## Application

Communicate significant preconditions, postconditions, invariants, guarantees, constraints, and side effects where they affect the reader's reasoning about the API.

Where behavior depends on state, explain meaningful states, transitions, and the conditions under which operations are valid.

Where relevant, explain the behavior of the API with respect to failure, cancellation, concurrent execution, resource ownership, resource lifetime, and interactions with external systems.

Distinguish the guarantees provided by the API from characteristics of its current implementation that consumers should not necessarily depend upon.

Distinguish established behavior from inferred behavior, intended behavior, and assumptions that cannot be verified from the available information.

Where the behavior of an interface depends on external specifications, platform behavior, configuration, or other documented contracts, establish the information necessary to understand those dependencies and provide appropriate references.

Ensure that narrative explanations, code examples, and reference descriptions communicate compatible behavioral expectations.

## Qualification

Behavioral transparency does not require exposing implementation details that are incidental to the abstraction. The relevant information is that which may affect the reader's reasoning about the API, its suitability, or the consequences of its use.

Do not burden explanations with exhaustive descriptions of behavior that is readily apparent or adequately established by existing conventions.

Do not present observed implementation behavior as an intentional guarantee without sufficient evidence. Where significant behavior cannot be established, communicate the uncertainty rather than inventing a contract.

## Evaluation

- Can the reader determine the significant conditions under which the API operates, the guarantees it provides, and the consequences of its use?
- Can the reader reason about relevant failure modes, state transitions, and resource obligations?
- Could a reasonable interpretation of the documentation lead to an incorrect expectation about the API's behavior?
- Are the documented guarantees supported by the available information?