Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Single execution context. Lookup returns associated value or nil. Representation, storage strategy and iteration order intentionally unspecified.

```swift
struct ImageCache {
    private var images: [String: Image] = [:]

    func image(for key: String) -> Image? {
        images[key]
    }

    mutating func insert(_ image: Image, for key: String) {
        images[key] = image
    }
}
```
