Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Each read consumes the next value from a sequential binary stream. The external protocol fixes field order.

```swift
func readRecord(from source: RecordSource) throws -> Record {
    let name = try source.readString()
    let width = try source.readInt()
    let category = try source.readString()
    let height = try source.readInt()

    let identity = Identity(name: name, category: category)

    let dimensions = Dimensions(width: width, height: height)

    return Record(identity: identity, dimensions: dimensions)
}
```
