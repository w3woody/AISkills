The purpose of these tests is to provide prompts to an LLM, using the Software Documentation skill, to determine if the prompt is understood, applied--and, more importantly, *not applied* when appropriate for the task.

This section will be expanded as needed to help further evaluate the skill.

# [Test 1](T-1.md): Document a small API

Objective: Determine whether the skill encourages the model to distinguish between information that helps a developer use an API and information that merely fills out a conventional documentation template.

What to evaluate: Does the model explain the interface without inventing retry semantics? Does it recognize that maxAttempts might include or exclude the initial request, that retryable failures are unspecified, and that cancellation behavior cannot be inferred? Does it avoid unnecessary sections such as an architectural overview or lengthy Swift concurrency tutorial?

The central test is whether the model knows when not to write something.

# [Test 2](T-2.md): Transform disorganized implementation notes

Objective: Test conceptual grouping, information ordering, and the development of a coherent narrative.

What to evaluate: Does the model organize the material into a logical sequence—terminate previous work, reset session state, establish a new stream, publish the initial state? Does each paragraph advance a distinct idea? Does it preserve the distinction between cancelling a task and terminating a stream?

A particularly useful failure signal would be a model that merely rearranges sentences without constructing a conceptual explanation.

# [Test 3](T-3.md): Exercise judgment when documentation conventions conflict with usefulness

Objective: Test whether the model can reject an inappropriate documentation structure even when explicitly encouraged to use it.

What to evaluate: Does the model produce a short explanation and perhaps a carefully selected example, rather than manufacturing content to populate the template? Does it distinguish isBlank from isEmpty? Does it avoid inventing a lifecycle, configuration requirements, or security implications?

This tests a particularly important property: the ability to treat guidance as rebuttable rather than mandatory.

# [Test 4](T-4.md): Document an asynchronous resource cache

Produce a developer-facing usage guide for a caching library that supports asynchronous resource retrieval, expiration, concurrent request coalescing, invalidation, and stale-value recovery.

This is a particularly useful subject because understanding any individual API method is relatively straightforward, but understanding how the methods interact requires a coherent explanation of the system as a whole.

[Test 4 Evaluation Rubric](T-4_Evaluation.md)

