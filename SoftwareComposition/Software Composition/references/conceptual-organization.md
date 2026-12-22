# Conceptual Organization

## Preference

Prefer organizing related concepts into coherent, hierarchical units whose constituent elements collectively express an identifiable purpose. Avoid unnecessarily interleaving independent concerns.

## Rationale

Readers manage complexity by treating related elements as conceptual units whose constituent details need not be retained simultaneously. Hierarchical composition allows this process to occur recursively. When software fails to express these relationships, readers must reconstruct its conceptual organization themselves.

## Application

Group elements according to meaningful relationships, including shared purpose, responsibility, representation, ownership, and behavior.

Where several operations collectively accomplish a recognizable purpose, prefer presenting them together as a conceptual paragraph. Avoid interleaving independent operations merely because their execution order permits it.

Use whitespace, names, comments, functions, types, files, directories, and modules to communicate conceptual boundaries at their appropriate scales.

As the number of independently meaningful constituents grows beyond approximately seven, plus or minus two, consider whether meaningful intermediate conceptual units would improve comprehension.

Consider conceptual diversity rather than merely counting artifacts. A large homogeneous collection may remain readily comprehensible, while a smaller heterogeneous collection may warrant subdivision.

Balance conceptual breadth against hierarchical depth. Introduce additional boundaries where they express meaningful relationships rather than merely partition implementation.

Reconsider conceptual boundaries as software evolves and responsibilities accumulate, diverge, or converge.

## Qualification

Execution dependencies, resource lifetimes, synchronization, and other behavioral constraints may require conceptually distinct operations to be interleaved.

The numerical breadth heuristic is a trigger for reconsideration, not a structural limit. Avoid arbitrary subdivision or unnecessary abstraction that increases cognitive or navigational effort.

## Evaluation

- Do related elements form recognizable conceptual units?
    
- Are independent concerns unnecessarily interleaved?
    
- Does the hierarchy communicate meaningful relationships?
    
- Can readers comprehend larger concepts without retaining their constituent details?
    
- Would subdivision or consolidation improve comprehension?