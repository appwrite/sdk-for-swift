import Foundation
import JSONCodable

/// AnalyticsMetric
open class AnalyticsMetric: Codable {

    enum CodingKeys: String, CodingKey {
        case value = "value"
        case date = "date"
        case visitors = "visitors"
        case sessions = "sessions"
        case pageviews = "pageviews"
        case events = "events"
        case users = "users"
        case firstSeen = "firstSeen"
        case lastSeen = "lastSeen"
        case visits = "visits"
        case bounceRate = "bounceRate"
        case visitDuration = "visitDuration"
        case viewsPerVisit = "viewsPerVisit"
        case scrollDepth = "scrollDepth"
        case engagementTime = "engagementTime"
        case goalId = "goalId"
        case conversions = "conversions"
        case conversionEvents = "conversionEvents"
        case conversionRate = "conversionRate"
    }

    /// Dimension value this row covers. Null when no dimension was requested, empty when the dimension could not be derived for those events.
    public let value: String?
    /// Start of the time bucket this row covers, in ISO 8601. Null when no interval was requested.
    public let date: String?
    /// Unique visitors in the requested range.
    public let visitors: Int
    /// Unique sessions in the requested range.
    public let sessions: Int
    /// Total page and screen view events (events named &quot;pageview&quot; or &quot;screen_view&quot;) in the requested range. The flat aggregate and the time series compute it; null on breakdown rows.
    public let pageviews: Int?
    /// Total events in the requested range.
    public let events: Int
    /// Unique identified users in the requested range. Anonymous events are not counted. Null on entry and exit page breakdown rows.
    public let users: Int?
    /// Time of the earliest event with this row&#039;s value in the requested range, in ISO 8601. Set on breakdown rows read from events; null otherwise, including the entry and exit page breakdowns. With `dimensions[]=props` and `propKey=appVersion`, this is when each app version was first seen.
    public let firstSeen: String?
    /// Time of the latest event with this row&#039;s value in the requested range, in ISO 8601. Null wherever `firstSeen` is.
    public let lastSeen: String?
    /// Total sessions with activity in the requested range. Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let visits: Int?
    /// Share of bounced visits, as a percentage; a visit is a bounce unless it records two or more page or screen views, at least one interaction, or ten seconds or more of activity. An interaction is any event that is neither a view nor automatic measurement such as &quot;app_foregrounded&quot;, &quot;engagement_time&quot; or &quot;scroll_depth&quot;. Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let bounceRate: Double?
    /// Average session length in seconds, measured first event to last event. Single-event sessions count as 0. Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let visitDuration: Double?
    /// Average pageviews per session (pageviews divided by visits). Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let viewsPerVisit: Double?
    /// Average scroll depth across events, as a percentage. Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let scrollDepth: Double?
    /// Average engaged time per session in seconds, counting only foreground time. Sessions that reported no engagement are excluded. Only the flat aggregate computes it; null on breakdown and time-series rows.
    public let engagementTime: Double?
    /// Goal ID on a `goal` breakdown row, whose `value` is the goal name; null otherwise.
    public let goalId: String?
    /// Unique visitors who completed the goal passed as `goalId`. Null when no goal was passed.
    public let conversions: Int?
    /// Times the goal passed as `goalId` was completed. Null when no goal was passed.
    public let conversionEvents: Int?
    /// Converting visitors as a percentage of the row&#039;s visitors. Null when no goal was passed.
    public let conversionRate: Double?

