# AISkills

A collection of skills that I've developed to help me when working with an AI Agent. Borrow from them as you wish.

## The Skills

There are three separate directories:

- **SoftwareComposition** - A skill to aid in writing understandable software
- **SoftwareDocumentation** - A skill to aid in writing documentation of API endpoints, interfaces and interface contracts
- **SoftwarePlanning** - A skill to aid in drafting plans for modifying or updating software. 

Within each directory is the core skill itself ("Software Composition", "Software Documentation", "Software Planning"), along with tests: test prompts and test vectors that can help in determining if the skill is having the desired effect.

**Under active development**:

- **SoftwarePRAuthoring** - A skill to summarize a Pull Request; that is, write a short executive summary of the changes made for others to review.
- **SoftwareReview** - A skill to help review a Pull Request. This produces an executive summary, provides a detailed explanation of what changed, reviews the code for readability, provides a summary of the changes on a per-file basis (that ties back in with what changed), and provides a list of risks or potential hot spots that are worthy of attention.
- **SoftareTeaching** - A skill to help aid the 'vibe coder' in understanding the code they're developing without slowing the 'vibe.' Provides a way for the AI agent to provide feedback or to aid the coder to understand the "how" and "why" code is being written, so to help the coder learn as they go. (This is how I learned to write code decades ago, using BASIC on a TRS-80 and typing in various examples; and to me this is the best way to learn: by experience building your own things.)

## Philosophy

I strongly believe that software development is not just 'writing code.' It is an exercise in developing, expressing and transforming coherent mental models into working software. 

Beyond that, the art of software development, documentation and planning are all acts of *composition* and *narration*:

- **Composition**: the arrangement of constituent elements into a coherent whole. This is where we concern ourselves with the selection, organization, hierarchy and relationships of multiple ideas and concepts into a larger idea or purpose.

- **Narration**: the sequental presentation of ideas, events, or information in a way that a reader can develop an understanding. With narration we're concerned with more than functionality but with *disclosure*: the sequence in which we disclose to the reader information so that a reader is not forced to scrub back and forth through a massive document, source file or project plan to reconstruct the mental model behind that work.

I further strongly believe the responsibility for making ideas and their relationships intelligble rests firmly with the author. If the reader is confused or lost, it is not because the reader is dumb, but because the author failed his responsibility.

Good composition reflects the way human beings understand complex ideas: by grouping related concepts into meaningful units, reasoning about those units at different levels of abstraction, and developing understanding incrementally. The organization of a work--be it software, a plan, documentation--should reveal these conceptual relationships in an orderly fashion, rather than requiring the author to reconstruct that meaning.

Software is, of course, first and foremost, *functional.* But there are many choices we can make in how we present software to aid or distract from understanding. For example, consider the two equivalent methods:

```
func makeDashboard(readings: [Double], username: String, region: String) -> Dashboard {
    let minimum = readings.min() ?? 0
    let displayName = username.trimmingCharacters(in: .whitespaces)
    let maximum = readings.max() ?? 0
    let regionCode = region.uppercased()

    let statistics = Statistics(minimum: minimum, maximum: maximum)

    let profile = Profile(name: displayName, region: regionCode)

    return Dashboard(statistics: statistics, profile: profile)
}
```

and 

```
func makeDashboard(readings: [Double], username: String, region: String) -> Dashboard {
    let minimum = readings.min() ?? 0
    let maximum = readings.max() ?? 0
    let statistics = Statistics(minimum: minimum, maximum: maximum)

    let displayName = username.trimmingCharacters(in: .whitespaces)
    let regionCode = region.uppercased()
    let profile = Profile(name: displayName, region: regionCode)

    return Dashboard(statistics: statistics, profile: profile)
}
```

They both do the same thing. They both gather statistics, gather profile information, then create a dashboard using the results.

But by ordering the presentation, we also improve comprehension. The second method is significantly easier to understand *precisely because it orders the operations in a manner which incrementally discloses what the method is doing.*

## The Principle of "Rebuttable Presumption."

If you review each of these skills, one core principle that has been added to each is the notion of a 'rebuttable presumption.'

A rebuttable presumption creates a preferred course of action or default position that should be followed through *unless there is a substantive reason to depart from it.* 

This is a cornerstone to these skills. When we ask an AI to create a document, to write a piece of software or to help draft a plan--we are not just asking for a mechanical transformation. We are, at some level, asking for the AI to use it's *judgement* in making choices. Unfortunately most of that judgement lacks guidance. And the goal here is to provide that guidance, without hindering the LLM from selectively applying or not aplying the rules as may be required to help improve comprehension.

Each principle is treated as a rebuttable presumption: something that should be followed--but may be departed from with the appropriate justification.

To give an example of this, a mechanical rule saying "all functions must have comments" would add detailed comments to the following code:

```
/// Function: add
///
/// Adds the value of two numbers, returning their sum.
///
/// @param a: The first value to add
/// @param b: The second value to add
/// @return The result of the addition.

func add(a: Int, b: Int) -> Int {
    /// Add the two numbers, returning the result
    return a + b
}
```

Is understanding aided with all of this ceremony? Or distracted from?

# License

Copyright (C) 2026 William Woody. Distributed with the MIT license.
