import AppwriteEnums
import Foundation
import JSONCodable

/// SSOProvider
open class SsoProvider: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case teamId = "teamId"
        case type = "type"
        case name = "name"
        case roles = "roles"
        case enabled = "enabled"
        case oidcClientId = "oidcClientId"
        case oidcClientSecretSet = "oidcClientSecretSet"
        case oidcWellKnownURL = "oidcWellKnownURL"
        case oidcAuthorizationURL = "oidcAuthorizationURL"
        case oidcTokenURL = "oidcTokenURL"
        case oidcUserInfoURL = "oidcUserInfoURL"
    }

    /// Identity provider ID.
    public let id: String
    /// Identity provider creation time in ISO 8601 format.
    public let createdAt: String
    /// Identity provider update time in ISO 8601 format.
    public let updatedAt: String
    /// ID of the team the identity provider signs people in to.
    public let teamId: String
    /// Protocol the identity provider speaks.
    public let type: AppwriteEnums.SsoProviderType
    /// Name people see when they choose how to sign in.
    public let name: String
    /// Roles people get when they join the team through this identity provider.
    public let roles: [String]
    /// Whether people can sign in through the identity provider.
    public let enabled: Bool
    /// Client ID of the OpenID Connect application registered at the identity provider.
    public let oidcClientId: String
    /// Whether an OpenID Connect client secret is stored. The secret itself is never returned.
    public let oidcClientSecretSet: Bool
    /// OpenID Connect discovery URL.
    public let oidcWellKnownURL: String
    /// OpenID Connect authorization endpoint, overriding the one from the discovery URL.
    public let oidcAuthorizationURL: String
    /// OpenID Connect token endpoint, overriding the one from the discovery URL.
    public let oidcTokenURL: String
    /// OpenID Connect user info endpoint, overriding the one from the discovery URL.
    public let oidcUserInfoURL: String

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        teamId: String,
        type: AppwriteEnums.SsoProviderType,
        name: String,
        roles: [String],
        enabled: Bool,
        oidcClientId: String,
        oidcClientSecretSet: Bool,
        oidcWellKnownURL: String,
        oidcAuthorizationURL: String,
        oidcTokenURL: String,
        oidcUserInfoURL: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.teamId = teamId
        self.type = type
        self.name = name
        self.roles = roles
        self.enabled = enabled
        self.oidcClientId = oidcClientId
        self.oidcClientSecretSet = oidcClientSecretSet
        self.oidcWellKnownURL = oidcWellKnownURL
        self.oidcAuthorizationURL = oidcAuthorizationURL
        self.oidcTokenURL = oidcTokenURL
        self.oidcUserInfoURL = oidcUserInfoURL
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.teamId = try container.contains(.teamId) ? container.decode(String.self, forKey: .teamId) : ""
        self.type = AppwriteEnums.SsoProviderType(rawValue: try container.contains(.type) ? container.decode(String.self, forKey: .type) : "oidc")!
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.roles = try container.contains(.roles) ? container.decode([String].self, forKey: .roles) : []
        self.enabled = try container.contains(.enabled) ? container.decode(Bool.self, forKey: .enabled) : false
        self.oidcClientId = try container.contains(.oidcClientId) ? container.decode(String.self, forKey: .oidcClientId) : ""
        self.oidcClientSecretSet = try container.contains(.oidcClientSecretSet) ? container.decode(Bool.self, forKey: .oidcClientSecretSet) : false
        self.oidcWellKnownURL = try container.contains(.oidcWellKnownURL) ? container.decode(String.self, forKey: .oidcWellKnownURL) : ""
        self.oidcAuthorizationURL = try container.contains(.oidcAuthorizationURL) ? container.decode(String.self, forKey: .oidcAuthorizationURL) : ""
        self.oidcTokenURL = try container.contains(.oidcTokenURL) ? container.decode(String.self, forKey: .oidcTokenURL) : ""
        self.oidcUserInfoURL = try container.contains(.oidcUserInfoURL) ? container.decode(String.self, forKey: .oidcUserInfoURL) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(teamId, forKey: .teamId)
        try container.encode(type.rawValue, forKey: .type)
        try container.encode(name, forKey: .name)
        try container.encode(roles, forKey: .roles)
        try container.encode(enabled, forKey: .enabled)
        try container.encode(oidcClientId, forKey: .oidcClientId)
        try container.encode(oidcClientSecretSet, forKey: .oidcClientSecretSet)
        try container.encode(oidcWellKnownURL, forKey: .oidcWellKnownURL)
        try container.encode(oidcAuthorizationURL, forKey: .oidcAuthorizationURL)
        try container.encode(oidcTokenURL, forKey: .oidcTokenURL)
        try container.encode(oidcUserInfoURL, forKey: .oidcUserInfoURL)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "teamId": teamId as Any,
            "type": type.rawValue as Any,
            "name": name as Any,
            "roles": roles as Any,
            "enabled": enabled as Any,
            "oidcClientId": oidcClientId as Any,
            "oidcClientSecretSet": oidcClientSecretSet as Any,
            "oidcWellKnownURL": oidcWellKnownURL as Any,
            "oidcAuthorizationURL": oidcAuthorizationURL as Any,
            "oidcTokenURL": oidcTokenURL as Any,
            "oidcUserInfoURL": oidcUserInfoURL as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SsoProvider {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "teamId": "",
            "type": "oidc",
            "name": "",
            "roles": [Any](),
            "enabled": false,
            "oidcClientId": "",
            "oidcClientSecretSet": false,
            "oidcWellKnownURL": "",
            "oidcAuthorizationURL": "",
            "oidcTokenURL": "",
            "oidcUserInfoURL": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return SsoProvider(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            teamId: map["teamId"] as! String,
            type: AppwriteEnums.SsoProviderType(rawValue: map["type"] as! String)!,
            name: map["name"] as! String,
            roles: map["roles"] as! [String],
            enabled: map["enabled"] as! Bool,
            oidcClientId: map["oidcClientId"] as! String,
            oidcClientSecretSet: map["oidcClientSecretSet"] as! Bool,
            oidcWellKnownURL: map["oidcWellKnownURL"] as! String,
            oidcAuthorizationURL: map["oidcAuthorizationURL"] as! String,
            oidcTokenURL: map["oidcTokenURL"] as! String,
            oidcUserInfoURL: map["oidcUserInfoURL"] as! String
        )
    }
}
