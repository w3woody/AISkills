# Pantry

A small macOS SwiftUI app used as a testbed for planning-skill experiments.

Pantry tracks grocery items in a kitchen pantry: name, category, quantity,
and expiration date. It shows inventory statistics and remembers a handful
of user preferences (theme, page size, sort order, reminders, and so on).

## Building and testing

```sh
xcodebuild -project Pantry.xcodeproj -scheme Pantry -destination 'platform=macOS' build
xcodebuild test -project Pantry.xcodeproj -scheme Pantry -destination 'platform=macOS'
```

Or open `Pantry.xcodeproj` in Xcode and use the `Pantry` scheme.

## Layout

- `Pantry/` — application sources
  - `Models/` — `PantryItem`, `ItemCategory`, `SortOrder`
  - `Stores/` — `ItemStore`, which owns the inventory and its persistence
  - `Views/` — SwiftUI views
- `PantryTests/` — unit tests