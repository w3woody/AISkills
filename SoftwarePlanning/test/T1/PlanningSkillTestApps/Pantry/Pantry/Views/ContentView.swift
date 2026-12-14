import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: ItemStore

    @State private var selectedTab: Int
    @State private var showIntro: Bool

    init() {
        _selectedTab = State(initialValue: UserDefaults.standard.integer(forKey: "selectedTab"))
        _showIntro = State(initialValue: !UserDefaults.standard.bool(forKey: "hasSeenIntro"))
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            ItemListView()
                .tabItem { Label("Pantry", systemImage: "archivebox") }
                .tag(0)

            StatisticsView()
                .tabItem { Label("Statistics", systemImage: "chart.bar") }
                .tag(1)
        }
        .onChange(of: selectedTab) { _, newValue in
            UserDefaults.standard.set(newValue, forKey: "selectedTab")
        }
        .sheet(isPresented: $showIntro) {
            IntroView {
                UserDefaults.standard.set(true, forKey: "hasSeenIntro")
                showIntro = false
            }
        }
    }
}

/// One-time introduction shown on first launch.
struct IntroView: View {
    var onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "archivebox")
                .font(.system(size: 48))
            Text("Welcome to Pantry")
                .font(.title)
            Text("Pantry keeps track of what is in your kitchen and lets you know when items are about to expire.")
                .multilineTextAlignment(.center)
            Button("Get started", action: onDismiss)
                .buttonStyle(.borderedProminent)
        }
        .padding(32)
        .frame(width: 360)
    }
}