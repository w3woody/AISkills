import Foundation

/// A single task in the shared list.
///
/// `id` and the timestamps originate on the device that creates or edits
/// the task; the server stores them as-is. Timestamps are milliseconds
/// since the epoch.
struct TaskItem: Codable, Identifiable, Hashable {
    var id: String
    var title: String
    var notes: String
    var done: Bool
    var updatedAt: Int64
    var createdAt: Int64

    init(id: String = UUID().uuidString,
         title: String,
         notes: String = "",
         done: Bool = false,
         updatedAt: Int64 = Int64(Date().timeIntervalSince1970 * 1000),
         createdAt: Int64 = Int64(Date().timeIntervalSince1970 * 1000)) {
        self.id = id
        self.title = title
        self.notes = notes
        self.done = done
        self.updatedAt = updatedAt
        self.createdAt = createdAt
    }

    enum CodingKeys: String, CodingKey {
        case id, title, notes, done
        case updatedAt = "updated_at"
        case createdAt = "created_at"
    }
}
