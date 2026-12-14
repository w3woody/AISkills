### Behavioral Transparency

**Preference:** Prefer expressing software so that its significant behavior, guarantees, and consequences are apparent at the level of abstraction at which the reader reasons about it.

**Rationale:** A reader may understand the operations performed by software without understanding their consequences. Behavior that is concealed by an interface, implicit in a sequence of operations, or dependent on unstated assumptions can lead the reader to construct an incomplete or inaccurate mental model.

**Application:** Communicate significant preconditions, postconditions, side effects, and failure behavior through the interfaces, types, structure, and commentary of the software, as appropriate.

Where behavior depends on state, prefer representations that make meaningful states, transitions, and invariants apparent. Where relevant, communicate the effects of failure, cancellation, concurrent execution, and resource ownership.

Prefer expressing guarantees and constraints directly in the software where doing so provides a clearer or more reliable expression of the intended behavior. Use commentary to establish behavioral information that cannot be adequately expressed through the software itself.

**Qualification:** Behavioral transparency does not require exposing implementation details that are incidental to the abstraction. The relevant information is that which may affect the reader's reasoning about the unit and its interactions with other units.

Do not burden interfaces or implementations with elaborate representations of behavior that is already readily apparent or adequately established by existing conventions.

**Evaluation:** Can the reader determine the significant conditions under which the unit operates, the guarantees it provides, and the consequences of its execution? Could a reasonable interpretation of the composition lead to an incorrect expectation about its behavior?
