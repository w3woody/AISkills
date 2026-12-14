import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: ItemStore
    @Environment(\.dismiss) private var dismiss

    @AppStorage("themeMode") private var themeModeRaw: String = "system"
    @AppStorage("notificationsEnabled") private var notificationsEnabled: Bool = true
    @AppStorage("itemsPerPage") private var itemsPerPage: Int = 20
    @AppStorage("hideExpired") private var hideExpired: Bool = false

    @State private var username: String
    @State private var lowStockThreshold: Int

    init() {
        _username = State(initialValue: UserDefaults.standard.string(forKey: "username") ?? "Guest")
        _lowStockThreshold = State(initialValue: UserDefaults.standard.object(forKey: "lowStockThreshold") as? Int ?? 3)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    TextField("Display name", text: $username)
                        .onSubmit(saveUsername)
                }

                Section("Appearance") {
                    Picker("Theme", selection: $themeModeRaw) {
                        Text("System").tag("system")
                        Text("Light").tag("light")
                        Text("Dark").tag("dark")
                    }
                }

                Section("Inventory") {
                    Stepper("Items per page: \(itemsPerPage)", value: $itemsPerPage, in: 5...100, step: 5)
                    Stepper("Low stock threshold: \(lowStockThreshold)", value: $lowStockThreshold, in: 1...20)
                        .onChange(of: lowStockThreshold) { _, newValue in
                            UserDefaults.standard.set(newValue, forKey: "lowStockThreshold")
                        }
                    Toggle("Hide expired items", isOn: $hideExpired)
                }

                Section("Reminders") {
                    Toggle("Expiry reminders", isOn: $notificationsEnabled)
                    Button("Send test reminder") {
                        store.sendExpiryRemindersIfNeeded()
                    }
                    .disabled(!notificationsEnabled)
                }

                Section("Sync") {
                    if let lastSync = store.lastSyncDate {
                        Text("Last synced: \(lastSync.formatted(date: .abbreviated, time: .shortened))")
                            .foregroundStyle(.secondary)
                    } else {
                        Text("Never synced")
                            .foregroundStyle(.secondary)
                    }
                    Button("Sync now", action: syncNow)
                }

                Section {
                    Button("Reset all preferences", role: .destructive) {
                        resetPreferences()
                    }
                }
            }
            .formStyle(.grouped)
            .frame(width: 440)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private func saveUsername() {
        UserDefaults.standard.set(username, forKey: "username")
    }

    private func syncNow() {
        store.syncNow()
    }

    private func resetPreferences() {
        let keys = [
            "username", "themeMode", "itemsPerPage", "lowStockThreshold",
            "notificationsEnabled", "hideExpired", "sortOrder",
            "selectedTab", "lastSyncDate", "recentCategories",
        ]
        for key in keys {
            UserDefaults.standard.removeObject(forKey: key)
        }
    }
}