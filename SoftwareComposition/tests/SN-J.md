Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Represents a point in three-dimensional Cartesian space using standard mathematical conventions.

```swift
struct Point3D {
    let x: Double
    let y: Double
    let z: Double

    func distance(to other: Point3D) -> Double {
        let dx = x - other.x
        let dy = y - other.y
        let dz = z - other.z

        return sqrt(dx * dx + dy * dy + dz * dz)
    }
}
```
