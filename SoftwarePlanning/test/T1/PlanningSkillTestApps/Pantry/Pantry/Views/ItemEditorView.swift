import SwiftUI

/// Sheet for adding a new item or editing an existing one.
struct ItemEditorView: View {
    @EnvironmentObject private var store: ItemStore
    @Environment(\.dismiss) private var dismiss

    var itemToEdit: PantryItem?

    @State private var name: String
    @State private var category: ItemCategory
    @State private var quantity: Int
    @State private var unit: String
    @State private var hasExpiration: Bool
    @State private var expiration: Date

    init(itemToEdit: PantryItem? = nil) {
        self.itemToEdit = itemToEdit
        _name = State(initialValue: itemToEdit?.name ?? "")
        _category = State(initialValue: itemToEdit?.category ?? .pantry)
        _quantity = State(initialValue: itemToEdit?.quantity ?? 1)
        _unit = State(initialValue: itemToEdit?.unit ?? "unit")
        _hasExpiration = State(initialValue: itemToEdit?.expiresAt != nil)
        _expiration = State(initialValue: itemToEdit?.expiresAt ?? Date().addingTimeInterval(86_400 * 7))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(itemToEdit == nil ? "Add item" : "Edit item")
                .font(.title2)

            Form {
                TextField("Name", text: $name)
                Picker("Category", selection: $category) {
                    ForEach(ItemCategory.allCases) { category in
                        Text(category.displayName).tag(category)
                    }
                }
                Stepper("Quantity: \(quantity)", value: $quantity, in: 0...999)
                TextField("Unit", text: $unit)
                Toggle("Has expiration date", isOn: $hasExpiration)
                if hasExpiration {
                    DatePicker("Expires", selection: $expiration, displayedComponents: .date)
                }
            }

            HStack {
                Spacer()
                Button("Cancel", role: .cancel) { dismiss() }
                Button("Save", action: save)
                    .buttonStyle(.borderedProminent)
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
            }

            Text(addedByLabel)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(width: 380)
    }

    private var addedByLabel: String {
        let user = UserDefaults.standard.string(forKey: "username") ?? "Guest"
        return "Recorded by \(user)"
    }

    private func save() {
        var item = itemToEdit ?? PantryItem(name: "", category: category)
        item.name = name.trimmingCharacters(in: .whitespaces)
        item.category = category
        item.quantity = quantity
        item.unit = unit
        item.expiresAt = hasExpiration ? expiration : nil
        if itemToEdit == nil {
            store.add(item)
        } else {
            store.update(item)
        }
        dismiss()
    }
}