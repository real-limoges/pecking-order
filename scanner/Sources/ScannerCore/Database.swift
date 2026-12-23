import Foundation
import SQLite3

public final class Database {
    let handle: OpaquePointer
    public let version: Int32

    private init(handle: OpaquePointer, version: Int32) {
        self.handle = handle
        self.version = version
    }

    deinit {
        sqlite_3_close(handle)
    }
}
