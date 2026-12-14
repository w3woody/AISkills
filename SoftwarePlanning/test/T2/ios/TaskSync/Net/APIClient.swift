import Foundation

struct TaskListResponse: Codable {
    let tasks: [TaskItem]
}

enum APIError: Error, LocalizedError {
    case badStatus(Int)
    case invalidServerResponse
    case transport(Error)

    var errorDescription: String? {
        switch self {
        case .badStatus(let code):
            return "server returned HTTP \(code)"
        case .invalidServerResponse:
            return "server response could not be decoded"
        case .transport(let error):
            return error.localizedDescription
        }
    }
}

/// Thin HTTP client for the TaskSync server.
///
/// Every operation here performs a network round trip; the app treats the
/// server as reachable whenever it is used.
final class APIClient {
    /// Base URL of the TaskSync server. The simulator can reach the Mac's
    /// localhost; a physical device needs the Mac's LAN address instead.
    static let baseURL = URL(string: "http://127.0.0.1:8080")!

    private let session: URLSession
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()

    init(session: URLSession = .shared) {
        self.session = session
    }

    // MARK: - Endpoints

    func fetchAll() async throws -> [TaskItem] {
        let (data, response) = try await send(request("tasks"))
        try Self.checkStatus(response)
        do {
            return try decoder.decode(TaskListResponse.self, from: data).tasks
        } catch {
            throw APIError.invalidServerResponse
        }
    }

    @discardableResult
    func create(_ task: TaskItem) async throws -> TaskItem {
        let (data, response) = try await send(request("tasks"), method: "POST", body: task)
        try Self.checkStatus(response)
        do {
            return try decoder.decode(TaskItem.self, from: data)
        } catch {
            throw APIError.invalidServerResponse
        }
    }

    func upsert(_ task: TaskItem) async throws {
        let (data, response) = try await send(request("tasks/\(task.id)"), method: "PUT", body: task)
        try Self.checkStatus(response)
    }

    func delete(id: String) async throws {
        let (data, response) = try await send(request("tasks/\(id)"), method: "DELETE")
        try Self.checkStatus(response)
    }

    // MARK: - Helpers

    private func request(_ path: String) -> URLRequest {
        var request = URLRequest(url: Self.baseURL.appendingPathComponent(path))
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return request
    }

    private func send(_ request: URLRequest,
                      method: String = "GET",
                      body: Encodable? = nil) async throws -> (Data, URLResponse) {
        var request = request
        request.httpMethod = method
        if let body {
            request.httpBody = try encoder.encode(body)
        }
        do {
            return try await session.data(for: request)
        } catch {
            throw APIError.transport(error)
        }
    }

    private static func checkStatus(_ response: URLResponse) throws {
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidServerResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            throw APIError.badStatus(http.statusCode)
        }
    }
}
