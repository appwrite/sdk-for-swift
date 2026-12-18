import AppwriteEnums
import Foundation
import JSONCodable

/// SSODomain
open class SsoDomain: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case teamId = "teamId"
        case domain = "domain"
        case status = "status"
        case recordName = "recordName"
        case recordValue = "recordValue"
    }

    /// Domain ID.
    public let id: String
    /// Domain creation time in ISO 8601 format.
    public let createdAt: String
    /// Domain update time in ISO 8601 format.
    public let updatedAt: String
    /// ID of the team that claimed the domain.
    public let teamId: String
    /// Domain, for example `example.com`.
    public let domain: String
    /// Whether the TXT record proved the team owns the domain: `unverified` or `verified`.
    public let status: AppwriteEnums.SsoDomainStatus
    /// Name of the TXT record that proves ownership of the domain.
    public let recordName: String
    /// Value of the TXT record that proves ownership of the domain.
    public let recordValue: String

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        teamId: String,
        domain: String,
        status: AppwriteEnums.SsoDomainStatus,
        recordName: String,
        recordValue: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.teamId = teamId
        self.domain = domain
        self.status = status
        self.recordName = recordName
        self.recordValue = recordValue
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.teamId = try container.contains(.teamId) ? container.decode(String.self, forKey: .teamId) : ""
        self.domain = try container.contains(.domain) ? container.decode(String.self, forKey: .domain) : ""
        self.status = AppwriteEnums.SsoDomainStatus(rawValue: try container.contains(.status) ? container.decode(String.self, forKey: .status) : "unverified")!
        self.recordName = try container.contains(.recordName) ? container.decode(String.self, forKey: .recordName) : ""
        self.recordValue = try container.contains(.recordValue) ? container.decode(String.self, forKey: .recordValue) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(teamId, forKey: .teamId)
        try container.encode(domain, forKey: .domain)
        try container.encode(status.rawValue, forKey: .status)
        try container.encode(recordName, forKey: .recordName)
        try container.encode(recordValue, forKey: .recordValue)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "teamId": teamId as Any,
            "domain": domain as Any,
            "status": status.rawValue as Any,
            "recordName": recordName as Any,
            "recordValue": recordValue as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SsoDomain {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "teamId": "",
            "domain": "",
            "status": "unverified",
            "recordName": "",
            "recordValue": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return SsoDomain(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            teamId: map["teamId"] as! String,
            domain: map["domain"] as! String,
            status: AppwriteEnums.SsoDomainStatus(rawValue: map["status"] as! String)!,
            recordName: map["recordName"] as! String,
            recordValue: map["recordValue"] as! String
        )
    }
}
