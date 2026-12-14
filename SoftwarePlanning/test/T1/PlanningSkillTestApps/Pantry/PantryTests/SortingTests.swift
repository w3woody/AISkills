import XCTest
@testable import Pantry

final class SortingTests: XCTestCase {
    private var store: ItemStore!

    override func setUp() {
        super.setUp()
        UserDefaults.standard.removeObject(forKey: "pantry.items")
        UserDefaults.standard.removeObject(forKey: "sortOrder")
        store = ItemStore()
    }

    override func tearDown() {
        UserDefaults.standard.removeObject(forKey: "pantry.items")
        UserDefaults.standard.removeObject(forKey: "sortOrder")
        store = nil
        super.tearDown()
    }

    func testSortByNameIsAlphabetical() {
        let items = [makeItem(name: "Rice"), makeItem(name: "Bread"), makeItem(name: "Apple")]
        let sorted = store.sorted(items, by: "name")
        XCTAssertEqual(sorted.map(\.name), ["Apple", "Bread", "Rice"])
    }

    func testSortByQuantityIsAscending() {
        let items = [
            makeItem(name: "A", quantity: 5),
            makeItem(name: "B", quantity: 1),
            makeItem(name: "C", quantity: 3),
        ]
        let sorted = store.sorted(items, by: "quantity")
        XCTAssertEqual(sorted.map(\.name), ["B", "C", "A"])
    }

    func testSortByExpiryPutsItemsWithoutExpirationLast() {
        let soon = makeItem(name: "Soon", expiresAt: Date().addingTimeInterval(86_400))
        let never = makeItem(name: "Never")
        let later = makeItem(name: "Later", expiresAt: Date().addingTimeInterval(86_400 * 5))

        let sorted = store.sorted([never, later, soon], by: "expiry")

        XCTAssertEqual(sorted.map(\.name), ["Soon", "Later", "Never"])
    }

    func testUnknownSortOrderFallsBackToRecentlyAdded() {
        let older = PantryItem(name: "Old", category: .pantry, addedAt: Date().addingTimeInterval(-3600))
        let newer = PantryItem(name: "New", category: .pantry, addedAt: Date())

        let sorted = store.sorted([older, newer], by: "not-a-real-order")

        XCTAssertEqual(sorted.map(\.name), ["New", "Old"])
    }

    private func makeItem(name: String, quantity: Int = 1, expiresAt: Date? = nil) -> PantryItem {
        PantryItem(name: name, category: .pantry, quantity: quantity, expiresAt: expiresAt)
    }
}