Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Images and documents share one cache expiration policy. A resource is usable if age is strictly less than lifetime. Future creation dates are accepted. Assume finite dates and intervals for which both calculations agree.

```swift
func usableImages(_ images: [CachedImage], now: Date, lifetime: TimeInterval) -> [CachedImage] {
    images.filter { now.timeIntervalSince($0.createdAt) < lifetime }
}

func usableDocuments(_ documents: [CachedDocument], now: Date, lifetime: TimeInterval) -> [CachedDocument] {
    var result: [CachedDocument] = []
    for document in documents {
        let expiration = document.createdAt.addingTimeInterval(lifetime)
        if expiration > now {
            result.append(document)
        }
    }
    return result
}
```
