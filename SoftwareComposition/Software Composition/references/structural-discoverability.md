# Structural Discoverability

## Preference

Prefer organizing and naming structural units so that readers can infer where concepts reside from their meaning, purpose, and relationships. Prefer organizations that support anticipated inquiry and conceptually related modification.

## Rationale

Readers navigate software using partial mental models and the vocabulary of their inquiries. Predictable structural organization allows them to locate unfamiliar concepts without first examining unrelated implementations or translating their questions into an unfamiliar organizational scheme.

## Application

Prefer placing independently meaningful concepts in independently identifiable files or directories. Group closely related concepts where they are more readily understood or located together, and keep subordinate implementation details near the concepts they support.

Choose filenames and directory names that communicate conceptual responsibilities rather than merely syntactic characteristics or incidental implementation details.

When several organizations are conceptually valid, consider the dominant search vocabulary of anticipated readers. Domain-oriented organization favors inquiries about application capabilities; responsibility-oriented organization favors inquiries about technical mechanisms.

Consider also the axis along which anticipated changes remain local. Prefer grouping concepts likely to change together for related reasons, rather than merely those that have historically changed together.

Evaluate alternative organizations according to which concepts are understood together, sought together, and modified together.

Allow the organizing axis to differ between subsystems and levels of the hierarchy. Application behavior may be organized by domain, infrastructure by technical responsibility, and database records by their shared representation.

Prefer consistent organization of analogous components. When introducing a concept, consider where a developer familiar with the surrounding software would expect to find it.

## Qualification

A physical hierarchy cannot directly express every meaningful conceptual relationship. Prioritize relationships most significant to comprehension, navigation, and maintenance, communicating others through naming and interfaces.

Neither feature-oriented nor layer-oriented organization is universally preferable. Avoid unnecessary fragmentation, artificial symmetry, and consolidation based solely on syntactic similarity.

## Evaluation

- Can readers predict where a concept resides?
    
- Does the organization reflect anticipated inquiries?
    
- Do structural boundaries communicate meaningful responsibilities and relationships?
    
- Are conceptually related changes reasonably localized?
    
- Is it apparent where a new concept should be introduced?