import Foundation
import JSONCodable

/// Sandboxes list
open class SandboxList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case sandboxes = "sandboxes"
    }

    /// Total number of sandboxes that matched your query.
    public let total: Int
    /// List of sandboxes.
    public let sandboxes: [Sandbox]

    init(
        total: Int,
        sandboxes: [Sandbox]
    ) {
        self.total = total
        self.sandboxes = sandboxes
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.sandboxes = try container.contains(.sandboxes) ? container.decode([Sandbox].self, forKey: .sandboxes) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(sandboxes, forKey: .sandboxes)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "sandboxes": sandboxes.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxList {
        let defaults: [String: Any] = [
            "total": 0,
            "sandboxes": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxList(
            total: map["total"] as! Int,
            sandboxes: (map["sandboxes"] as! [[String: Any]]).map { Sandbox.from(map: $0) }
        )
    }
}
