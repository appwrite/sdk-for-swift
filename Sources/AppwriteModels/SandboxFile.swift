import Foundation
import JSONCodable

/// Sandbox file
open class SandboxFile: Codable {

    enum CodingKeys: String, CodingKey {
        case name = "name"
        case type = "type"
        case size = "size"
    }

    /// File or directory name.
    public let name: String
    /// Entry type. Possible values: file, directory.
    public let type: String
    /// File size in bytes.
    public let size: Int

    init(
        name: String,
        type: String,
        size: Int
    ) {
        self.name = name
        self.type = type
        self.size = size
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.type = try container.contains(.type) ? container.decode(String.self, forKey: .type) : "file"
        self.size = try container.contains(.size) ? container.decode(Int.self, forKey: .size) : 0
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encode(type, forKey: .type)
        try container.encode(size, forKey: .size)
    }

    public func toMap() -> [String: Any] {
        return [
            "name": name as Any,
            "type": type as Any,
            "size": size as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxFile {
        let defaults: [String: Any] = [
            "name": "",
            "type": "file",
            "size": 0,
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxFile(
            name: map["name"] as! String,
            type: map["type"] as! String,
            size: map["size"] as! Int
        )
    }
}
