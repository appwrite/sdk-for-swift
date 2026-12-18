import Foundation
import JSONCodable

/// Analytics goals list
open class AnalyticsGoalList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case goals = "goals"
    }

    /// Total number of goals that matched your query.
    public let total: Int
    /// List of goals.
    public let goals: [AnalyticsGoal]

    init(
        total: Int,
        goals: [AnalyticsGoal]
    ) {
        self.total = total
        self.goals = goals
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.goals = try container.contains(.goals) ? container.decode([AnalyticsGoal].self, forKey: .goals) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(goals, forKey: .goals)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "goals": goals.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> AnalyticsGoalList {
        let defaults: [String: Any] = [
            "total": 0,
            "goals": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return AnalyticsGoalList(
            total: map["total"] as! Int,
            goals: (map["goals"] as! [[String: Any]]).map { AnalyticsGoal.from(map: $0) }
        )
    }
}
