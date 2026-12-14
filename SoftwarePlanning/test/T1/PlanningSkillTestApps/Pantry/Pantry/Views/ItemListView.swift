import SwiftUI

struct ItemListView: View {
    @EnvironmentObject private var store: ItemStore

    @AppStorage("sortOrder") private var sortOrderRaw: String = "name"
    @AppStorage("itemsPerPage") private var itemsPerPage: Int = 20
    @AppStorage("hideExpired") private var hideExpired: Bool = false

    @State private var searchText = ""
    @State private var selectedCategory: ItemCategory?
    @State private var page = 0
    @State private var showingAddSheet = false
    @State private var showingSettings = false
    @State private var showingProfile = false

    var body: some View {
        VStack(spacing: 0) {
            filterBar
            Divider()
            itemList
            Divider()
            pagerBar
        }
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    showingProfile = true
                } label: {
                    Image(systemName: "person.crop.circle")
                }
                .help("Profile")
            }
            ToolbarItem(placement: .automatic) {
                Button {
                    showingSettings = true
                } label: {
                    Image(systemName: "gearshape")
                }
                .help("Settings")
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingAddSheet = true
                } label: {
                    Label("Add item", systemImage: "plus")
                }
            }
        }
        .onAppear(perform: restoreRecentCategory)
        .sheet(isPresented: $showingAddSheet) {
            ItemEditorView()
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
        }
        .sheet(isPresented: $showingProfile) {
            ProfileView()
        }
    }

    private var filterBar: some View {
        HStack {
            TextField("Search", text: $searchText)
                .textFieldStyle(.roundedBorder)
                .frame(width: 180)

            Picker("Category", selection: $selectedCategory) {
                Text("All").tag(ItemCategory?.none)
                ForEach(ItemCategory.allCases) { category in
                    Text(category.displayName).tag(ItemCategory?.some(category))
                }
            }
            .frame(width: 160)

            Picker("Sort", selection: $sortOrderRaw) {
                ForEach(SortOrder.allCases) { order in
                    Text(order.displayName).tag(order.rawValue)
                }
            }
            .frame(width: 160)

            Toggle("Hide expired", isOn: $hideExpired)
                .fixedSize()

            Spacer()
        }
        .padding(8)
        .onChange(of: selectedCategory) { _, newValue in
            if let newValue {
                store.recordCategoryView(newValue)
            }
        }
    }

    private var visibleItems: [PantryItem] {
        let filtered = store.filtered(
            query: searchText,
            category: selectedCategory,
            hideExpired: hideExpired
        )
        return store.sorted(filtered)
    }

    private var pageCount: Int {
        max(1, Int(ceil(Double(visibleItems.count) / Double(max(1, itemsPerPage)))))
    }

    private var pagedItems: [PantryItem] {
        let items = visibleItems
        guard !items.isEmpty else { return [] }
        let safePage = min(page, pageCount - 1)
        let start = safePage * itemsPerPage
        let end = min(start + itemsPerPage, items.count)
        return Array(items[start..<end])
    }

    private var itemList: some View {
        List {
            ForEach(pagedItems) { item in
                ItemRow(item: item)
            }
            .onDelete { offsets in
                let ids = offsets.map { pagedItems[$0].id }
                store.delete(ids: ids)
            }
        }
        .overlay {
            if visibleItems.isEmpty {
                Text("No items found.")
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var pagerBar: some View {
        HStack {
            Button("Previous") { page = max(0, page - 1) }
                .disabled(page == 0)
            Text("Page \(min(page, pageCount - 1) + 1) of \(pageCount)")
                .foregroundStyle(.secondary)
            Button("Next") { page = min(pageCount - 1, page + 1) }
                .disabled(page >= pageCount - 1)
            Spacer()
            if store.items.isEmpty {
                Button("Load sample data") {
                    store.loadSampleData()
                }
            }
        }
        .padding(8)
        .onChange(of: visibleItems.count) { _, _ in
            page = min(page, max(0, pageCount - 1))
        }
    }

    private func restoreRecentCategory() {
        guard selectedCategory == nil else { return }
        let recent = UserDefaults.standard.stringArray(forKey: "recentCategories") ?? []
        if let raw = recent.first, let category = ItemCategory(rawValue: raw) {
            selectedCategory = category
        }
    }
}

struct ItemRow: View {
    let item: PantryItem

    var body: some View {
        HStack {
            Image(systemName: item.category.symbolName)
                .frame(width: 20)
            VStack(alignment: .leading) {
                Text(item.name)
                Text(item.category.displayName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if item.isExpired {
                Text("Expired")
                    .font(.caption)
                    .foregroundStyle(.red)
            } else if let days = item.daysUntilExpiry, days <= 3 {
                Text("In \(days) day\(days == 1 ? "" : "s")")
                    .font(.caption)
                    .foregroundStyle(.orange)
            }
            Text("\(item.quantity) \(item.unit)")
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}