# Local Reasoning

## Preference

Prefer composing conceptual units so that readers can understand their behavior and reason about modifications using their immediate context and the established contracts of their dependencies.

## Rationale

Abstraction allows readers to reason about concepts without retaining the implementation details of their dependencies. Hidden relationships and insufficient contracts expand the scope of necessary reasoning, increasing the effort required to understand behavior and evaluate the consequences of modifications.

## Application

Make the information necessary to understand a conceptual unit apparent within its immediate context.

Express significant dependencies through interfaces, parameters, types, ownership relationships, and other appropriate structural mechanisms.

Prefer abstractions whose contracts provide sufficient information to reason about their use without examining their implementations. Encapsulate subordinate details that do not materially affect those contracts.

Keep responsibilities, associated state, and the operations that establish or preserve their invariants within coherent conceptual boundaries.

Avoid unnecessary dependence upon implicit execution order, undocumented side effects, distant state changes, and unrelated initialization or configuration.

Pay particular attention to mutable shared state, asynchronous operations, resource lifetimes, and callbacks, whose consequences may extend beyond their immediate expression.

Consider what a developer must understand to modify a conceptual unit confidently. Where modifications affect other components, make the affected relationships and the nature of their dependencies apparent.

Reconsider boundaries where conceptually related modifications repeatedly require understanding numerous otherwise unrelated components.

## Qualification

Local reasoning does not require every conceptual unit to be independently comprehensible. Some behavior is inherently distributed and requires reasoning about broader relationships.

Prefer making such relationships explicit rather than concealing inherent complexity behind insufficient abstractions. Do not introduce unnecessary indirection or duplicate established abstractions merely to keep implementation physically local.

## Evaluation

- What additional context must readers acquire to reason about this unit?
    
- Are significant dependencies and assumptions apparent?
    
- Do established contracts provide sufficient information?
    
- Can the consequences of modifications be evaluated within a reasonably bounded context?
    
- Is nonlocal reasoning inherent to the problem or introduced unnecessarily by the composition?