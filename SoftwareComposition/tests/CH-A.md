Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Called by startup coordinator. Cache cleanup and preferred appearance are independent requirements; other components may invoke them independently. Internal declarations; additional operations permitted, preserve entry point and order.

```swift
func prepareApplication() {
    let now = Date()

    for entry in cache.entries {
        if entry.expirationDate <= now {
            cache.remove(entry)
        }
    }

    let appearance = preferences.appearance

    switch appearance {
    case .light:
        window.appearance = .light
    case .dark:
        window.appearance = .dark
    case .system:
        window.appearance = nil
    }
}
```