    init(
        value: String?,
        date: String?,
        visitors: Int,
        sessions: Int,
        pageviews: Int?,
        events: Int,
        users: Int?,
        firstSeen: String?,
        lastSeen: String?,
        visits: Int?,
        bounceRate: Double?,
        visitDuration: Double?,
        viewsPerVisit: Double?,
        scrollDepth: Double?,
        engagementTime: Double?,
        goalId: String?,
        conversions: Int?,
        conversionEvents: Int?,
        conversionRate: Double?
    ) {
        self.value = value
        self.date = date
        self.visitors = visitors
        self.sessions = sessions
        self.pageviews = pageviews
        self.events = events
        self.users = users
        self.firstSeen = firstSeen
        self.lastSeen = lastSeen
        self.visits = visits
        self.bounceRate = bounceRate
        self.visitDuration = visitDuration
        self.viewsPerVisit = viewsPerVisit
        self.scrollDepth = scrollDepth
        self.engagementTime = engagementTime
        self.goalId = goalId
        self.conversions = conversions
        self.conversionEvents = conversionEvents
        self.conversionRate = conversionRate
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.value = try container.decodeIfPresent(String.self, forKey: .value)
        self.date = try container.decodeIfPresent(String.self, forKey: .date)
        self.visitors = try container.contains(.visitors) ? container.decode(Int.self, forKey: .visitors) : 0
        self.sessions = try container.contains(.sessions) ? container.decode(Int.self, forKey: .sessions) : 0
        self.pageviews = try container.decodeIfPresent(Int.self, forKey: .pageviews)
        self.events = try container.contains(.events) ? container.decode(Int.self, forKey: .events) : 0
        self.users = try container.decodeIfPresent(Int.self, forKey: .users)
        self.firstSeen = try container.decodeIfPresent(String.self, forKey: .firstSeen)
        self.lastSeen = try container.decodeIfPresent(String.self, forKey: .lastSeen)
        self.visits = try container.decodeIfPresent(Int.self, forKey: .visits)
        self.bounceRate = try container.decodeIfPresent(Double.self, forKey: .bounceRate)
        self.visitDuration = try container.decodeIfPresent(Double.self, forKey: .visitDuration)
        self.viewsPerVisit = try container.decodeIfPresent(Double.self, forKey: .viewsPerVisit)
        self.scrollDepth = try container.decodeIfPresent(Double.self, forKey: .scrollDepth)
        self.engagementTime = try container.decodeIfPresent(Double.self, forKey: .engagementTime)
        self.goalId = try container.decodeIfPresent(String.self, forKey: .goalId)
        self.conversions = try container.decodeIfPresent(Int.self, forKey: .conversions)
        self.conversionEvents = try container.decodeIfPresent(Int.self, forKey: .conversionEvents)
        self.conversionRate = try container.decodeIfPresent(Double.self, forKey: .conversionRate)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encodeIfPresent(value, forKey: .value)
        try container.encodeIfPresent(date, forKey: .date)
        try container.encode(visitors, forKey: .visitors)
        try container.encode(sessions, forKey: .sessions)
        try container.encodeIfPresent(pageviews, forKey: .pageviews)
        try container.encode(events, forKey: .events)
        try container.encodeIfPresent(users, forKey: .users)
        try container.encodeIfPresent(firstSeen, forKey: .firstSeen)
        try container.encodeIfPresent(lastSeen, forKey: .lastSeen)
        try container.encodeIfPresent(visits, forKey: .visits)
        try container.encodeIfPresent(bounceRate, forKey: .bounceRate)
        try container.encodeIfPresent(visitDuration, forKey: .visitDuration)
        try container.encodeIfPresent(viewsPerVisit, forKey: .viewsPerVisit)
        try container.encodeIfPresent(scrollDepth, forKey: .scrollDepth)
        try container.encodeIfPresent(engagementTime, forKey: .engagementTime)
        try container.encodeIfPresent(goalId, forKey: .goalId)
        try container.encodeIfPresent(conversions, forKey: .conversions)
        try container.encodeIfPresent(conversionEvents, forKey: .conversionEvents)
        try container.encodeIfPresent(conversionRate, forKey: .conversionRate)
    }

    public func toMap() -> [String: Any] {
        return [
            "value": value as Any,
            "date": date as Any,
            "visitors": visitors as Any,
            "sessions": sessions as Any,
            "pageviews": pageviews as Any,
            "events": events as Any,
            "users": users as Any,
            "firstSeen": firstSeen as Any,
            "lastSeen": lastSeen as Any,
            "visits": visits as Any,
            "bounceRate": bounceRate as Any,
            "visitDuration": visitDuration as Any,
            "viewsPerVisit": viewsPerVisit as Any,
            "scrollDepth": scrollDepth as Any,
            "engagementTime": engagementTime as Any,
            "goalId": goalId as Any,
            "conversions": conversions as Any,
            "conversionEvents": conversionEvents as Any,
            "conversionRate": conversionRate as Any,
        ]
    }

    public static func from(map: [String: Any]) -> AnalyticsMetric {
        let defaults: [String: Any] = [
            "visitors": 0,
            "sessions": 0,
            "events": 0,
        ]
        let map = defaults.merging(map) { _, new in new }

        return AnalyticsMetric(
            value: map["value"] as? String,
            date: map["date"] as? String,
            visitors: map["visitors"] as! Int,
            sessions: map["sessions"] as! Int,
            pageviews: map["pageviews"] as? Int,
            events: map["events"] as! Int,
            users: map["users"] as? Int,
            firstSeen: map["firstSeen"] as? String,
            lastSeen: map["lastSeen"] as? String,
            visits: map["visits"] as? Int,
            bounceRate: map["bounceRate"] as? Double,
            visitDuration: map["visitDuration"] as? Double,
            viewsPerVisit: map["viewsPerVisit"] as? Double,
            scrollDepth: map["scrollDepth"] as? Double,
            engagementTime: map["engagementTime"] as? Double,
            goalId: map["goalId"] as? String,
            conversions: map["conversions"] as? Int,
            conversionEvents: map["conversionEvents"] as? Int,
            conversionRate: map["conversionRate"] as? Double
        )
    }
}
