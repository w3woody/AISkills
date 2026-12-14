Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Ordinary geometric calculations; no unusual coordinate systems, units, assumptions or external constraints.

```swift
struct Rectangle {
    let width: Double
    let height: Double

    var area: Double {
        width * height
    }

    var perimeter: Double {
        2 * (width + height)
    }
}
```
