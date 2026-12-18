import Foundation
import JSONCodable

/// PoolerConfig
open class DedicatedDatabasePooler: Codable {

    enum CodingKeys: String, CodingKey {
        case enabled = "enabled"
        case mode = "mode"
        case maxConnections = "maxConnections"
        case defaultPoolSize = "defaultPoolSize"
        case port = "port"
        case readWriteSplitting = "readWriteSplitting"
    }

    /// Whether connection pooling is enabled.
    public let enabled: Bool
    /// Connection pool mode. Possible values: transaction (releases connections back to pool after each transaction), session (holds connections for the entire client session).
    public let mode: String
    /// Client-connection ceiling the pooler accepts. Enforced on MySQL and MariaDB; on PostgreSQL the pooler has no client cap, so this reports the database&#039;s advertised networkMaxConnections and cannot be set here.
    public let maxConnections: Int
    /// Default pool size per user.
    public let defaultPoolSize: Int
    /// Pooler listening port.
    public let port: Int
    /// Whether SELECTs are routed to HA replicas while writes and locked reads stay on the primary. Active only when HA is enabled.
    public let readWriteSplitting: Bool

    init(
        enabled: Bool,
        mode: String,
        maxConnections: Int,
        defaultPoolSize: Int,
        port: Int,
        readWriteSplitting: Bool
    ) {
        self.enabled = enabled
        self.mode = mode
        self.maxConnections = maxConnections
        self.defaultPoolSize = defaultPoolSize
        self.port = port
        self.readWriteSplitting = readWriteSplitting
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.enabled = try container.contains(.enabled) ? container.decode(Bool.self, forKey: .enabled) : false
        self.mode = try container.contains(.mode) ? container.decode(String.self, forKey: .mode) : "transaction"
        self.maxConnections = try container.contains(.maxConnections) ? container.decode(Int.self, forKey: .maxConnections) : 100
        self.defaultPoolSize = try container.contains(.defaultPoolSize) ? container.decode(Int.self, forKey: .defaultPoolSize) : 20
        self.port = try container.contains(.port) ? container.decode(Int.self, forKey: .port) : 6432
        self.readWriteSplitting = try container.contains(.readWriteSplitting) ? container.decode(Bool.self, forKey: .readWriteSplitting) : false
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(enabled, forKey: .enabled)
        try container.encode(mode, forKey: .mode)
        try container.encode(maxConnections, forKey: .maxConnections)
        try container.encode(defaultPoolSize, forKey: .defaultPoolSize)
        try container.encode(port, forKey: .port)
        try container.encode(readWriteSplitting, forKey: .readWriteSplitting)
    }

    public func toMap() -> [String: Any] {
        return [
            "enabled": enabled as Any,
            "mode": mode as Any,
            "maxConnections": maxConnections as Any,
            "defaultPoolSize": defaultPoolSize as Any,
            "port": port as Any,
            "readWriteSplitting": readWriteSplitting as Any,
        ]
    }

    public static func from(map: [String: Any]) -> DedicatedDatabasePooler {
        let defaults: [String: Any] = [
            "enabled": false,
            "mode": "transaction",
            "maxConnections": 100,
            "defaultPoolSize": 20,
            "port": 6432,
            "readWriteSplitting": false,
        ]
        let map = defaults.merging(map) { _, new in new }

        return DedicatedDatabasePooler(
            enabled: map["enabled"] as! Bool,
            mode: map["mode"] as! String,
            maxConnections: map["maxConnections"] as! Int,
            defaultPoolSize: map["defaultPoolSize"] as! Int,
            port: map["port"] as! Int,
            readWriteSplitting: map["readWriteSplitting"] as! Bool
        )
    }
}
