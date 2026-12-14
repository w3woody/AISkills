import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject private var store: ItemStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                summaryCards

                GroupBox("Low stock") {
                    if store.lowStockItems.isEmpty {
                        Text("Nothing running low.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(store.lowStockItems) { item in
                            HStack {
                                Text(item.name)
                                Spacer()
                                Text("\(item.quantity) \(item.unit)")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                GroupBox("Categories") {
                    ForEach(store.categoriesInUse, id: \.self) { category in
                        let count = store.items.filter { $0.category == category }.count
                        HStack {
                            Label(category.displayName, systemImage: category.symbolName)
                            Spacer()
                            Text("\(count) item\(count == 1 ? "" : "s")")
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Text(paginationNote)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            .padding(20)
        }
    }

    private var summaryCards: some View {
        HStack(spacing: 12) {
            summaryCard(title: "Items", value: "\(store.items.count)", symbol: "archivebox")
            summaryCard(title: "Units", value: "\(store.totalQuantity)", symbol: "scalemass")
            summaryCard(title: "Expired", value: "\(store.expiredCount)", symbol: "exclamationmark.triangle")
            summaryCard(title: "Low stock", value: "\(store.lowStockItems.count)", symbol: "arrow.down.circle")
        }
    }

    private func summaryCard(title: String, value: String, symbol: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: symbol)
            Text(value)
                .font(.title2)
                .bold()
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.quaternary.opacity(0.4), in: RoundedRectangle(cornerRadius: 8))
    }

    /// Page size and low-stock threshold are read straight from defaults.
    private var paginationNote: String {
        let perPage = UserDefaults.standard.object(forKey: "itemsPerPage") as? Int ?? 25
        let threshold = UserDefaults.standard.integer(forKey: "lowStockThreshold")
        return "The list shows \(perPage) items per page. Items with \(threshold) or fewer units are considered low stock."
    }
}