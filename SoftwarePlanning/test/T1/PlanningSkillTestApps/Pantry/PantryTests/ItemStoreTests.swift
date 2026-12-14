import XCTest
@testable import Pantry

final class ItemStoreTests: XCTestCase {
    private var store: ItemStore!
    private let defaults = UserDefaults.standard

    override func setUp() {
        super.setUp()
        defaults.removeObject(forKey: "pantry.items")
        store = ItemStore(defaults: .standard)
    }

    override func tearDown() {
        store = nil
        defaults.removeObject(forKey: "pantry.items")
        super.tearDown()
    }

    // MARK: - Mutations

    func testAddAppendsItem() {
        store.add(makeItem(name: "Milk"))
        XCTAssertEqual(store.items.count, 1)
        XCTAssertEqual(store.items.first?.name, "Milk")
    }

    func testUpdateReplacesExistingItem() {
        let item = makeItem(name: "Milk", quantity: 1)
        store.add(item)

        var updated = item
        updated.quantity = 4
        store.update(updated)

        XCTAssertEqual(store.items.first?.quantity, 4)
    }

    func testUpdateWithUnknownIdIsIgnored() {
        store.add(makeItem(name: "Milk"))

        var ghost = makeItem(name: "Ghost")
        ghost.id = UUID()
        store.update(ghost)

        XCTAssertEqual(store.items.count, 1)
    }

    func testDeleteRemovesMatchingIds() {
        let first = makeItem(name: "Milk")
        let second = makeItem(name: "Rice")
        store.add(first)
        store.add(second)

        store.delete(ids: [first.id])

        XCTAssertEqual(store.items.map(\.name), ["Rice"])
    }

    // MARK: - Filtering

    func testFilterByQueryMatchesNameCaseInsensitively() {
        store.add(makeItem(name: "Sourdough"))
        store.add(makeItem(name: "Rice"))

        let result = store.filtered(query: "sour")

        XCTAssertEqual(result.map(\.name), ["Sourdough"])
    }

    func testFilterByCategory() {
        store.add(makeItem(name: "Milk", category: .dairy))
        store.add(makeItem(name: "Rice", category: .pantry))

        let result = store.filtered(category: .dairy)

        XCTAssertEqual(result.map(\.name), ["Milk"])
    }

    func testHideExpiredRemovesExpiredItems() {
        store.add(makeItem(name: "Old bread", expiresAt: Date().addingTimeInterval(-86_400)))
        store.add(makeItem(name: "Fresh bread"))

        let result = store.filtered(hideExpired: true)

        XCTAssertEqual(result.map(\.name), ["Fresh bread"])
    }

    // MARK: - Helpers

    private func makeItem(
        name: String,
        category: ItemCategory = .pantry,
        quantity: Int = 1,
        expiresAt: Date? = nil
    ) -> PantryItem {
        PantryItem(name: name, category: category, quantity: quantity, expiresAt: expiresAt)
    }
}