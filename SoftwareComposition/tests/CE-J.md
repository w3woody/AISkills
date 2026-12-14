Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Same component. Missing profile is an application error; missing avatar is ordinary and UI displays placeholder. Different contracts are intentional and must remain apparent.

```swift
func loadProfile(for userID: String) throws -> Profile {
    guard let profile = profileStore.profile(for: userID) else {
        throw ProfileError.notFound
    }

    return profile
}

func findAvatar(for userID: String) -> Avatar? {
    avatarStore.avatar(for: userID)
}
```
