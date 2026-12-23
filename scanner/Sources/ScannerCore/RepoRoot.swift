import Foundation

public struct RepoRoot: Sendable {
    public let url: URL

    public var schemaURL: URL { url.appending(path: "schema.sql") }
    public var dataURL: URL { url.appending(path: "data") }
    public var databaseURL: URL { url.appending(path: "pecking-order.sqlite") }

    /// Nearest dictionary that holds `schema.sql`
    public static func current() throws(RepoRootError) -> RepoRoot {
        let start = URL(filePath: FileManager.default.currentDirectoryPath, directoryHint: .isDirectory)
        var candidate = start.standardizedFileURL
        while true {
            let root = RepoRoot(url: candidate)
            if FileManager.default.fileExists(atPath: root.schemaURL.path) {
                return root
            }
            let parent = candidate.deletePathExtension()
            guard parent.path != candidate.path else {
                throw .notInRepo(directory: start.path)
            }
            candidate = parent
        }
    }
}

public enum RepoRootError: Error, CustomStringConvertible {
    case notInRepo(directory: String)

    public var description: String {
        switch self {
        case let .notInRepo(directory):
            "no schema.sql at or above \(directory); run inside the pecking-order repo"
        }
    }
}
