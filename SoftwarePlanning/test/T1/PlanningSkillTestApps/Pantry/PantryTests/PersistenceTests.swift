import XCTest
@testable import Pantry

/// Persistence coverage is intentionally minimal: only the item round-trip
/// through UserDefaults is exercised. User preferences are not covered.
final class PersistenceTests: XCTestCase {
    override func tearDown() {
        UserDefaults.standard.removeObject(forKey: "pantry.items")
        super.tearDown()
    }

    func testItemsRoundTripThroughUserDefaults() {
        UserDefaults.standard.removeObject(forKey: "pantry.items")
        let store = ItemStore()
        store.add(PantryItem(name: "Milk", category: .dairy, quantity: 2, unit: "carton"))

        let reloaded = ItemStore()

        XCTAssertEqual(reloaded.items.count, 1)
        XCTAssertEqual(reloaded.items.first?.name, "Milk")
        XCTAssertEqual(reloaded.items.first?.category, .dairy)
    }

    func testLoadSampleDataIsPersisted() {
        UserDefaults.standard.removeObject(forKey: "pantry.items")
        let store = ItemStore()
        store.loadSampleData()

        let reloaded = ItemStore()

        XCTAssertEqual(reloaded.items.count, PantryItem.sampleItems.count)
    }
}