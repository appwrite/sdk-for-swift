import Foundation
import JSONCodable

/// RuleRecordRegion
open class ProxyRuleRecordRegion: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case status = "status"
        case current = "current"
    }

    /// Region ID.
    public let id: String
    /// Region name.
    public let name: String
    /// What the region saw. Possible values are &quot;verified&quot; when it found the expected value, &quot;missing&quot; when it found no record of the type, &quot;mismatch&quot; when it found records without the expected value, or &quot;failed&quot; when its lookup failed.
    public let status: String
    /// Values the region found for the record type, at most 10. Empty when it found none.
    public let current: [String]

    init(
        id: String,
        name: String,
        status: String,
        current: [String]
    ) {
        self.id = id
        self.name = name
        self.status = status
        self.current = current
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : ""
        self.current = try container.contains(.current) ? container.decode([String].self, forKey: .current) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(status, forKey: .status)
        try container.encode(current, forKey: .current)
    }

    public func toMap() -> [String: Any] {
        return [
            "id": id as Any,
            "name": name as Any,
            "status": status as Any,
            "current": current as Any,
        ]
    }

    public static func from(map: [String: Any]) -> ProxyRuleRecordRegion {
        let defaults: [String: Any] = [
            "id": "",
            "name": "",
            "status": "",
            "current": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return ProxyRuleRecordRegion(
            id: map["id"] as! String,
            name: map["name"] as! String,
            status: map["status"] as! String,
            current: map["current"] as! [String]
        )
    }
}
