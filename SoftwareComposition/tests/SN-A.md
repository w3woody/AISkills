Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Determines earliest permissible retry after a failed network request. Delay is measured from failure; retry cannot be scheduled in the past. Internal declarations may be renamed and call sites updated.

```swift
func getTime(time: Date, delay: TimeInterval, now: Date) -> Date {
    let newTime = time.addingTimeInterval(delay)
    return max(newTime, now)
}
```
