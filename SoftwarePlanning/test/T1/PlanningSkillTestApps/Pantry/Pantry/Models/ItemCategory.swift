import Foundation

/// The categories an item can belong to.
enum ItemCategory: String, CaseIterable, Codable, Identifiable {
    case produce
    case dairy
    case meat
    case bakery
    case frozen
    case pantry
    case other

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .produce: return "Produce"
        case .dairy: return "Dairy"
        case .meat: return "Meat"
        case .bakery: return "Bakery"
        case .frozen: return "Frozen"
        case .pantry: return "Pantry"
        case .other: return "Other"
        }
    }

    var symbolName: String {
        switch self {
        case .produce: return "carrot"
        case .dairy: return "drop.fill"
        case .meat: return "fork.knife"
        case .bakery: return "cup.and.saucer.fill"
        case .frozen: return "snowflake"
        case .pantry: return "archivebox.fill"
        case .other: return "questionmark.circle"
        }
    }
}