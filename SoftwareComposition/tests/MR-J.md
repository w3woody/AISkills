Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Username and search query normalization are governed by independent product requirements and may evolve independently.

```swift
func normalizedUsername(_ username: String) -> String {
    username.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
}

func normalizedSearchQuery(_ query: String) -> String {
    query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
}
```
