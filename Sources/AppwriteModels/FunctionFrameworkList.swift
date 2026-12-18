import Foundation
import JSONCodable

/// Function Frameworks List
open class FunctionFrameworkList: Codable {

    enum CodingKeys: String, CodingKey {
        case total = "total"
        case frameworks = "frameworks"
    }

    /// Total number of frameworks that matched your query.
    public let total: Int
    /// List of frameworks.
    public let frameworks: [FunctionFramework]

    init(
        total: Int,
        frameworks: [FunctionFramework]
    ) {
        self.total = total
        self.frameworks = frameworks
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.frameworks = try container.contains(.frameworks) ? container.decode([FunctionFramework].self, forKey: .frameworks) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(total, forKey: .total)
        try container.encode(frameworks, forKey: .frameworks)
    }

    public func toMap() -> [String: Any] {
        return [
            "total": total as Any,
            "frameworks": frameworks.map { $0.toMap() } as Any,
        ]
    }

    public static func from(map: [String: Any]) -> FunctionFrameworkList {
        let defaults: [String: Any] = [
            "total": 0,
            "frameworks": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return FunctionFrameworkList(
            total: map["total"] as! Int,
            frameworks: (map["frameworks"] as! [[String: Any]]).map { FunctionFramework.from(map: $0) }
        )
    }
}
