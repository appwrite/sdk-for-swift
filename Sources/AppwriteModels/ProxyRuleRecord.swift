import Foundation
import JSONCodable

/// RuleRecord
open class ProxyRuleRecord: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case type = "type"
        case name = "name"
        case expected = "expected"
        case current = "current"
        case regions = "regions"
        case status = "status"
        case message = "message"
        case `required` = "required"
    }

    /// Record check ID.
    public let id: String
    /// Record check creation date in ISO 8601 format. The date the record type was first checked for the rule.
    public let createdAt: String
    /// Record check update date in ISO 8601 format. The date DNS was last checked for this record.
    public let updatedAt: String
    /// DNS record type. Possible values are &quot;CNAME&quot;, &quot;A&quot;, &quot;AAAA&quot;, &quot;CAA&quot;, or &quot;TXT&quot;. A TXT record is the domain&#039;s ownership proof: it lives at `_appwrite.&lt;name&gt;` and holds the ID of the project the domain belongs to.
    public let type: String
    /// Hostname the record was looked up for. A CAA record that blocks the certificate names the parent it was found on. A TXT record names the domain, and is looked up at `_appwrite.&lt;name&gt;`.
    public let name: String
    /// Value the record is expected to have.
    public let expected: String
    /// Values DNS returned for the record type when last checked, at most 10. Empty when none were found.
    public let current: [String]
    /// What each region saw, when the record was checked from several. A record some regions see and others do not yet is still propagating. Empty when it was checked from one region only.
    public let regions: [ProxyRuleRecordRegion]?
    /// Check status. Possible values are &quot;verified&quot; when the expected value was found, &quot;missing&quot; when no record of the type exists yet, &quot;mismatch&quot; when records exist but none has the expected value, &quot;misplaced&quot; when no record exists but one was found at the domain followed by its zone, as DNS providers do when the full domain is entered as the host, or &quot;failed&quot; when the lookup itself failed.
    public let status: String
    /// Why the check did not pass. Empty when verified.
    public let message: String
    /// Whether the record must be verified on its own. Records that are not required are alternatives: the domain passes when any one of them is verified.
    public let `required`: Bool

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        type: String,
        name: String,
        expected: String,
        current: [String],
        regions: [ProxyRuleRecordRegion]?,
        status: String,
        message: String,
        `required`: Bool
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.type = type
        self.name = name
        self.expected = expected
        self.current = current
        self.regions = regions
        self.status = status
        self.message = message
        self.`required` = `required`
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.type = try container.contains(.type) ? container.decode(String.self, forKey: .type) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.expected = try container.contains(.expected) ? container.decode(String.self, forKey: .expected) : ""
        self.current = try container.contains(.current) ? container.decode([String].self, forKey: .current) : []
        self.regions = try container.decodeIfPresent([ProxyRuleRecordRegion].self, forKey: .regions)
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : ""
        self.message = try container.contains(.message) ? container.decode(String.self, forKey: .message) : ""
        self.`required` = try container.contains(.`required`) ? container.decode(Bool.self, forKey: .`required`) : false
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(type, forKey: .type)
        try container.encode(name, forKey: .name)
        try container.encode(expected, forKey: .expected)
        try container.encode(current, forKey: .current)
        try container.encodeIfPresent(regions, forKey: .regions)
        try container.encode(status, forKey: .status)
        try container.encode(message, forKey: .message)
        try container.encode(`required`, forKey: .`required`)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "type": type as Any,
            "name": name as Any,
            "expected": expected as Any,
            "current": current as Any,
            "regions": regions?.map { $0.toMap() } as Any,
            "status": status as Any,
            "message": message as Any,
            "required": `required` as Any,
        ]
    }

    public static func from(map: [String: Any]) -> ProxyRuleRecord {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "type": "",
            "name": "",
            "expected": "",
            "current": [Any](),
            "status": "",
            "message": "",
            "required": false,
        ]
        let map = defaults.merging(map) { _, new in new }

        return ProxyRuleRecord(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            type: map["type"] as! String,
            name: map["name"] as! String,
            expected: map["expected"] as! String,
            current: map["current"] as! [String],
            regions: (map["regions"] as? [[String: Any]] ?? []).map { ProxyRuleRecordRegion.from(map: $0) },
            status: map["status"] as! String,
            message: map["message"] as! String,
            `required`: map["required"] as! Bool
        )
    }
}
