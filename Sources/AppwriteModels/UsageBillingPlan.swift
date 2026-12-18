import Foundation
import JSONCodable

/// usageBillingPlan
open class UsageBillingPlan: Codable {

    enum CodingKeys: String, CodingKey {
        case bandwidth = "bandwidth"
        case executions = "executions"
        case member = "member"
        case realtime = "realtime"
        case realtimeMessages = "realtimeMessages"
        case realtimeBandwidth = "realtimeBandwidth"
        case storage = "storage"
        case users = "users"
        case GBHours = "GBHours"
        case imageTransformations = "imageTransformations"
        case credits = "credits"
        case analyticsEvents = "analyticsEvents"
        case reviewCredits = "reviewCredits"
        case screenshotsGenerated = "screenshotsGenerated"
        case databasesWrites = "databasesWrites"
        case databasesReads = "databasesReads"
        case embeddingsNomicTokens = "embeddingsNomicTokens"
        case embeddingsMinilmTokens = "embeddingsMinilmTokens"
        case dedicatedDbStorage = "dedicatedDbStorage"
        case dedicatedDbBandwidth = "dedicatedDbBandwidth"
        case dedicatedDbReplica = "dedicatedDbReplica"
        case dedicatedDbCrossRegionReplica = "dedicatedDbCrossRegionReplica"
        case dedicatedDbPitr = "dedicatedDbPitr"
        case dedicatedDbExtensions = "dedicatedDbExtensions"
    }

    /// Bandwidth additional resources
    public let bandwidth: AdditionalResource?
    /// Executions additional resources
    public let executions: AdditionalResource?
    /// Member additional resources
    public let member: AdditionalResource?
    /// Realtime additional resources
    public let realtime: AdditionalResource?
    /// Realtime messages additional resources
    public let realtimeMessages: AdditionalResource?
    /// Realtime bandwidth additional resources
    public let realtimeBandwidth: AdditionalResource?
    /// Storage additional resources
    public let storage: AdditionalResource?
    /// User additional resources
    public let users: AdditionalResource?
    /// GBHour additional resources
    public let GBHours: AdditionalResource?
    /// Image transformation additional resources
    public let imageTransformations: AdditionalResource?
    /// Credits additional resources
    public let credits: AdditionalResource?
    /// Analytics event additional resources
    public let analyticsEvents: AdditionalResource?
    /// Review credit additional resources
    public let reviewCredits: AdditionalResource?
    /// Generated screenshot additional resources
    public let screenshotsGenerated: AdditionalResource?
    /// Database write additional resources
    public let databasesWrites: AdditionalResource?
    /// Database read additional resources
    public let databasesReads: AdditionalResource?
    /// Nomic text embedding token additional resources
    public let embeddingsNomicTokens: AdditionalResource?
    /// MiniLM text embedding token additional resources
    public let embeddingsMinilmTokens: AdditionalResource?
    /// Dedicated database storage additional resources
    public let dedicatedDbStorage: AdditionalResource?
    /// Dedicated database bandwidth additional resources
    public let dedicatedDbBandwidth: AdditionalResource?
    /// Dedicated database replica additional resources
    public let dedicatedDbReplica: AdditionalResource?
    /// Dedicated database cross-region replica additional resources
    public let dedicatedDbCrossRegionReplica: AdditionalResource?
    /// Dedicated database point-in-time recovery additional resources
    public let dedicatedDbPitr: AdditionalResource?
    /// Dedicated database extension additional resources
    public let dedicatedDbExtensions: AdditionalResource?

