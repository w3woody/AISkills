# Semantic Clarity

## Preference

Prefer expressing concepts through names, structures, and implementations that communicate their meaning, purpose, responsibilities, and significant behavior. Minimize the inference required to establish what the software represents or accomplishes.

## Rationale

When software expresses implementation mechanics without communicating their significance, readers must reconstruct the underlying meaning and intent. Clear semantic expression allows readers to recognize concepts directly and establish accurate expectations about their behavior.

## Application

Choose names that communicate conceptual meaning and responsibility, drawing upon established domain terminology and technical vocabulary.

Where a concept has an identity independent of its representation, prefer naming the concept rather than its implementation mechanism. Distinguish concepts with materially different meanings even when their representations are similar.

Choose the specificity of names according to their scope and surrounding context. A narrowly scoped name may rely upon established local understanding; a broadly visible name may require greater specificity.

Prefer implementations that express recognizable conceptual operations rather than requiring readers to reconstruct them from incidental mechanics.

Introduce intermediate names or abstractions where they clarify meaningful relationships or transformations. Avoid intermediate declarations that merely restate obvious operations.

Make significant behavior apparent, particularly mutation, side effects, failure conditions, resource ownership, asynchronous execution, state transitions, and behavioral guarantees.

Prefer communicating these properties through interfaces, types, naming, and structure. Supply commentary where significant meaning or behavior cannot otherwise be adequately expressed.

## Qualification

Semantic clarity does not require expressions to be understandable independently of their context. Established mathematical notation, domain terminology, and language idioms may communicate meaning more effectively than expanded descriptions.

Do not conceal implementation mechanics that are themselves significant to comprehension. Avoid attempting to encode every behavioral property into a name where other expressive mechanisms are more appropriate.

## Evaluation

- Do names communicate conceptual meaning and responsibility?
    
- Are materially different concepts distinguishable?
    
- Is the intent apparent without unnecessary reconstruction of implementation mechanics?
    
- Are significant behavior, constraints, and side effects apparent?
    
- Does the software establish accurate expectations about its behavior?