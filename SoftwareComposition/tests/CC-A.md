Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

The remote service rejects batches larger than 500 records. This contract cannot be changed by the client. Uploads are sequential and stop on first error.

```swift
func upload(_ records: [Record]) async throws {
    // Start at zero.
    var offset = 0

    while offset < records.count {
        // Calculate the end.
        let end = min(offset + 500, records.count)

        // Upload the records.
        try await service.upload(Array(records[offset..<end]))

        // Update the offset.
        offset = end
    }
}
```
