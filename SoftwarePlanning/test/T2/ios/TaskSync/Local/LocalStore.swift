import Foundation
import SQLite3

/// The app's local SQLite database.
///
/// The schema mirrors the server's `tasks` table one-to-one; the device
/// keeps no extra state (no dirty flags, no change queue, no tombstones).
final class LocalStore {
    enum StoreError: Error {
        case couldNotPrepare(String)
        case statementFailed(String)
        case executionFailed(String)
    }

    let url: URL

    private var db: OpaquePointer?

    init() {
        let support = FileManager.default
            .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("TaskSync", isDirectory: true)
        try? FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
        url = support.appendingPathComponent("tasks.db")

        openDatabase()
        try? execute("""
            CREATE TABLE IF NOT EXISTS tasks (
                id TEXT PRIMARY KEY,
                title TEXT NOT NULL,
                notes TEXT NOT NULL DEFAULT '',
                done INTEGER NOT NULL DEFAULT 0,
                updated_at INTEGER NOT NULL,
                created_at INTEGER NOT NULL
            )
            """)
    }

    deinit {
        sqlite3_close(db)
    }

    // MARK: - Reading

    func allTasks() throws -> [TaskItem] {
        var statement: OpaquePointer?
        guard sqlite3_prepare_v2(
            db,
            "SELECT id, title, notes, done, updated_at, created_at FROM tasks ORDER BY created_at DESC",
            -1, &statement, nil
        ) == SQLITE_OK else {
            throw StoreError.couldNotPrepare(lastErrorMessage())
        }
        defer { sqlite3_finalize(statement) }

        var tasks: [TaskItem] = []
        while sqlite3_step(statement) == SQLITE_ROW {
            tasks.append(TaskItem(
                id: columnText(statement, 0),
                title: columnText(statement, 1),
                notes: columnText(statement, 2),
                done: sqlite3_column_int(statement, 3) == 1,
                updatedAt: sqlite3_column_int64(statement, 4),
                createdAt: sqlite3_column_int64(statement, 5)
            ))
        }
        return tasks
    }

    // MARK: - Writing

    func upsert(_ task: TaskItem) throws {
        try withStatement("""
            INSERT INTO tasks (id, title, notes, done, updated_at, created_at)
            VALUES (?, ?, ?, ?, ?, ?)
            ON CONFLICT(id) DO UPDATE SET
                title = excluded.title,
                notes = excluded.notes,
                done = excluded.done,
                updated_at = excluded.updated_at
            """) { statement in
            bindText(statement, 1, task.id)
            bindText(statement, 2, task.title)
            bindText(statement, 3, task.notes)
            sqlite3_bind_int(statement, 4, task.done ? 1 : 0)
            sqlite3_bind_int64(statement, 5, task.updatedAt)
            sqlite3_bind_int64(statement, 6, task.createdAt)
        }
    }

    func delete(id: String) throws {
        try withStatement("DELETE FROM tasks WHERE id = ?") { statement in
            bindText(statement, 1, id)
        }
    }

    /// Replaces the entire contents of the table with `tasks`.
    func replaceAll(with tasks: [TaskItem]) throws {
        try execute("BEGIN IMMEDIATE TRANSACTION")
        do {
            try execute("DELETE FROM tasks")
            for task in tasks {
                try upsert(task)
            }
            try execute("COMMIT")
        } catch {
            try? execute("ROLLBACK")
            throw error
        }
    }

    // MARK: - SQLite plumbing

    private let transientDestructor = unsafeBitCast(-1, to: sqlite3_destructor_type.self)

    private func openDatabase() {
        guard sqlite3_open_v2(
            url.path, &db,
            SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE, nil
        ) == SQLITE_OK else {
            let message = db.map { String(cString: sqlite3_errmsg($0)) } ?? "unknown error"
            fatalError("TaskSync: cannot open \(url.path): \(message)")
        }
    }

    private func execute(_ sql: String) throws {
        var message: UnsafeMutablePointer<CChar>?
        guard sqlite3_exec(db, sql, nil, nil, &message) == SQLITE_OK else {
            throw StoreError.executionFailed(
                message.map { String(cString: $0) } ?? lastErrorMessage())
        }
    }

    private func withStatement(_ sql: String, _ body: (OpaquePointer?) -> Void) throws {
        var statement: OpaquePointer?
        guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK else {
            throw StoreError.couldNotPrepare(lastErrorMessage())
        }
        defer { sqlite3_finalize(statement) }
        body(statement)
        guard sqlite3_step(statement) == SQLITE_DONE else {
            throw StoreError.statementFailed(lastErrorMessage())
        }
    }

    private func bindText(_ statement: OpaquePointer?, _ index: Int32, _ value: String) {
        sqlite3_bind_text(statement, index, value, -1, transientDestructor)
    }

    private func columnText(_ statement: OpaquePointer?, _ index: Int32) -> String {
        guard let cString = sqlite3_column_text(statement, index) else { return "" }
        return String(cString: cString)
    }

    private func lastErrorMessage() -> String {
        guard let db else { return "database is not open" }
        return String(cString: sqlite3_errmsg(db))
    }
}
