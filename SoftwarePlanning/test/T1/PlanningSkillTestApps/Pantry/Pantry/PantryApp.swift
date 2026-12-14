import SwiftUI

@main
struct PantryApp: App {
    @StateObject private var store = ItemStore()
    @AppStorage("themeMode") private var themeModeRaw: String = "system"

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(colorScheme)
        }
    }

    /// The theme preference is stored as a raw string. The fallback used here
    /// has to agree with whatever SettingsView writes.
    private var colorScheme: ColorScheme? {
        switch UserDefaults.standard.string(forKey: "themeMode") ?? "system" {
        case "light":
            return .light
        case "dark":
            return .dark
        default:
            return nil
        }
    }
}