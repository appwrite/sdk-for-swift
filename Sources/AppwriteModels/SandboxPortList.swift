import Foundation
import JSONCodable

/// Sandbox ports list
open class SandboxPortList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case ports = "ports"
    }

    /// Total number of ports that matched your query.
    public let total: Int
    /// List of ports.
    public let ports: [SandboxPort]

    init(
        total: Int,
        ports: [SandboxPort]
    ) {
        self.total = total
        self.ports = ports
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.ports = try container.contains(.ports) ? container.decode([SandboxPort].self, forKey: .ports) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(ports, forKey: .ports)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "ports": ports.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxPortList {
        let defaults: [String: Any] = [
            "total": 0,
            "ports": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxPortList(
            total: map["total"] as! Int,
            ports: (map["ports"] as! [[String: Any]]).map { SandboxPort.from(map: $0) }
        )
    }
}
