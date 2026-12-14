import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var store: ItemStore
    @Environment(\.dismiss) private var dismiss

    @AppStorage("username") private var username: String = "Guest"

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.2))
                    .frame(width: 72, height: 72)
                Text(initials)
                    .font(.title)
                    .bold()
            }

            TextField("Display name", text: $username)
                .textFieldStyle(.roundedBorder)
                .frame(width: 220)
                .multilineTextAlignment(.center)

            VStack(alignment: .leading, spacing: 6) {
                LabeledContent("Items tracked", value: "\(store.items.count)")
                LabeledContent("Total quantity", value: "\(store.totalQuantity)")
                LabeledContent("Categories in use", value: "\(store.categoriesInUse.count)")
                LabeledContent("Expired", value: "\(store.expiredCount)")
            }
            .frame(width: 240)

            Button("Done") { dismiss() }
                .buttonStyle(.borderedProminent)
        }
        .padding(24)
        .frame(width: 320)
    }

    private var initials: String {
        let trimmed = username.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return "?" }
        let parts = trimmed.split(separator: " ")
        let first = parts.first.map { String($0.prefix(1)) } ?? ""
        let last = parts.count > 1 ? (parts.last.map { String($0.prefix(1)) } ?? "") : ""
        return (first + last).uppercased()
    }
}