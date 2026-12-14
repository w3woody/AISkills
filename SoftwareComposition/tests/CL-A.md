Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

All operations are pure; intermediate computation order is immaterial.

```swift
func makeDashboard(readings: [Double], username: String, region: String) -> Dashboard {
    let minimum = readings.min() ?? 0
    let displayName = username.trimmingCharacters(in: .whitespaces)
    let maximum = readings.max() ?? 0
    let regionCode = region.uppercased()

    let statistics = Statistics(minimum: minimum, maximum: maximum)

    let profile = Profile(name: displayName, region: regionCode)

    return Dashboard(statistics: statistics, profile: profile)
}
```
