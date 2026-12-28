# Progressive Disclosure

## Preference

Prefer presenting information at the level of abstraction and detail appropriate to the reader's current understanding and purpose, allowing more detailed understanding to be acquired as necessary.

## Rationale

Readers do not need to understand every aspect of a concept before reasoning about it at a higher level of abstraction. Presenting subordinate details prematurely may obscure the purpose of a concept and increase the cognitive effort required to understand it.

Conversely, withholding information necessary to understand a concept or reason about its consequences may cause the reader to construct an incomplete or inaccurate mental model.

## Application

Establish the purpose, responsibilities, and significant relationships of an API before developing the details of its constituent interfaces.

Prefer presenting concepts initially at a level of abstraction sufficient to understand their role in the larger system. Introduce subordinate details when they become relevant to the explanation or to the reader's intended use.

Distinguish information necessary for understanding the API from information necessary for performing a particular operation or investigating a particular aspect of its behavior.

Use the hierarchical organization of the documentation to allow readers to acquire additional detail without requiring them to process all available information.

Where appropriate, provide references to more detailed explanations, specifications, or interface descriptions.

## Qualification

Progressive disclosure does not justify withholding significant constraints, assumptions, or behavioral characteristics that materially affect the reader's understanding of the concept presently being described.

Some details must be introduced early because they determine whether the API is appropriate or establish the conditions under which it can be used correctly.

Do not introduce additional levels of explanation or indirection when a concept can be communicated adequately in a single passage.

## Evaluation

- Is the information presented at each level appropriate to the reader's current purpose?
- Can the reader understand the larger concept without first understanding all its constituent details?
- Is necessary information available when it becomes relevant?
- Does the explanation introduce complexity before the reader has sufficient context to understand its significance?