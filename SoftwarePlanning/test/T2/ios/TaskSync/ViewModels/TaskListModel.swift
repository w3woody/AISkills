import Foundation

/// Drives the task list UI.
///
/// The model treats the server as the source of truth whenever it is
/// reachable: creating a task requires a server round trip, and edits are
/// pushed to the server right after they are saved locally.
@MainActor
final class TaskListModel: ObservableObject {
    @Published private(set) var tasks: [TaskItem] = []
    @Published var lastError: String?
    @Published private(set) var isSyncing = false

    private let store: LocalStore
    private let api: APIClient
    private let syncEngine: SyncEngine

    init(store: LocalStore = LocalStore(), api: APIClient = APIClient()) {
        self.store = store
        self.api = api
        self.syncEngine = SyncEngine(store: store, api: api)
        reload()
    }

    func reload() {
        tasks = (try? store.allTasks()) ?? []
    }

    /// Pushes local tasks to the server, then replaces the local database
    /// with the server's list. Runs on launch and on demand.
    func syncNow() async {
        isSyncing = true
        defer { isSyncing = false }
        do {
            try await syncEngine.sync()
            lastError = nil
        } catch {
            lastError = "Sync failed — \(error.localizedDescription)"
        }
        reload()
    }

    /// Creates the task on the server first, then stores it locally. A task
    /// cannot be created while the server is unreachable.
    func addTask(title: String) async {
        do {
            let created = try await api.create(TaskItem(title: title))
            try store.upsert(created)
            lastError = nil
        } catch {
            lastError = "Could not add task — \(error.localizedDescription)"
        }
        reload()
    }

    /// Saves the edit locally, then pushes it to the server. A failed push
    /// is ignored: the next sync is expected to carry it.
    func update(_ task: TaskItem) async {
        var changed = task
        changed.updatedAt = Int64(Date().timeIntervalSince1970 * 1000)
        try? store.upsert(changed)
        try? await api.upsert(changed)
        reload()
    }

    func toggle(_ task: TaskItem) async {
        var changed = task
        changed.done.toggle()
        await update(changed)
    }

    /// Deletes locally and asks the server to delete. A failed delete is
    /// ignored; the task may come back on the next sync.
    func delete(_ task: TaskItem) async {
        try? store.delete(id: task.id)
        try? await api.delete(id: task.id)
        reload()
    }
}
