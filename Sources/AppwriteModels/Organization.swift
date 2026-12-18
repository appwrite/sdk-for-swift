import Foundation
import JSONCodable

/// Organization
open class Organization<T: Codable>: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case name = "name"
        case total = "total"
        case prefs = "prefs"
        case billingBudget = "billingBudget"
        case budgetAlerts = "budgetAlerts"
        case budgetNotify = "budgetNotify"
        case budgetCritical = "budgetCritical"
        case reviewCreditsOverage = "reviewCreditsOverage"
        case billingPlan = "billingPlan"
        case billingPlanId = "billingPlanId"
        case billingPlanDetails = "billingPlanDetails"
        case billingEmail = "billingEmail"
        case billingStartDate = "billingStartDate"
        case billingCurrentInvoiceDate = "billingCurrentInvoiceDate"
        case billingNextInvoiceDate = "billingNextInvoiceDate"
        case billingTrialStartDate = "billingTrialStartDate"
        case billingTrialDays = "billingTrialDays"
        case billingAggregationId = "billingAggregationId"
        case billingInvoiceId = "billingInvoiceId"
        case paymentMethodId = "paymentMethodId"
        case billingAddressId = "billingAddressId"
        case backupPaymentMethodId = "backupPaymentMethodId"
        case status = "status"
        case remarks = "remarks"
        case agreementBAA = "agreementBAA"
        case programManagerName = "programManagerName"
        case programManagerCalendar = "programManagerCalendar"
        case programDiscordChannelName = "programDiscordChannelName"
        case programDiscordChannelUrl = "programDiscordChannelUrl"
        case educationExpiresAt = "educationExpiresAt"
        case billingLimits = "billingLimits"
        case billingPlanDowngrade = "billingPlanDowngrade"
        case billingTaxId = "billingTaxId"
        case markedForDeletion = "markedForDeletion"
        case ssoRequired = "ssoRequired"
        case platform = "platform"
        case projects = "projects"
    }

    /// Team ID.
    public let id: String
    /// Team creation date in ISO 8601 format.
    public let createdAt: String
    /// Team update date in ISO 8601 format.
    public let updatedAt: String
    /// Team name.
    public let name: String
    /// Total number of team members.
    public let total: Int
    /// Team preferences as a key-value object
    public let prefs: Preferences<T>
    /// Project budget limit. Null when no budget is set.
    public let billingBudget: Int?
    /// Project budget limit
    public let budgetAlerts: [Int]
    /// Organization roles whose confirmed members are emailed when a budget alert fires.
    public let budgetNotify: [String]
    /// Budget alert percentages whose push notifications are critical.
    public let budgetCritical: [Int]
    /// Whether code reviews keep running past the included review credits and bill the extra. When false, reviews stop at the allowance and no extra credits are billed.
    public let reviewCreditsOverage: Bool
    /// Organization&#039;s billing plan ID.
    public let billingPlan: String
    /// Organization&#039;s billing plan ID.
    public let billingPlanId: String
    /// Organization&#039;s billing plan.
    public let billingPlanDetails: BillingPlan
    /// Billing email set for the organization.
    public let billingEmail: String
    /// Billing cycle start date.
    public let billingStartDate: String?
    /// Current invoice cycle start date.
    public let billingCurrentInvoiceDate: String?
    /// Next invoice cycle start date.
    public let billingNextInvoiceDate: String?
    /// Start date of trial.
    public let billingTrialStartDate: String?
    /// Number of trial days.
    public let billingTrialDays: Int?
    /// Current active aggregation id.
    public let billingAggregationId: String?
    /// Current active aggregation id.
    public let billingInvoiceId: String?
    /// Default payment method.
    public let paymentMethodId: String?
    /// Default payment method.
    public let billingAddressId: String?
    /// Backup payment method.
    public let backupPaymentMethodId: String?
    /// Team status.
    public let status: String
    /// Remarks on team status.
    public let remarks: String?
    /// Organization agreements
    public let agreementBAA: String?
    /// Program manager&#039;s name.
    public let programManagerName: String?
    /// Program manager&#039;s calendar link.
    public let programManagerCalendar: String?
    /// Program&#039;s discord channel name.
    public let programDiscordChannelName: String?
    /// Program&#039;s discord channel URL.
    public let programDiscordChannelUrl: String?
    /// When the education plan ends, for an organization on it.
    public let educationExpiresAt: String?
    /// Billing limits reached
    public let billingLimits: BillingLimits?
    /// Billing plan selected for downgrade.
    public let billingPlanDowngrade: String?
    /// Tax Id
    public let billingTaxId: String?
    /// Marked for deletion
    public let markedForDeletion: Bool
    /// Whether members on the organization&#039;s verified domains must reach it through single sign-on. Owners are exempt and can always sign in with any method.
    public let ssoRequired: Bool
    /// Product with which the organization is associated (appwrite or imagine)
    public let platform: String
    /// Selected projects
    public let projects: [String]

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        name: String,
        total: Int,
        prefs: Preferences<T>,
        billingBudget: Int?,
        budgetAlerts: [Int],
        budgetNotify: [String],
        budgetCritical: [Int],
        reviewCreditsOverage: Bool,
        billingPlan: String,
        billingPlanId: String,
        billingPlanDetails: BillingPlan,
        billingEmail: String,
        billingStartDate: String?,
        billingCurrentInvoiceDate: String?,
        billingNextInvoiceDate: String?,
        billingTrialStartDate: String?,
        billingTrialDays: Int?,
        billingAggregationId: String?,
        billingInvoiceId: String?,
        paymentMethodId: String?,
        billingAddressId: String?,
        backupPaymentMethodId: String?,
        status: String,
        remarks: String?,
        agreementBAA: String?,
        programManagerName: String?,
        programManagerCalendar: String?,
        programDiscordChannelName: String?,
        programDiscordChannelUrl: String?,
        educationExpiresAt: String?,
        billingLimits: BillingLimits?,
        billingPlanDowngrade: String?,
        billingTaxId: String?,
        markedForDeletion: Bool,
        ssoRequired: Bool,
        platform: String,
        projects: [String]
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.total = total
        self.prefs = prefs
        self.billingBudget = billingBudget
        self.budgetAlerts = budgetAlerts
        self.budgetNotify = budgetNotify
        self.budgetCritical = budgetCritical
        self.reviewCreditsOverage = reviewCreditsOverage
        self.billingPlan = billingPlan
        self.billingPlanId = billingPlanId
        self.billingPlanDetails = billingPlanDetails
        self.billingEmail = billingEmail
        self.billingStartDate = billingStartDate
        self.billingCurrentInvoiceDate = billingCurrentInvoiceDate
        self.billingNextInvoiceDate = billingNextInvoiceDate
        self.billingTrialStartDate = billingTrialStartDate
        self.billingTrialDays = billingTrialDays
        self.billingAggregationId = billingAggregationId
        self.billingInvoiceId = billingInvoiceId
        self.paymentMethodId = paymentMethodId
        self.billingAddressId = billingAddressId
        self.backupPaymentMethodId = backupPaymentMethodId
        self.status = status
        self.remarks = remarks
        self.agreementBAA = agreementBAA
        self.programManagerName = programManagerName
        self.programManagerCalendar = programManagerCalendar
        self.programDiscordChannelName = programDiscordChannelName
        self.programDiscordChannelUrl = programDiscordChannelUrl
        self.educationExpiresAt = educationExpiresAt
        self.billingLimits = billingLimits
        self.billingPlanDowngrade = billingPlanDowngrade
        self.billingTaxId = billingTaxId
        self.markedForDeletion = markedForDeletion
        self.ssoRequired = ssoRequired
        self.platform = platform
        self.projects = projects
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.total = try container.contains(.total) ? container.decode(Int.self, forKey: .total) : 0
        self.prefs = try container.decode(Preferences<T>.self, forKey: .prefs)
        self.billingBudget = try container.decodeIfPresent(Int.self, forKey: .billingBudget)
        self.budgetAlerts = try container.contains(.budgetAlerts) ? container.decode([Int].self, forKey: .budgetAlerts) : [
        75
    ]
        self.budgetNotify = try container.contains(.budgetNotify) ? container.decode([String].self, forKey: .budgetNotify) : [
        "owner",
        "billing"
    ]
        self.budgetCritical = try container.contains(.budgetCritical) ? container.decode([Int].self, forKey: .budgetCritical) : []
        self.reviewCreditsOverage = try container.contains(.reviewCreditsOverage) ? container.decode(Bool.self, forKey: .reviewCreditsOverage) : true
        self.billingPlan = try container.contains(.billingPlan) ? container.decode(String.self, forKey: .billingPlan) : "tier-0"
        self.billingPlanId = try container.contains(.billingPlanId) ? container.decode(String.self, forKey: .billingPlanId) : "tier-0"
        self.billingPlanDetails = try container.decode(BillingPlan.self, forKey: .billingPlanDetails)
        self.billingEmail = try container.contains(.billingEmail) ? container.decode(String.self, forKey: .billingEmail) : ""
        self.billingStartDate = try container.decodeIfPresent(String.self, forKey: .billingStartDate)
        self.billingCurrentInvoiceDate = try container.decodeIfPresent(String.self, forKey: .billingCurrentInvoiceDate)
        self.billingNextInvoiceDate = try container.decodeIfPresent(String.self, forKey: .billingNextInvoiceDate)
        self.billingTrialStartDate = try container.decodeIfPresent(String.self, forKey: .billingTrialStartDate)
        self.billingTrialDays = try container.decodeIfPresent(Int.self, forKey: .billingTrialDays)
        self.billingAggregationId = try container.decodeIfPresent(String.self, forKey: .billingAggregationId)
        self.billingInvoiceId = try container.decodeIfPresent(String.self, forKey: .billingInvoiceId)
        self.paymentMethodId = try container.decodeIfPresent(String.self, forKey: .paymentMethodId)
        self.billingAddressId = try container.decodeIfPresent(String.self, forKey: .billingAddressId)
        self.backupPaymentMethodId = try container.decodeIfPresent(String.self, forKey: .backupPaymentMethodId)
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : "draft"
        self.remarks = try container.decodeIfPresent(String.self, forKey: .remarks)
        self.agreementBAA = try container.decodeIfPresent(String.self, forKey: .agreementBAA)
        self.programManagerName = try container.decodeIfPresent(String.self, forKey: .programManagerName)
        self.programManagerCalendar = try container.decodeIfPresent(String.self, forKey: .programManagerCalendar)
        self.programDiscordChannelName = try container.decodeIfPresent(String.self, forKey: .programDiscordChannelName)
        self.programDiscordChannelUrl = try container.decodeIfPresent(String.self, forKey: .programDiscordChannelUrl)
        self.educationExpiresAt = try container.decodeIfPresent(String.self, forKey: .educationExpiresAt)
        self.billingLimits = try container.decodeIfPresent(BillingLimits.self, forKey: .billingLimits)
        self.billingPlanDowngrade = try container.decodeIfPresent(String.self, forKey: .billingPlanDowngrade)
        self.billingTaxId = try container.decodeIfPresent(String.self, forKey: .billingTaxId)
        self.markedForDeletion = try container.contains(.markedForDeletion) ? container.decode(Bool.self, forKey: .markedForDeletion) : false
        self.ssoRequired = try container.contains(.ssoRequired) ? container.decode(Bool.self, forKey: .ssoRequired) : false
        self.platform = try container.contains(.platform) ? container.decode(String.self, forKey: .platform) : "appwrite"
        self.projects = try container.contains(.projects) ? container.decode([String].self, forKey: .projects) : []
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(name, forKey: .name)
        try container.encode(total, forKey: .total)
        try container.encode(prefs, forKey: .prefs)
        try container.encodeIfPresent(billingBudget, forKey: .billingBudget)
        try container.encode(budgetAlerts, forKey: .budgetAlerts)
        try container.encode(budgetNotify, forKey: .budgetNotify)
        try container.encode(budgetCritical, forKey: .budgetCritical)
        try container.encode(reviewCreditsOverage, forKey: .reviewCreditsOverage)
        try container.encode(billingPlan, forKey: .billingPlan)
        try container.encode(billingPlanId, forKey: .billingPlanId)
        try container.encode(billingPlanDetails, forKey: .billingPlanDetails)
        try container.encode(billingEmail, forKey: .billingEmail)
        try container.encodeIfPresent(billingStartDate, forKey: .billingStartDate)
        try container.encodeIfPresent(billingCurrentInvoiceDate, forKey: .billingCurrentInvoiceDate)
        try container.encodeIfPresent(billingNextInvoiceDate, forKey: .billingNextInvoiceDate)
        try container.encodeIfPresent(billingTrialStartDate, forKey: .billingTrialStartDate)
        try container.encodeIfPresent(billingTrialDays, forKey: .billingTrialDays)
        try container.encodeIfPresent(billingAggregationId, forKey: .billingAggregationId)
        try container.encodeIfPresent(billingInvoiceId, forKey: .billingInvoiceId)
        try container.encodeIfPresent(paymentMethodId, forKey: .paymentMethodId)
        try container.encodeIfPresent(billingAddressId, forKey: .billingAddressId)
        try container.encodeIfPresent(backupPaymentMethodId, forKey: .backupPaymentMethodId)
        try container.encode(status, forKey: .status)
        try container.encodeIfPresent(remarks, forKey: .remarks)
        try container.encodeIfPresent(agreementBAA, forKey: .agreementBAA)
        try container.encodeIfPresent(programManagerName, forKey: .programManagerName)
        try container.encodeIfPresent(programManagerCalendar, forKey: .programManagerCalendar)
        try container.encodeIfPresent(programDiscordChannelName, forKey: .programDiscordChannelName)
        try container.encodeIfPresent(programDiscordChannelUrl, forKey: .programDiscordChannelUrl)
        try container.encodeIfPresent(educationExpiresAt, forKey: .educationExpiresAt)
        try container.encodeIfPresent(billingLimits, forKey: .billingLimits)
        try container.encodeIfPresent(billingPlanDowngrade, forKey: .billingPlanDowngrade)
        try container.encodeIfPresent(billingTaxId, forKey: .billingTaxId)
        try container.encode(markedForDeletion, forKey: .markedForDeletion)
        try container.encode(ssoRequired, forKey: .ssoRequired)
        try container.encode(platform, forKey: .platform)
        try container.encode(projects, forKey: .projects)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "name": name as Any,
            "total": total as Any,
            "prefs": prefs.toMap() as Any,
            "billingBudget": billingBudget as Any,
            "budgetAlerts": budgetAlerts as Any,
            "budgetNotify": budgetNotify as Any,
            "budgetCritical": budgetCritical as Any,
            "reviewCreditsOverage": reviewCreditsOverage as Any,
            "billingPlan": billingPlan as Any,
            "billingPlanId": billingPlanId as Any,
            "billingPlanDetails": billingPlanDetails.toMap() as Any,
            "billingEmail": billingEmail as Any,
            "billingStartDate": billingStartDate as Any,
            "billingCurrentInvoiceDate": billingCurrentInvoiceDate as Any,
            "billingNextInvoiceDate": billingNextInvoiceDate as Any,
            "billingTrialStartDate": billingTrialStartDate as Any,
            "billingTrialDays": billingTrialDays as Any,
            "billingAggregationId": billingAggregationId as Any,
            "billingInvoiceId": billingInvoiceId as Any,
            "paymentMethodId": paymentMethodId as Any,
            "billingAddressId": billingAddressId as Any,
            "backupPaymentMethodId": backupPaymentMethodId as Any,
            "status": status as Any,
            "remarks": remarks as Any,
            "agreementBAA": agreementBAA as Any,
            "programManagerName": programManagerName as Any,
            "programManagerCalendar": programManagerCalendar as Any,
            "programDiscordChannelName": programDiscordChannelName as Any,
            "programDiscordChannelUrl": programDiscordChannelUrl as Any,
            "educationExpiresAt": educationExpiresAt as Any,
            "billingLimits": billingLimits?.toMap() as Any,
            "billingPlanDowngrade": billingPlanDowngrade as Any,
            "billingTaxId": billingTaxId as Any,
            "markedForDeletion": markedForDeletion as Any,
            "ssoRequired": ssoRequired as Any,
            "platform": platform as Any,
            "projects": projects as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Organization {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "name": "",
            "total": 0,
            "budgetAlerts": [75] as [Any],
            "budgetNotify": ["owner", "billing"] as [Any],
            "budgetCritical": [Any](),
            "reviewCreditsOverage": true,
            "billingPlan": "tier-0",
            "billingPlanId": "tier-0",
            "billingEmail": "",
            "status": "draft",
            "markedForDeletion": false,
            "ssoRequired": false,
            "platform": "appwrite",
            "projects": [Any](),
        ]
        let map = defaults.merging(map) { _, new in new }

        return Organization(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            name: map["name"] as! String,
            total: map["total"] as! Int,
            prefs: Preferences.from(map: map["prefs"] as! [String: Any]),
            billingBudget: map["billingBudget"] as? Int,
            budgetAlerts: map["budgetAlerts"] as! [Int],
            budgetNotify: map["budgetNotify"] as! [String],
            budgetCritical: map["budgetCritical"] as! [Int],
            reviewCreditsOverage: map["reviewCreditsOverage"] as! Bool,
            billingPlan: map["billingPlan"] as! String,
            billingPlanId: map["billingPlanId"] as! String,
            billingPlanDetails: BillingPlan.from(map: map["billingPlanDetails"] as! [String: Any]),
            billingEmail: map["billingEmail"] as! String,
            billingStartDate: map["billingStartDate"] as? String,
            billingCurrentInvoiceDate: map["billingCurrentInvoiceDate"] as? String,
            billingNextInvoiceDate: map["billingNextInvoiceDate"] as? String,
            billingTrialStartDate: map["billingTrialStartDate"] as? String,
            billingTrialDays: map["billingTrialDays"] as? Int,
            billingAggregationId: map["billingAggregationId"] as? String,
            billingInvoiceId: map["billingInvoiceId"] as? String,
            paymentMethodId: map["paymentMethodId"] as? String,
            billingAddressId: map["billingAddressId"] as? String,
            backupPaymentMethodId: map["backupPaymentMethodId"] as? String,
            status: map["status"] as! String,
            remarks: map["remarks"] as? String,
            agreementBAA: map["agreementBAA"] as? String,
            programManagerName: map["programManagerName"] as? String,
            programManagerCalendar: map["programManagerCalendar"] as? String,
            programDiscordChannelName: map["programDiscordChannelName"] as? String,
            programDiscordChannelUrl: map["programDiscordChannelUrl"] as? String,
            educationExpiresAt: map["educationExpiresAt"] as? String,
            billingLimits: map["billingLimits"] as? [String: Any] != nil ? BillingLimits.from(map: map["billingLimits"] as! [String: Any]) : nil,
            billingPlanDowngrade: map["billingPlanDowngrade"] as? String,
            billingTaxId: map["billingTaxId"] as? String,
            markedForDeletion: map["markedForDeletion"] as! Bool,
            ssoRequired: map["ssoRequired"] as! Bool,
            platform: map["platform"] as! String,
            projects: map["projects"] as! [String]
        )
    }
}
