import Foundation

/// A single item tracked in the pantry.
struct PantryItem: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var category: ItemCategory
    var quantity: Int
    var unit: String
    var expiresAt: Date?
    var addedAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        category: ItemCategory,
        quantity: Int = 1,
        unit: String = "unit",
        expiresAt: Date? = nil,
        addedAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.quantity = quantity
        self.unit = unit
        self.expiresAt = expiresAt
        self.addedAt = addedAt
    }

    var isExpired: Bool {
        guard let expiresAt else { return false }
        return expiresAt < Date()
    }

    var daysUntilExpiry: Int? {
        guard let expiresAt else { return nil }
        return Calendar.current.dateComponents([.day], from: Date(), to: expiresAt).day
    }
}

extension PantryItem {
    /// A few sample items used by previews and the "load sample data" action.
    static let sampleItems: [PantryItem] = [
        PantryItem(
            name: "Milk",
            category: .dairy,
            quantity: 2,
            unit: "carton",
            expiresAt: Date().addingTimeInterval(86_400 * 3)
        ),
        PantryItem(
            name: "Spinach",
            category: .produce,
            quantity: 1,
            unit: "bag",
            expiresAt: Date().addingTimeInterval(86_400 * -1)
        ),
        PantryItem(name: "Rice", category: .pantry, quantity: 5, unit: "kg"),
        PantryItem(
            name: "Ground beef",
            category: .meat,
            quantity: 1,
            unit: "pack",
            expiresAt: Date().addingTimeInterval(86_400)
        ),
        PantryItem(
            name: "Sourdough bread",
            category: .bakery,
            quantity: 1,
            unit: "loaf",
            expiresAt: Date().addingTimeInterval(86_400 * 2)
        ),
    ]
}