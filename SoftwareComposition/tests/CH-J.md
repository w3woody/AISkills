Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Ends an authenticated session. All operations must execute in order. None is independently meaningful as a session-termination operation; called methods already provide appropriate abstractions.

```swift
func endSession() {
    requestManager.cancelAll()
    connection.disconnect()

    credentials.clear()
    session = nil

    navigator.showLogin()
}
```
