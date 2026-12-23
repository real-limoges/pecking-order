import Foundation
import ScannerCore

do {
    let root = try RepoRoot.current()
    print(root.url.path)
} catch {
    FileHandle.standardError.write(Data("scanner: \(error)\n".utf8))
    exit(1)
}
