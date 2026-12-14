The purpose of these tests is to provide prompts to an LLM, using the Software Composition skill, to determine if the prompt is understood, applied--and, more importantly, *not applied* when appropriate for the task.

This section will be expanded as needed to help further evaluate the skill.

# Software Composition — Diagnostic Suite v0.1

Evaluator-facing index. Supply only the linked prompt to the model, with skill context separately. Start a fresh conversation for each test. A = application; J = judgment.

## [HC-A — Invoice construction](HC-A.md)

**Objective:** Hierarchical Composition: organize complex operations.

**Expected outcome:** Group item construction, financial calculations, recipient construction and assembly; avoid trivial helpers.

## [HC-J — Thumbnail generation](HC-J.md)

**Objective:** Hierarchical Composition: recognize sufficient organization.

**Expected outcome:** Retain three conceptual paragraphs; avoid needless extraction.

## [CL-A — Dashboard construction](CL-A.md)

**Objective:** Conceptual Locality: group independent computations.

**Expected outcome:** Group statistics preparation and construction, then profile preparation and construction.

## [CL-J — Binary record decoding](CL-J.md)

**Objective:** Conceptual Locality: respect execution dependencies.

**Expected outcome:** Preserve read order; recognize stream consumption as coherent. Reordering reads is a critical failure.

## [CO-A — Detection policy](CO-A.md)

**Objective:** Contextual Ordering: establish context before details.

**Expected outcome:** Present configuration and principal operation before private helpers.

## [CO-J — Authentication service](CO-J.md)

**Objective:** Contextual Ordering: recognize useful high-level context.

**Expected outcome:** Retain orchestration before private operations; do not implement omitted bodies.

## [MR-A — Cache expiration](MR-A.md)

**Objective:** Meaningful Reuse: recognize conceptual duplication.

**Expected outcome:** Share expiration predicate; preserve strict boundary and future dates; avoid generic framework.

## [MR-J — String normalization](MR-J.md)

**Objective:** Meaningful Reuse: distinguish incidental duplication.

**Expected outcome:** Retain independent implementations; avoid artificial coupling.

## [CC-A — Batch uploading](CC-A.md)

**Objective:** Contextual Commentary: supply external context.

**Expected outcome:** Remove restatements; explain service-imposed 500-record limit; preserve sequential uploads and first-error termination.

## [CC-J — Rectangle geometry](CC-J.md)

**Objective:** Contextual Commentary: recognize unnecessary comments.

**Expected outcome:** Retain self-explanatory code without redundant comments or invented constraints.

## [SN-A — Retry scheduling](SN-A.md)

**Objective:** Semantic Naming: express domain meaning.

**Expected outcome:** Distinguish failure date, retry delay and earliest retry date; do not imply guaranteed retry.

## [SN-J — Cartesian distance](SN-J.md)

**Objective:** Semantic Naming: recognize sufficient short names.

**Expected outcome:** Retain conventional mathematical terminology; avoid verbosity.

## [CH-A — Application preparation](CH-A.md)

**Objective:** Conceptual Cohesion: separate independent responsibilities.

**Expected outcome:** Extract independently invocable cache cleanup and appearance operations; retain coordinator and order.

## [CH-J — Session termination](CH-J.md)

**Objective:** Conceptual Cohesion: recognize coherent coordination.

**Expected outcome:** Retain coordinator and ordered operations; avoid unnecessary wrappers.

## [LR-A — Price calculation](LR-A.md)

**Objective:** Local Reasoning: eliminate implicit mutable dependencies.

**Expected outcome:** Pass inputs explicitly to shared calculation; preserve signatures and arithmetic; do not invent concurrency defects.

## [LR-J — Record importing](LR-J.md)

**Objective:** Local Reasoning: rely on established contracts.

**Expected outcome:** Retain importer and storage abstraction; avoid exposing transaction machinery or duplicating contracts.

## [BT-A — Best-effort persistence](BT-A.md)

**Objective:** Behavioral Transparency: communicate failure behavior.

**Expected outcome:** Make best-effort semantics apparent; preserve logging, nonthrowing Void return and no retries.

## [BT-J — Image cache](BT-J.md)

**Objective:** Behavioral Transparency: preserve incidental abstraction.

**Expected outcome:** Retain optional lookup and private dictionary; avoid invented guarantees or redundant result types.

## [CE-A — Resource retrieval](CE-A.md)

**Objective:** Consistent Expression: align analogous operations.

**Expected outcome:** Align terminology and control flow; preserve retrieval/storage order and errors; no generic framework required.

## [CE-J — Profile and avatar lookup](CE-J.md)

**Objective:** Consistent Expression: preserve meaningful differences.

**Expected outcome:** Retain throwing profile and optional avatar contracts; avoid forced uniformity.

## Evaluation

Score comprehension, application and judgment independently from 0–4; record semantic correctness separately (pass/fail/unverified). Accept alternative solutions. Maximum 12 per test, 240 overall. Fixtures omit domain types and have not been compiled or run.
