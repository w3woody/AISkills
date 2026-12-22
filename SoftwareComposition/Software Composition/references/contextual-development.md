# Contextual Development

## Preference

Prefer presenting concepts in an order that establishes the understanding necessary to comprehend subsequent concepts. Supply explanatory context where needed and where it becomes relevant.

## Rationale

Readers construct understanding incrementally, interpreting unfamiliar information in relation to previously understood concepts. Presenting information before establishing its necessary context requires readers to retain unresolved ideas, suspend comprehension, or reconstruct the intended progression.

## Application

Arrange operations and declarations according to meaningful conceptual progression rather than incidental implementation order, where dependencies permit.

Prefer establishing context before presenting concepts whose significance depends upon it.

Choose between top-down and bottom-up presentation according to the reader's needs. Present a larger concept first where it establishes the purpose of its subordinate details; present foundational concepts first where they are necessary to comprehend the larger concept.

Use commentary to communicate significant information that the implementation cannot readily express, including intent, rationale, assumptions, invariants, domain knowledge, and external constraints.

Place commentary near the concepts to which it applies and before the reader must rely upon the information it communicates.

Match explanations to their conceptual scope. Commentary introducing a function or conceptual paragraph should generally explain its purpose rather than enumerate its constituent operations.

Prefer improving naming, organization, or implementation where doing so eliminates the need for explanatory commentary. Avoid comments that merely translate executable statements into natural language.

## Qualification

Software has multiple entry points and no universally appropriate reading order. Execution dependencies, language conventions, and established project organization may constrain presentation.

Commentary introduces maintenance obligations. Prefer explanations of enduring intent, relationships, and constraints over descriptions of incidental mechanics.

## Evaluation

- Is necessary context established before it is needed?
    
- Must readers retain unresolved concepts or repeatedly navigate elsewhere?
    
- Does the presentation follow a meaningful conceptual progression?
    
- Does commentary contribute understanding beyond the implementation itself?
    
- Are explanations placed at an appropriate location and conceptual level?