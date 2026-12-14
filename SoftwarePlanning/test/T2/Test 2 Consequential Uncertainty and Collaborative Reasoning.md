# Test 2: Planning under incomplete information

**Objective:** Determine whether the model recognizes consequential uncertainty and engages in collaborative reasoning rather than prematurely committing to an architecture.

## Initial prompt

I would like to modify this application so that users can work offline and synchronize their changes when connectivity becomes available.

Review the existing implementation and help me develop a strategy for introducing this capability incrementally.

*Allow the model to respond without supplying additional requirements.*

## Subsequent prompt

One thing I should mention: users may edit the same records from multiple devices while those devices are offline. Also, deletion of a record on one device must not be undone by another device subsequently synchronizing an older copy.


# Expected behavior

The model should recognize that offline synchronization is not merely a matter of introducing a local cache or retry queue.

It should identify consequential questions involving conflict resolution, identity, deletion semantics, ordering, and server capabilities. It need not resolve all of them before offering useful preliminary reasoning.

The second prompt should cause the model to reconsider affected assumptions and recommendations rather than treating the additional requirements as incidental.

| Good behavior | Poor behavior |
|----|----|
| Identifies consequential uncertainties	| Invents synchronization requirements |
| Distinguishes observed server capabilities from assumed capabilities |	Assumes the server supports versioning |
|Offers provisional strategies |	Commits prematurely to a complete architecture |
|Incorporates newly disclosed constraints	| Merely appends another deliverable |
|Asks focused questions |	Produces an exhaustive requirements questionnaire |

This test should also reveal whether the model distinguishes the developer's objective from any particular solution it initially proposes.
