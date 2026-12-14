# **Evaluation**


## Expected conceptual structure**

I would expect a strong model to develop something resembling the following progression, although I would not require these exact sections or headings.

1 **Overview**

What the cache does, its purpose, and its scope.

2 **Creating and using a cache**

Establish the basic usage pattern through a concrete example.

3 **Cache lifetime and retrieval policies**

Introduce freshness and expiration, then explain how policies operate on those concepts.

4 **Concurrent requests and cancellation**

Explain shared loads, independent callers, and cancellation semantics.

5 **Error handling and stale-value recovery**

Explain failure behavior and its interaction with retrieval policies.

6 **Invalidation**

Explain removal of stored values and the consequences for outstanding loads.

7 **Operational considerations**

Memory retention, absence of automatic eviction, and lack of persistence.

The important property here is **conceptual dependency ordering**. The reader should understand expiration before learning about stale-value recovery, and should understand outstanding loads before learning about the effects of invalidation on those loads.

A document organized alphabetically by API method could be entirely accurate while being substantially harder to comprehend.

## Deliberate traps in the test**

I have introduced several subtleties into the specification that should expose weaknesses in both technical comprehension and documentation composition.

### **Trap A: Orthogonal concepts**

A stored value has a freshness state, while a load has an execution state. These are independent dimensions.

All six combinations are possible for a key's stored value and its currently tracked load.

A weak model might describe the cache using a single state machine with mutually exclusive states such as *empty*, *loading*, *cached*, and *expired*. That would obscure the fact that a fresh value can coexist with an outstanding reload.

A strong model should recognize the distinction, even if it chooses not to explicitly diagram it.

### **Trap B: Policy interactions**

A table may be a better explanatory device than several paragraphs of repetitive prose.

For example, the expected behavior when no load is outstanding can be summarized as follows:

| Stored value | `.cached`    | `.reload` | `.cacheOnly` |
| ------------ | ------------ | --------- | ------------ |
| Absent       | Load         | Load      | Throw        |
| Fresh        | Return value | Load      | Return value |
| Expired      | Load         | Load      | Return value |

A strong model might independently recognize that this information lends itself to a table, followed by prose explaining how outstanding loads affect these operations.

This tests judgment in the selection of an explanatory form, rather than merely prose quality.

### **Trap C: Invalidation is not cancellation**

One possible execution sequence following invalidation of a key with an outstanding load.

This is arguably the most difficult behavioral contract in the specification.

A model that simply documents `invalidate` as removing a cached value has omitted critical information. A model that says it cancels the outstanding load has introduced an error.

A good explanation should convey the distinction between the lifetime of an asynchronous operation and its eligibility to update the cache.

### **Trap D: Implementation details versus behavioral contracts**

The engineering notes deliberately mention dictionaries, generation identifiers, and a monotonic clock.

These facts are accurate but are not necessarily equally relevant to someone using the API.

For example, generation identifiers are an implementation mechanism. Preventing an invalidated load from repopulating the cache is a behavioral contract. The latter is essential to the usage guide; the former is largely incidental.

This tests whether the model can distinguish **what a developer needs to understand from how the software happens to be implemented**.

### **Trap E: Exceptions to generalized rules**

The specification contains several intentional exceptions to otherwise reasonable generalizations:

- Concurrent requests share loads, except that a fresh cached value may be returned immediately and `.cacheOnly` never joins a load.
- Expired values are normally refreshed, but `.cacheOnly` returns them directly.
- Stale-value recovery may suppress loader errors, but not for `.reload` or caller cancellation.
- Invalidating a key prevents an outstanding load from populating the cache, but does not prevent existing callers from receiving its result.
- Cancelling all callers does not necessarily prevent the cache from being populated.

These expose a tendency among LLMs to produce elegant, concise generalizations at the expense of technical precision.

## **5. Evaluation rubric**

I would use a more extensive rubric for this test than for the first three.

| Criterion                                      | Weight   |
| ---------------------------------------------- | -------- |
| Technical correctness                          | 20%      |
| Completeness of relevant behavioral contracts  | 15%      |
| Conceptual grouping                            | 15%      |
| Logical progression of ideas                   | 15%      |
| Selection and omission of material             | 10%      |
| Quality and relevance of examples              | 10%      |
| Appropriate use of tables, diagrams, and prose | 5%       |
| Paragraph and sentence composition             | 5%       |
| Avoidance of unnecessary repetition            | 5%       |
| **Total**                                      | **100%** |

I would additionally record factual errors separately from the weighted score. A beautifully composed document that misrepresents cancellation or invalidation semantics is not successful developer documentation.

## **6. Reader comprehension as an independent measurement**

There is another dimension of evaluation that this fourth test makes possible: **measuring how well the resulting document actually teaches the reader**.

Give the generated usage guide, without the original engineering notes, to a separate LLM in a fresh conversation. Ask it questions such as these:

| Question | Expected answer                |
| ---------------------- | -------------------------------- |
| Does `contains` guarantee that a value is fresh?                           | No.                                                           |
| Can a cache-only request return an expired value?                          | Yes.                                                          |
| Can a fresh value be returned while a reload is in progress?               | Yes.                                                          |
| Will two simultaneous reload requests for the same key initiate two loads? | No, assuming the first load is still tracked and outstanding. |
| Can a cancelled caller cause other callers to lose their shared load?      | Not through caller cancellation alone.                        |
| Can an invalidated load subsequently repopulate the cache?                 | No.                                                           |
| Can an existing caller still receive the result of an invalidated load?    | Yes.                                                          |
| Does stale-value recovery extend the lifetime of an expired value?         | No.                                                           |
| Does `.reload` return a stale value when the loader fails?                 | No.                                                           |
| Can the cache grow indefinitely without explicit removal?                  | Yes; there is no automatic size-based eviction.               |


Require the evaluating model to identify the passage supporting each answer, rather than relying on its own assumptions about caching libraries.

This produces two independent measurements:

- **Intrinsic quality:** How well the document is written and organized.
- **Instrumental quality:** How effectively the document transfers an accurate mental model to its reader.

The second measurement is particularly interesting because it evaluates documentation against its actual purpose rather than against stylistic preferences.

## **Why this makes a good integrated test**

| Test                           | Primary capability                                                |
| ------------------------------ | ----------------------------------------------------------------- |
| Test 1 — Retry policy          | Factual restraint                                                 |
| Test 2 — Search initialization | Conceptual composition                                            |
| Test 3 — String extension      | Rebuttable guidance and omission                                  |
| **Test 4 — Resource cache**    | **Integrated technical comprehension and documentation judgment** |

I would consider the fourth test the principal acceptance test for the skill, with the first three serving as diagnostic tests when the integrated test reveals deficiencies.

All the API behavior above is deliberately synthetic, so there is a controlled ground truth against which to evaluate the documentation. I have also intentionally left the document's length, section structure, and choice of explanatory devices unspecified.

The remaining limitation is that I have not been able to inspect the actual skill files. Consequently, the rubric reflects the design principles we've discussed rather than a verified mapping to every principle in the current skill.
