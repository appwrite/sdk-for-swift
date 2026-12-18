import AppwriteEnums
import Foundation
import JSONCodable

/// AnalyticsGoal
open class AnalyticsGoal: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case propertyId = "propertyId"
        case name = "name"
        case type = "type"
        case eventName = "eventName"
        case pagePath = "pagePath"
        case queries = "queries"
    }

    /// Goal ID.
    public let id: String
    /// Goal creation date in ISO 8601 format.
    public let createdAt: String
    /// Goal update date in ISO 8601 format.
    public let updatedAt: String
    /// ID of the analytics property the goal belongs to.
    public let propertyId: String
    /// Goal name.
    public let name: String
    /// Goal type: `event` or `page`.
    public let type: AppwriteEnums.AnalyticsGoalType
    /// Custom event name an `event` goal completes on. Empty for a `page` goal.
    public let eventName: String
    /// Path a `page` goal completes on. Empty for an `event` goal.
    public let pagePath: String
    /// Custom prop filters the completing event must also match.
    public let queries: [String]

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        propertyId: String,
        name: String,
        type: AppwriteEnums.AnalyticsGoalType,
        eventName: String,
        pagePath: String,
        queries: [String]
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.propertyId = propertyId
        self.name = name
        self.type = type
        self.eventName = eventName
        self.pagePath = pagePath
        self.queries = queries
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.propertyId = try container.contains(.propertyId) ? container.decode(String.self, forKey: .propertyId) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.type = AppwriteEnums.AnalyticsGoalType(rawValue: try container.contains(.type) ? container.decode(String.self, forKey: .type) : "event")!
        self.eventName = try container.contains(.eventName) ? container.decode(String.self, forKey: .eventName) : ""
        self.pagePath = try container.contains(.pagePath) ? container.decode(String.self, forKey: .pagePath) : ""
        self.queries = try container.contains(.queries) ? container.decode([String].self, forKey: .queries) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(propertyId, forKey: .propertyId)
        try container.encode(name, forKey: .name)
        try container.encode(type.rawValue, forKey: .type)
        try container.encode(eventName, forKey: .eventName)
        try container.encode(pagePath, forKey: .pagePath)
        try container.encode(queries, forKey: .queries)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "propertyId": propertyId as Any,
            "name": name as Any,
            "type": type.rawValue as Any,
            "eventName": eventName as Any,
            "pagePath": pagePath as Any,
            "queries": queries as Any,
        ]
    }

    public static func from(map: [String: Any]) -> AnalyticsGoal {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "propertyId": "",
            "name": "",
            "type": "event",
            "eventName": "",
            "pagePath": "",
            "queries": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return AnalyticsGoal(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            propertyId: map["propertyId"] as! String,
            name: map["name"] as! String,
            type: AppwriteEnums.AnalyticsGoalType(rawValue: map["type"] as! String)!,
            eventName: map["eventName"] as! String,
            pagePath: map["pagePath"] as! String,
            queries: map["queries"] as! [String]
        )
    }
}
