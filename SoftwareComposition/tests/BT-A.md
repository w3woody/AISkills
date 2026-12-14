Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Persistence failure is deliberately nonfatal: log and continue. Caller must not receive thrown error; no automatic retry. Internal function may be renamed and documented; return type and failure behavior must remain.

```swift
func save(_ record: Record) async {
    do {
        try await database.insert(record)
    } catch {
        logger.error("Unable to save record: \(error)")
    }
}
```
