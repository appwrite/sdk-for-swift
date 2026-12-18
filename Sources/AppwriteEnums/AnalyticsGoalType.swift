import Foundation

public enum AnalyticsGoalType: String, Codable, CustomStringConvertible {
    case event = "event"
    case page = "page"

    public var description: String {
        return rawValue
    }
}
