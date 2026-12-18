import Foundation
import JSONCodable

/// Addon
open class BillingPlanAddon: Codable {

    enum CodingKeys: String, CodingKey {
        case seats = "seats"
        case projects = "projects"
        case probes = "probes"
        case responders = "responders"
    }

    /// Addon seats
    public let seats: BillingPlanAddonDetails?
    /// Addon projects
    public let projects: BillingPlanAddonDetails?
    /// Addon synthetic checks
    public let probes: BillingPlanAddonDetails?
    /// Addon on-call responders
    public let responders: BillingPlanAddonDetails?

    init(
        seats: BillingPlanAddonDetails?,
        projects: BillingPlanAddonDetails?,
        probes: BillingPlanAddonDetails?,
        responders: BillingPlanAddonDetails?
    ) {
        self.seats = seats
        self.projects = projects
        self.probes = probes
        self.responders = responders
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.seats = try container.decodeIfPresent(BillingPlanAddonDetails.self, forKey: .seats)
        self.projects = try container.decodeIfPresent(BillingPlanAddonDetails.self, forKey: .projects)
        self.probes = try container.decodeIfPresent(BillingPlanAddonDetails.self, forKey: .probes)
        self.responders = try container.decodeIfPresent(BillingPlanAddonDetails.self, forKey: .responders)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encodeIfPresent(seats, forKey: .seats)
        try container.encodeIfPresent(projects, forKey: .projects)
        try container.encodeIfPresent(probes, forKey: .probes)
        try container.encodeIfPresent(responders, forKey: .responders)
    }

    public func toMap() -> [String: Any] {
        return [
            "seats": seats?.toMap() as Any,
            "projects": projects?.toMap() as Any,
            "probes": probes?.toMap() as Any,
            "responders": responders?.toMap() as Any,
        ]
    }

    public static func from(map: [String: Any]) -> BillingPlanAddon {
        return BillingPlanAddon(
            seats: map["seats"] as? [String: Any] != nil ? BillingPlanAddonDetails.from(map: map["seats"] as! [String: Any]) : nil,
            projects: map["projects"] as? [String: Any] != nil ? BillingPlanAddonDetails.from(map: map["projects"] as! [String: Any]) : nil,
            probes: map["probes"] as? [String: Any] != nil ? BillingPlanAddonDetails.from(map: map["probes"] as! [String: Any]) : nil,
            responders: map["responders"] as? [String: Any] != nil ? BillingPlanAddonDetails.from(map: map["responders"] as! [String: Any]) : nil
        )
    }
}
