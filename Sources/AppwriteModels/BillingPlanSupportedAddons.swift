import Foundation
import JSONCodable

/// BillingPlanSupportedAddons
open class BillingPlanSupportedAddons: Codable {

    enum CodingKeys: String, CodingKey {
        case baa = "baa"
        case premiumGeoDB = "premiumGeoDB"
        case premiumGeoDBOrg = "premiumGeoDBOrg"
        case sso = "sso"
        case ssoOrg = "ssoOrg"
        case backup_recovery = "backup_recovery"
        case ldap = "ldap"
    }

    /// Whether the plan supports BAA (Business Associate Agreement) addon
    public let baa: Bool
    /// Whether the plan supports Premium Geo DB addon (project-level)
    public let premiumGeoDB: Bool
    /// Whether the plan supports Premium Geo DB addon (organization-level)
    public let premiumGeoDBOrg: Bool
    /// Whether the plan supports the Single sign-on addon (project-level)
    public let sso: Bool
    /// Whether the plan supports the Single sign-on addon (organization-level)
    public let ssoOrg: Bool
    /// Whether the plan supports the backup and recovery addon
    public let backup_recovery: Bool
    /// Whether the plan supports the LDAP addon (project-level)
    public let ldap: Bool

    init(
        baa: Bool,
        premiumGeoDB: Bool,
        premiumGeoDBOrg: Bool,
        sso: Bool,
        ssoOrg: Bool,
        backup_recovery: Bool,
        ldap: Bool
    ) {
        self.baa = baa
        self.premiumGeoDB = premiumGeoDB
        self.premiumGeoDBOrg = premiumGeoDBOrg
        self.sso = sso
        self.ssoOrg = ssoOrg
        self.backup_recovery = backup_recovery
        self.ldap = ldap
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.baa = try container.contains(.baa) ? container.decode(Bool.self, forKey: .baa) : false
        self.premiumGeoDB = try container.contains(.premiumGeoDB) ? container.decode(Bool.self, forKey: .premiumGeoDB) : false
        self.premiumGeoDBOrg = try container.contains(.premiumGeoDBOrg) ? container.decode(Bool.self, forKey: .premiumGeoDBOrg) : false
        self.sso = try container.contains(.sso) ? container.decode(Bool.self, forKey: .sso) : false
        self.ssoOrg = try container.contains(.ssoOrg) ? container.decode(Bool.self, forKey: .ssoOrg) : false
        self.backup_recovery = try container.contains(.backup_recovery) ? container.decode(Bool.self, forKey: .backup_recovery) : false
        self.ldap = try container.contains(.ldap) ? container.decode(Bool.self, forKey: .ldap) : false
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(baa, forKey: .baa)
        try container.encode(premiumGeoDB, forKey: .premiumGeoDB)
        try container.encode(premiumGeoDBOrg, forKey: .premiumGeoDBOrg)
        try container.encode(sso, forKey: .sso)
        try container.encode(ssoOrg, forKey: .ssoOrg)
        try container.encode(backup_recovery, forKey: .backup_recovery)
        try container.encode(ldap, forKey: .ldap)
    }

    public func toMap() -> [String: Any] {
        return [
            "baa": baa as Any,
            "premiumGeoDB": premiumGeoDB as Any,
            "premiumGeoDBOrg": premiumGeoDBOrg as Any,
            "sso": sso as Any,
            "ssoOrg": ssoOrg as Any,
            "backup_recovery": backup_recovery as Any,
            "ldap": ldap as Any,
        ]
    }

    public static func from(map: [String: Any]) -> BillingPlanSupportedAddons {
        let defaults: [String: Any] = [
            "baa": false,
            "premiumGeoDB": false,
            "premiumGeoDBOrg": false,
            "sso": false,
            "ssoOrg": false,
            "backup_recovery": false,
            "ldap": false,
        ]
        let map = defaults.merging(map) { _, new in new }

        return BillingPlanSupportedAddons(
            baa: map["baa"] as! Bool,
            premiumGeoDB: map["premiumGeoDB"] as! Bool,
            premiumGeoDBOrg: map["premiumGeoDBOrg"] as! Bool,
            sso: map["sso"] as! Bool,
            ssoOrg: map["ssoOrg"] as! Bool,
            backup_recovery: map["backup_recovery"] as! Bool,
            ldap: map["ldap"] as! Bool
        )
    }
}
