import Foundation

/// The orderings that can be applied to the item list.
enum SortOrder: String, CaseIterable, Codable, Identifiable {
    case name
    case expiry
    case quantity
    case recentlyAdded

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .name: return "Name"
        case .expiry: return "Expiration date"
        case .quantity: return "Quantity"
        case .recentlyAdded: return "Recently added"
        }
    }
}