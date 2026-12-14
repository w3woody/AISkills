import Foundation

/// Full synchronization between the local database and the server.
///
/// There is no change tracking: sync pushes *every* local task (the server
/// treats PUT as an upsert), then copies the server's entire task list back
/// over the local database. Whatever the server does not know about is gone
/// from this device after a successful sync, and whichever device wrote to
/// the server last determines what every other device ends up with.
struct SyncEngine {
    let store: LocalStore
    let api: APIClient

    func sync() async throws {
        try await pushLocalTasks()
        try await pullServerTasks()
    }

    private func pushLocalTasks() async throws {
        for task in try store.allTasks() {
            try await api.upsert(task)
        }
    }

    private func pullServerTasks() async throws {
        let remote = try await api.fetchAll()
        try store.replaceAll(with: remote)
    }
}
