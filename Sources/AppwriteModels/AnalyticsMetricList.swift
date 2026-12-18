import Foundation
import JSONCodable

/// AnalyticsMetricList
open class AnalyticsMetricList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case metrics = "metrics"
        case startAt = "startAt"
        case endAt = "endAt"
    }

    /// Total number of metric rows returned.
    public let total: Int
    /// Metric rows: one per time bucket, one per dimension value, or a single row for the flat aggregate.
    public let metrics: [AnalyticsMetric]
    /// Start of the window read, in ISO 8601. Later than requested when the range reached past the plan&#039;s data retention.
    public let startAt: String
    /// End of the window read, in ISO 8601.
    public let endAt: String

    init(
        total: Int,
        metrics: [AnalyticsMetric],
        startAt: String,
        endAt: String
    ) {
        self.total = total
        self.metrics = metrics
        self.startAt = startAt
        self.endAt = endAt
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.metrics = try container.contains(.metrics) ? container.decode([AnalyticsMetric].self, forKey: .metrics) : []
        self.startAt = try container.contains(.startAt) ? container.decode(String.self, forKey: .startAt) : ""
        self.endAt = try container.contains(.endAt) ? container.decode(String.self, forKey: .endAt) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(metrics, forKey: .metrics)
        try container.encode(startAt, forKey: .startAt)
        try container.encode(endAt, forKey: .endAt)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "metrics": metrics.map { $0.toMap() } as Any,
            "startAt": startAt as Any,
            "endAt": endAt as Any,
        ]
    }

    public static func from(map: [String: Any]) -> AnalyticsMetricList {
        let defaults: [String: Any] = [
            "total": 0,
            "metrics": [Any](),
            "startAt": "",
            "endAt": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return AnalyticsMetricList(
            total: map["total"] as! Int,
            metrics: (map["metrics"] as! [[String: Any]]).map { AnalyticsMetric.from(map: $0) },
            startAt: map["startAt"] as! String,
            endAt: map["endAt"] as! String
        )
    }
}