    init(
        bandwidth: AdditionalResource?,
        executions: AdditionalResource?,
        member: AdditionalResource?,
        realtime: AdditionalResource?,
        realtimeMessages: AdditionalResource?,
        realtimeBandwidth: AdditionalResource?,
        storage: AdditionalResource?,
        users: AdditionalResource?,
        GBHours: AdditionalResource?,
        imageTransformations: AdditionalResource?,
        credits: AdditionalResource?,
        analyticsEvents: AdditionalResource?,
        reviewCredits: AdditionalResource?,
        screenshotsGenerated: AdditionalResource?,
        databasesWrites: AdditionalResource?,
        databasesReads: AdditionalResource?,
        embeddingsNomicTokens: AdditionalResource?,
        embeddingsMinilmTokens: AdditionalResource?,
        dedicatedDbStorage: AdditionalResource?,
        dedicatedDbBandwidth: AdditionalResource?,
        dedicatedDbReplica: AdditionalResource?,
        dedicatedDbCrossRegionReplica: AdditionalResource?,
        dedicatedDbPitr: AdditionalResource?,
        dedicatedDbExtensions: AdditionalResource?
    ) {
        self.bandwidth = bandwidth
        self.executions = executions
        self.member = member
        self.realtime = realtime
        self.realtimeMessages = realtimeMessages
        self.realtimeBandwidth = realtimeBandwidth
        self.storage = storage
        self.users = users
        self.GBHours = GBHours
        self.imageTransformations = imageTransformations
        self.credits = credits
        self.analyticsEvents = analyticsEvents
        self.reviewCredits = reviewCredits
        self.screenshotsGenerated = screenshotsGenerated
        self.databasesWrites = databasesWrites
        self.databasesReads = databasesReads
        self.embeddingsNomicTokens = embeddingsNomicTokens
        self.embeddingsMinilmTokens = embeddingsMinilmTokens
        self.dedicatedDbStorage = dedicatedDbStorage
        self.dedicatedDbBandwidth = dedicatedDbBandwidth
        self.dedicatedDbReplica = dedicatedDbReplica
        self.dedicatedDbCrossRegionReplica = dedicatedDbCrossRegionReplica
        self.dedicatedDbPitr = dedicatedDbPitr
        self.dedicatedDbExtensions = dedicatedDbExtensions
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.bandwidth = try container.decodeIfPresent(AdditionalResource.self, forKey: .bandwidth)
        self.executions = try container.decodeIfPresent(AdditionalResource.self, forKey: .executions)
        self.member = try container.decodeIfPresent(AdditionalResource.self, forKey: .member)
        self.realtime = try container.decodeIfPresent(AdditionalResource.self, forKey: .realtime)
        self.realtimeMessages = try container.decodeIfPresent(AdditionalResource.self, forKey: .realtimeMessages)
        self.realtimeBandwidth = try container.decodeIfPresent(AdditionalResource.self, forKey: .realtimeBandwidth)
        self.storage = try container.decodeIfPresent(AdditionalResource.self, forKey: .storage)
        self.users = try container.decodeIfPresent(AdditionalResource.self, forKey: .users)
        self.GBHours = try container.decodeIfPresent(AdditionalResource.self, forKey: .GBHours)
        self.imageTransformations = try container.decodeIfPresent(AdditionalResource.self, forKey: .imageTransformations)
        self.credits = try container.decodeIfPresent(AdditionalResource.self, forKey: .credits)
        self.analyticsEvents = try container.decodeIfPresent(AdditionalResource.self, forKey: .analyticsEvents)
        self.reviewCredits = try container.decodeIfPresent(AdditionalResource.self, forKey: .reviewCredits)
        self.screenshotsGenerated = try container.decodeIfPresent(AdditionalResource.self, forKey: .screenshotsGenerated)
        self.databasesWrites = try container.decodeIfPresent(AdditionalResource.self, forKey: .databasesWrites)
        self.databasesReads = try container.decodeIfPresent(AdditionalResource.self, forKey: .databasesReads)
        self.embeddingsNomicTokens = try container.decodeIfPresent(AdditionalResource.self, forKey: .embeddingsNomicTokens)
        self.embeddingsMinilmTokens = try container.decodeIfPresent(AdditionalResource.self, forKey: .embeddingsMinilmTokens)
        self.dedicatedDbStorage = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbStorage)
        self.dedicatedDbBandwidth = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbBandwidth)
        self.dedicatedDbReplica = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbReplica)
        self.dedicatedDbCrossRegionReplica = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbCrossRegionReplica)
        self.dedicatedDbPitr = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbPitr)
        self.dedicatedDbExtensions = try container.decodeIfPresent(AdditionalResource.self, forKey: .dedicatedDbExtensions)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encodeIfPresent(bandwidth, forKey: .bandwidth)
        try container.encodeIfPresent(executions, forKey: .executions)
        try container.encodeIfPresent(member, forKey: .member)
        try container.encodeIfPresent(realtime, forKey: .realtime)
        try container.encodeIfPresent(realtimeMessages, forKey: .realtimeMessages)
        try container.encodeIfPresent(realtimeBandwidth, forKey: .realtimeBandwidth)
        try container.encodeIfPresent(storage, forKey: .storage)
        try container.encodeIfPresent(users, forKey: .users)
        try container.encodeIfPresent(GBHours, forKey: .GBHours)
        try container.encodeIfPresent(imageTransformations, forKey: .imageTransformations)
        try container.encodeIfPresent(credits, forKey: .credits)
        try container.encodeIfPresent(analyticsEvents, forKey: .analyticsEvents)
        try container.encodeIfPresent(reviewCredits, forKey: .reviewCredits)
        try container.encodeIfPresent(screenshotsGenerated, forKey: .screenshotsGenerated)
        try container.encodeIfPresent(databasesWrites, forKey: .databasesWrites)
        try container.encodeIfPresent(databasesReads, forKey: .databasesReads)
        try container.encodeIfPresent(embeddingsNomicTokens, forKey: .embeddingsNomicTokens)
        try container.encodeIfPresent(embeddingsMinilmTokens, forKey: .embeddingsMinilmTokens)
        try container.encodeIfPresent(dedicatedDbStorage, forKey: .dedicatedDbStorage)
        try container.encodeIfPresent(dedicatedDbBandwidth, forKey: .dedicatedDbBandwidth)
        try container.encodeIfPresent(dedicatedDbReplica, forKey: .dedicatedDbReplica)
        try container.encodeIfPresent(dedicatedDbCrossRegionReplica, forKey: .dedicatedDbCrossRegionReplica)
        try container.encodeIfPresent(dedicatedDbPitr, forKey: .dedicatedDbPitr)
        try container.encodeIfPresent(dedicatedDbExtensions, forKey: .dedicatedDbExtensions)
    }

    public func toMap() -> [String: Any] {
        return [
            "bandwidth": bandwidth?.toMap() as Any,
            "executions": executions?.toMap() as Any,
            "member": member?.toMap() as Any,
            "realtime": realtime?.toMap() as Any,
            "realtimeMessages": realtimeMessages?.toMap() as Any,
            "realtimeBandwidth": realtimeBandwidth?.toMap() as Any,
            "storage": storage?.toMap() as Any,
            "users": users?.toMap() as Any,
            "GBHours": GBHours?.toMap() as Any,
            "imageTransformations": imageTransformations?.toMap() as Any,
            "credits": credits?.toMap() as Any,
            "analyticsEvents": analyticsEvents?.toMap() as Any,
            "reviewCredits": reviewCredits?.toMap() as Any,
            "screenshotsGenerated": screenshotsGenerated?.toMap() as Any,
            "databasesWrites": databasesWrites?.toMap() as Any,
            "databasesReads": databasesReads?.toMap() as Any,
            "embeddingsNomicTokens": embeddingsNomicTokens?.toMap() as Any,
            "embeddingsMinilmTokens": embeddingsMinilmTokens?.toMap() as Any,
            "dedicatedDbStorage": dedicatedDbStorage?.toMap() as Any,
            "dedicatedDbBandwidth": dedicatedDbBandwidth?.toMap() as Any,
            "dedicatedDbReplica": dedicatedDbReplica?.toMap() as Any,
            "dedicatedDbCrossRegionReplica": dedicatedDbCrossRegionReplica?.toMap() as Any,
            "dedicatedDbPitr": dedicatedDbPitr?.toMap() as Any,
            "dedicatedDbExtensions": dedicatedDbExtensions?.toMap() as Any,
        ]
    }

    public static func from(map: [String: Any]) -> UsageBillingPlan {
        return UsageBillingPlan(
            bandwidth: map["bandwidth"] as? [String: Any] != nil ? AdditionalResource.from(map: map["bandwidth"] as! [String: Any]) : nil,
            executions: map["executions"] as? [String: Any] != nil ? AdditionalResource.from(map: map["executions"] as! [String: Any]) : nil,
            member: map["member"] as? [String: Any] != nil ? AdditionalResource.from(map: map["member"] as! [String: Any]) : nil,
            realtime: map["realtime"] as? [String: Any] != nil ? AdditionalResource.from(map: map["realtime"] as! [String: Any]) : nil,
            realtimeMessages: map["realtimeMessages"] as? [String: Any] != nil ? AdditionalResource.from(map: map["realtimeMessages"] as! [String: Any]) : nil,
            realtimeBandwidth: map["realtimeBandwidth"] as? [String: Any] != nil ? AdditionalResource.from(map: map["realtimeBandwidth"] as! [String: Any]) : nil,
            storage: map["storage"] as? [String: Any] != nil ? AdditionalResource.from(map: map["storage"] as! [String: Any]) : nil,
            users: map["users"] as? [String: Any] != nil ? AdditionalResource.from(map: map["users"] as! [String: Any]) : nil,
            GBHours: map["GBHours"] as? [String: Any] != nil ? AdditionalResource.from(map: map["GBHours"] as! [String: Any]) : nil,
            imageTransformations: map["imageTransformations"] as? [String: Any] != nil ? AdditionalResource.from(map: map["imageTransformations"] as! [String: Any]) : nil,
            credits: map["credits"] as? [String: Any] != nil ? AdditionalResource.from(map: map["credits"] as! [String: Any]) : nil,
            analyticsEvents: map["analyticsEvents"] as? [String: Any] != nil ? AdditionalResource.from(map: map["analyticsEvents"] as! [String: Any]) : nil,
            reviewCredits: map["reviewCredits"] as? [String: Any] != nil ? AdditionalResource.from(map: map["reviewCredits"] as! [String: Any]) : nil,
            screenshotsGenerated: map["screenshotsGenerated"] as? [String: Any] != nil ? AdditionalResource.from(map: map["screenshotsGenerated"] as! [String: Any]) : nil,
            databasesWrites: map["databasesWrites"] as? [String: Any] != nil ? AdditionalResource.from(map: map["databasesWrites"] as! [String: Any]) : nil,
            databasesReads: map["databasesReads"] as? [String: Any] != nil ? AdditionalResource.from(map: map["databasesReads"] as! [String: Any]) : nil,
            embeddingsNomicTokens: map["embeddingsNomicTokens"] as? [String: Any] != nil ? AdditionalResource.from(map: map["embeddingsNomicTokens"] as! [String: Any]) : nil,
            embeddingsMinilmTokens: map["embeddingsMinilmTokens"] as? [String: Any] != nil ? AdditionalResource.from(map: map["embeddingsMinilmTokens"] as! [String: Any]) : nil,
            dedicatedDbStorage: map["dedicatedDbStorage"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbStorage"] as! [String: Any]) : nil,
            dedicatedDbBandwidth: map["dedicatedDbBandwidth"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbBandwidth"] as! [String: Any]) : nil,
            dedicatedDbReplica: map["dedicatedDbReplica"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbReplica"] as! [String: Any]) : nil,
            dedicatedDbCrossRegionReplica: map["dedicatedDbCrossRegionReplica"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbCrossRegionReplica"] as! [String: Any]) : nil,
            dedicatedDbPitr: map["dedicatedDbPitr"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbPitr"] as! [String: Any]) : nil,
            dedicatedDbExtensions: map["dedicatedDbExtensions"] as? [String: Any] != nil ? AdditionalResource.from(map: map["dedicatedDbExtensions"] as! [String: Any]) : nil
        )
    }
}
