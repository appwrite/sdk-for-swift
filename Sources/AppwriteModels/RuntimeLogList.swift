import Foundation
import JSONCodable

/// Runtime log list
open class RuntimeLogList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case logs = "logs"
    }

    /// Total number of logs that matched your query.
    public let total: Int
    /// List of logs.
    public let logs: [RuntimeLog]

    init(
        total: Int,
        logs: [RuntimeLog]
    ) {
        self.total = total
        self.logs = logs
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.logs = try container.contains(.logs) ? container.decode([RuntimeLog].self, forKey: .logs) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(logs, forKey: .logs)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "logs": logs.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> RuntimeLogList {
        let defaults: [String: Any] = [
            "total": 0,
            "logs": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return RuntimeLogList(
            total: map["total"] as! Int,
            logs: (map["logs"] as! [[String: Any]]).map { RuntimeLog.from(map: $0) }
        )
    }
}
