import Foundation
import JSONCodable

/// domainPrivacy
open class DomainPrivacy: Codable {

    enum CodingKeys: String, CodingKey {
        case enabled = "enabled"
    }

    /// Whether the registrant&#039;s contact details are hidden in WHOIS.
    public let enabled: Bool

    init(
        enabled: Bool
    ) {
        self.enabled = enabled
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.enabled = try container.contains(.enabled) ? container.decode(Bool.self, forKey: .enabled) : false
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(enabled, forKey: .enabled)
    }

    public func toMap() -> [String: Any] {
        return [
            "enabled": enabled as Any
        ]
    }

    public static func from(map: [String: Any]) -> DomainPrivacy {
        let defaults: [String: Any] = ["enabled": false]
        let map = defaults.merging(map) { _, new in new }

        return DomainPrivacy(
            enabled: map["enabled"] as! Bool
        )
    }
}
