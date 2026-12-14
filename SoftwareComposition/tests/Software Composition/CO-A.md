Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

This audio classification policy determines whether a result should be reported. Declaration order has no effect on execution.

```swift
struct DetectionPolicy {
    private func exceedsThreshold(_ confidence: Double) -> Bool {
        confidence >= minimumConfidence
    }

    private func intervalHasElapsed(since previous: Date, at now: Date) -> Bool {
        now.timeIntervalSince(previous) >= minimumInterval
    }

    func shouldReport(confidence: Double, previousDetection: Date?, now: Date) -> Bool {
        guard exceedsThreshold(confidence) else { return false }
        guard let previousDetection else { return true }
        return intervalHasElapsed(since: previousDetection, at: now)
    }

    let minimumConfidence: Double
    let minimumInterval: TimeInterval
}
```
