import SwiftUI

@main
struct TaskSyncApp: App {
    @StateObject private var model = TaskListModel()

    var body: some Scene {
        WindowGroup {
            TaskListView()
                .environmentObject(model)
        }
    }
}
