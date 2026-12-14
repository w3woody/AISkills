import Foundation
import Combine

/// Owns the pantry inventory and all of its persistence.
///
/// Items are serialized as JSON into `UserDefaults`. User preferences are
/// read directly from `UserDefaults.standard` at the point of use.
final class ItemStore: ObservableObject {
    @Published private(set) var items: [PantryItem] = []

    private let defaults: UserDefaults

    private static let itemsKey = "pantry.items"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        load()
    }

    // MARK: - Loading and saving

    func load() {
        guard let data = defaults.data(forKey: Self.itemsKey) else { return }
        items = (try? JSONDecoder().decode([PantryItem].self, from: data)) ?? []
    }

    func save() {
        guard let data = try? JSONEncoder().encode(items) else { return }
        defaults.set(data, forKey: Self.itemsKey)
    }

    func loadSampleData() {
        items = PantryItem.sampleItems
        save()
    }

    // MARK: - Mutations

    func add(_ item: PantryItem) {
        items.append(item)
        save()
    }

    func update(_ item: PantryItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[index] = item
        save()
    }

    func delete(ids: [UUID]) {
        items.removeAll { ids.contains($0.id) }
        save()
    }

    // MARK: - Queries

    func filtered(
        query: String = "",
        category: ItemCategory? = nil,
        hideExpired: Bool = false
    ) -> [PantryItem] {
        items.filter { item in
            if hideExpired && item.isExpired { return false }
            if let category, item.category != category { return false }
            if !query.isEmpty {
                let needle = query.lowercased()
                let matchesName = item.name.lowercased().contains(needle)
                let matchesCategory = item.category.displayName.lowercased().contains(needle)
                if !matchesName && !matchesCategory { return false }
            }
            return true
        }
    }

    /// The sort order currently chosen by the user. Falls back to
    /// "recently added" when nothing has been stored yet.
    var currentSortOrderRaw: String {
        defaults.string(forKey: "sortOrder") ?? "recentlyAdded"
    }

    func sorted(_ items: [PantryItem], by orderRaw: String? = nil) -> [PantryItem] {
        let order = SortOrder(rawValue: orderRaw ?? currentSortOrderRaw) ?? .recentlyAdded
        switch order {
        case .name:
            return items.sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
            }
        case .expiry:
            return items.sorted { lhs, rhs in
                switch (lhs.expiresAt, rhs.expiresAt) {
                case let (lhsDate?, rhsDate?):
                    return lhsDate < rhsDate
                case (_?, nil):
                    return true
                case (nil, _?):
                    return false
                case (nil, nil):
                    return false
                }
            }
        case .quantity:
            return items.sorted { $0.quantity < $1.quantity }
        case .recentlyAdded:
            return items.sorted { $0.addedAt > $1.addedAt }
        }
    }

    // MARK: - Statistics

    var totalQuantity: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var expiredCount: Int {
        items.filter(\.isExpired).count
    }

    /// The quantity at or below which an item counts as low stock.
    var lowStockThreshold: Int {
        defaults.integer(forKey: "lowStockThreshold")
    }

    var lowStockItems: [PantryItem] {
        items.filter { !$0.isExpired && $0.quantity <= lowStockThreshold }
    }

    var categoriesInUse: [ItemCategory] {
        Array(Set(items.map(\.category))).sorted { $0.displayName < $1.displayName }
    }

    // MARK: - Reminders (stub)

    func sendExpiryRemindersIfNeeded() {
        guard defaults.bool(forKey: "notificationsEnabled") else { return }
        // Stub: a real implementation would schedule UNCalendarNotificationRequests.
    }

    // MARK: - Sync (stub)

    var lastSyncDate: Date? {
        let interval = defaults.double(forKey: "lastSyncDate")
        return interval > 0 ? Date(timeIntervalSince1970: interval) : nil
    }

    func syncNow() {
        defaults.set(Date().timeIntervalSince1970, forKey: "lastSyncDate")
    }

    // MARK: - Recently viewed categories

    var recentCategories: [String] {
        defaults.stringArray(forKey: "recentCategories") ?? []
    }

    func recordCategoryView(_ category: ItemCategory) {
        var recent = recentCategories.filter { $0 != category.rawValue }
        recent.insert(category.rawValue, at: 0)
        defaults.set(Array(recent.prefix(5)), forKey: "recentCategories")
    }
}