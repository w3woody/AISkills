Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Private implementations are omitted. Evaluate declaration ordering rather than implementing bodies.

```swift
struct AuthenticationService {
    func authenticate(_ credentials: Credentials) throws -> Session {
        try validate(credentials)
        let account = try resolveAccount(credentials)
        return try establishSession(for: account)
    }

    private func validate(_ credentials: Credentials) throws {
        // Validate credential format.
    }

    private func resolveAccount(_ credentials: Credentials) throws -> Account {
        // Resolve and verify the account.
    }

    private func establishSession(for account: Account) throws -> Session {
        // Establish an authenticated session.
    }
}
```
