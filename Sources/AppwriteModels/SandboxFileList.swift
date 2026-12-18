import Foundation
import JSONCodable

/// Sandbox files list
open class SandboxFileList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case files = "files"
    }

    /// Total number of files that matched your query.
    public let total: Int
    /// List of files.
    public let files: [SandboxFile]

    init(
        total: Int,
        files: [SandboxFile]
    ) {
        self.total = total
        self.files = files
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.files = try container.contains(.files) ? container.decode([SandboxFile].self, forKey: .files) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(files, forKey: .files)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "files": files.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxFileList {
        let defaults: [String: Any] = [
            "total": 0,
            "files": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxFileList(
            total: map["total"] as! Int,
            files: (map["files"] as! [[String: Any]]).map { SandboxFile.from(map: $0) }
        )
    }
}
