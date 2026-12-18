import Foundation
import JSONCodable

/// RuntimeLog
open class RuntimeLog: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case resourceType = "resourceType"
        case resourceId = "resourceId"
        case resourceInternalId = "resourceInternalId"
        case deploymentId = "deploymentId"
        case region = "region"
        case timestamp = "timestamp"
        case stream = "stream"
        case message = "message"
    }

    /// Log ID.
    public let id: String
    /// Resource type: functions, sites or databases.
    public let resourceType: String
    /// Resource ID.
    public let resourceId: String
    /// Resource internal ID.
    public let resourceInternalId: String
    /// Deployment ID. Empty for databases, which have no deployments.
    public let deploymentId: String
    /// Region the runtime ran in when it wrote the log.
    public let region: String
    /// Log timestamp.
    public let timestamp: String
    /// Log stream.
    public let stream: String
    /// Log message.
    public let message: String

    init(
        id: String,
        resourceType: String,
        resourceId: String,
        resourceInternalId: String,
        deploymentId: String,
        region: String,
        timestamp: String,
        stream: String,
        message: String
    ) {
        self.id = id
        self.resourceType = resourceType
        self.resourceId = resourceId
        self.resourceInternalId = resourceInternalId
        self.deploymentId = deploymentId
        self.region = region
        self.timestamp = timestamp
        self.stream = stream
        self.message = message
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.resourceType = try container.contains(.resourceType) ? container.decode(String.self, forKey: .resourceType) : ""
        self.resourceId = try container.contains(.resourceId) ? container.decode(String.self, forKey: .resourceId) : ""
        self.resourceInternalId = try container.contains(.resourceInternalId) ? container.decode(String.self, forKey: .resourceInternalId) : ""
        self.deploymentId = try container.contains(.deploymentId) ? container.decode(String.self, forKey: .deploymentId) : ""
        self.region = try container.contains(.region) ? container.decode(String.self, forKey: .region) : ""
        self.timestamp = try container.contains(.timestamp) ? container.decode(String.self, forKey: .timestamp) : ""
        self.stream = try container.contains(.stream) ? container.decode(String.self, forKey: .stream) : ""
        self.message = try container.contains(.message) ? container.decode(String.self, forKey: .message) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(resourceType, forKey: .resourceType)
        try container.encode(resourceId, forKey: .resourceId)
        try container.encode(resourceInternalId, forKey: .resourceInternalId)
        try container.encode(deploymentId, forKey: .deploymentId)
        try container.encode(region, forKey: .region)
        try container.encode(timestamp, forKey: .timestamp)
        try container.encode(stream, forKey: .stream)
        try container.encode(message, forKey: .message)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "resourceType": resourceType as Any,
            "resourceId": resourceId as Any,
            "resourceInternalId": resourceInternalId as Any,
            "deploymentId": deploymentId as Any,
            "region": region as Any,
            "timestamp": timestamp as Any,
            "stream": stream as Any,
            "message": message as Any,
        ]
    }

    public static func from(map: [String: Any]) -> RuntimeLog {
        let defaults: [String: Any] = [
            "$id": "",
            "resourceType": "",
            "resourceId": "",
            "resourceInternalId": "",
            "deploymentId": "",
            "region": "",
            "timestamp": "",
            "stream": "",
            "message": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return RuntimeLog(
            id: map["$id"] as! String,
            resourceType: map["resourceType"] as! String,
            resourceId: map["resourceId"] as! String,
            resourceInternalId: map["resourceInternalId"] as! String,
            deploymentId: map["deploymentId"] as! String,
            region: map["region"] as! String,
            timestamp: map["timestamp"] as! String,
            stream: map["stream"] as! String,
            message: map["message"] as! String
        )
    }
}
