import AppwriteEnums
import Foundation
import JSONCodable

/// Policy AI Data
open class PolicyAiData: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case retention = "retention"
        case regions = "regions"
        case training = "training"
    }

    /// Policy ID.
    public let id: String
    /// Whether models that may keep the data may be used.
    public let retention: Bool
    /// Regions models must run in. Empty when any region is allowed.
    public let regions: [AppwriteEnums.AIRegion]
    /// Whether models that may train on the data may be used.
    public let training: Bool

    init(
        id: String,
        retention: Bool,
        regions: [AppwriteEnums.AIRegion],
        training: Bool
    ) {
        self.id = id
        self.retention = retention
        self.regions = regions
        self.training = training
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.retention = try container.contains(.retention) ? container.decode(Bool.self, forKey: .retention) : true
        self.regions = (try container.contains(.regions) ? container.decode([String].self, forKey: .regions) : []).map { AppwriteEnums.AIRegion(rawValue: $0)! }
        self.training = try container.contains(.training) ? container.decode(Bool.self, forKey: .training) : true
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(retention, forKey: .retention)
        try container.encode(regions.map { $0.rawValue }, forKey: .regions)
        try container.encode(training, forKey: .training)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "retention": retention as Any,
            "regions": regions.map { $0.rawValue } as Any,
            "training": training as Any,
        ]
    }

    public static func from(map: [String: Any]) -> PolicyAiData {
        let defaults: [String: Any] = [
            "$id": "",
            "retention": true,
            "regions": [Any](),
            "training": true,
        ]
        let map = defaults.merging(map) { _, new in new }

        return PolicyAiData(
            id: map["$id"] as! String,
            retention: map["retention"] as! Bool,
            regions: (map["regions"] as! [String]).map { AppwriteEnums.AIRegion(rawValue: $0)! },
            training: map["training"] as! Bool
        )
    }
}
