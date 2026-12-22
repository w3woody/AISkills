# Transferable Understanding

## Preference

Prefer expressing equivalent concepts consistently and consolidating meaningfully repeated concepts and behavior so that readers can reuse previously acquired understanding. Prefer differences in expression to correspond to meaningful differences.

## Rationale

Consistent expression and meaningful reuse allow readers to apply established knowledge rather than reconstruct equivalent concepts independently. Unnecessary variation requires readers to determine whether differences are significant, while inappropriate consolidation requires them to understand abstractions that lack conceptual unity.

## Application

Express equivalent concepts using consistent terminology, naming conventions, structural arrangements, interfaces, and implementation patterns.

Where portions of the software perform analogous operations, prefer analogous expression when their semantics are equivalent. This includes recurring concerns such as error handling, resource management, state transitions, and asynchronous behavior.

Consider whether repeated implementations express a common concept, responsibility, or behavioral contract. Where they do, prefer an abstraction that allows understanding to be acquired once and applied wherever the concept is used.

Distinguish semantic equivalence from syntactic similarity. Identical implementations may represent independent concepts that should evolve separately; different implementations may express the same underlying conceptual operation.

Consider whether repeated implementations are likely to change together for conceptually related reasons.

Where concepts are analogous but not equivalent, prefer consistent expression without necessarily consolidating their implementations.

Extend established conventions where they remain appropriate. Where conventions or shared abstractions no longer reflect the concepts they represent, reconsider them coherently rather than accumulating unexplained exceptions.

## Qualification

Meaningful reuse does not require eliminating all duplication. Independent implementations may be preferable where consolidation introduces excessive indirection, parameterization, coupling, or conditional behavior.

Consistency should communicate meaningful equivalence rather than impose artificial uniformity. Avoid speculative abstractions justified solely by anticipated future reuse.

## Evaluation

- Can readers reuse understanding acquired elsewhere in the software?
    
- Are equivalent concepts expressed consistently?
    
- Do differences in expression communicate meaningful differences?
    
- Does repeated implementation represent conceptual equivalence or incidental similarity?
    
- Does consolidation reduce cognitive effort or introduce unnecessary complexity?