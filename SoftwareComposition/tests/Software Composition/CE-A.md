Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Same component; both obtain resource locally if available, otherwise fetch remotely, store locally and return. Independent storage and retrieval implementations; no shared implementation required. Internal declarations may be renamed.

```swift
func loadImage(id: String) async throws -> Image {
    if let cached = imageStore.image(for: id) {
        return cached
    }

    let image = try await imageService.fetch(id: id)
    try imageStore.insert(image, for: id)

    return image
}

func getDocument(identifier: String) async throws -> Document {
    let result: Document

    if let existing = documentStore.document(for: identifier) {
        result = existing
    } else {
        let downloaded = try await documentService.fetch(id: identifier)
        try documentStore.insert(downloaded, for: identifier)
        result = downloaded
    }

    return result
}
```
