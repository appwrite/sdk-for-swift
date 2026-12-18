import Foundation
import JSONCodable

/// Sandbox processes list
open class SandboxProcessList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case processes = "processes"
    }

    /// Total number of processes that matched your query.
    public let total: Int
    /// List of processes.
    public let processes: [SandboxProcess]

    init(
        total: Int,
        processes: [SandboxProcess]
    ) {
        self.total = total
        self.processes = processes
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.processes = try container.contains(.processes) ? container.decode([SandboxProcess].self, forKey: .processes) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(processes, forKey: .processes)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "processes": processes.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxProcessList {
        let defaults: [String: Any] = [
            "total": 0,
            "processes": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxProcessList(
            total: map["total"] as! Int,
            processes: (map["processes"] as! [[String: Any]]).map { SandboxProcess.from(map: $0) }
        )
    }
}
