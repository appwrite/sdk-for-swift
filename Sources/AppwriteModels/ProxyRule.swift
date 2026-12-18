import AppwriteEnums
import Foundation
import JSONCodable

/// Rule
open class ProxyRule: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case domain = "domain"
        case type = "type"
        case trigger = "trigger"
        case redirectUrl = "redirectUrl"
        case redirectStatusCode = "redirectStatusCode"
        case deploymentId = "deploymentId"
        case deploymentResourceType = "deploymentResourceType"
        case deploymentResourceId = "deploymentResourceId"
        case deploymentVcsProviderBranch = "deploymentVcsProviderBranch"
        case status = "status"
        case logs = "logs"
        case renewAt = "renewAt"
        case expireAt = "expireAt"
        case certificateStatus = "certificateStatus"
        case records = "records"
        case `protocol` = "protocol"
    }

    /// Rule ID.
    public let id: String
    /// Rule creation date in ISO 8601 format.
    public let createdAt: String
    /// Rule update date in ISO 8601 format.
    public let updatedAt: String
    /// Domain name.
    public let domain: String
    /// Action definition for the rule. Possible values are &quot;api&quot;, &quot;deployment&quot;, or &quot;redirect&quot;
    public let type: String
    /// Defines how the rule was created. Possible values are &quot;manual&quot; or &quot;deployment&quot;
    public let trigger: String
    /// URL to redirect to. Used if type is &quot;redirect&quot;
    public let redirectUrl: String
    /// Status code to apply during redirect. Used if type is &quot;redirect&quot;
    public let redirectStatusCode: Int
    /// ID of deployment. Used if type is &quot;deployment&quot;
    public let deploymentId: String
    /// Type of deployment resource: function, site, dedicatedDatabase, or sandbox.
    public let deploymentResourceType: AppwriteEnums.ProxyRuleDeploymentResourceType?
    /// ID of deployment&#039;s resource (site or function ID). Used if type is &quot;deployment&quot;
    public let deploymentResourceId: String
    /// Name of Git branch that updates rule. Used if type is &quot;deployment&quot;
    public let deploymentVcsProviderBranch: String
    /// Domain verification status. Possible values are &quot;unverified&quot;, &quot;verifying&quot;, &quot;verified&quot;
    public let status: AppwriteEnums.ProxyRuleStatus
    /// Logs from rule verification or certificate generation. Certificate generation logs are prioritized if both are available.
    public let logs: String
    /// Certificate auto-renewal date in ISO 8601 format.
    public let renewAt: String
    /// Certificate expiry date in ISO 8601 format. Empty when unknown or not checked yet.
    public let expireAt: String
    /// Certificate status, as last reported by the certificate provider. Possible values are &quot;pending&quot;, &quot;processing&quot;, &quot;issued&quot;, &quot;renewing&quot;, &quot;expiring&quot;, &quot;blocked&quot;, &quot;failed&quot;, or &quot;unknown&quot;. &quot;expiring&quot; means the certificate expires soon, or has already expired, and the provider has not renewed it yet, &quot;blocked&quot; means the provider waits on a DNS record from the domain owner, and &quot;failed&quot; means the provider stopped trying or the last issuance or renewal attempt failed. Empty until the certificate is next checked.
    public let certificateStatus: String
    /// DNS records the domain was last verified against, with what DNS returned for each. The CAA record, when listed, is required. CNAME, A and AAAA records are alternatives: the domain is verified when any one of them is. A TXT ownership record is listed once another project tried to add the domain: while it is required, the domain verifies only when the TXT record also resolves to this project. Empty until the domain is first checked.
    public let records: [ProxyRuleRecord]?
    /// Ingress protocol for the rule.
    public let `protocol`: AppwriteEnums.ProxyRuleProtocol

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        domain: String,
        type: String,
        trigger: String,
        redirectUrl: String,
        redirectStatusCode: Int,
        deploymentId: String,
        deploymentResourceType: AppwriteEnums.ProxyRuleDeploymentResourceType?,
        deploymentResourceId: String,
        deploymentVcsProviderBranch: String,
        status: AppwriteEnums.ProxyRuleStatus,
        logs: String,
        renewAt: String,
        expireAt: String,
        certificateStatus: String,
        records: [ProxyRuleRecord]?,
        `protocol`: AppwriteEnums.ProxyRuleProtocol
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.domain = domain
        self.type = type
        self.trigger = trigger
        self.redirectUrl = redirectUrl
        self.redirectStatusCode = redirectStatusCode
        self.deploymentId = deploymentId
        self.deploymentResourceType = deploymentResourceType
        self.deploymentResourceId = deploymentResourceId
        self.deploymentVcsProviderBranch = deploymentVcsProviderBranch
        self.status = status
        self.logs = logs
        self.renewAt = renewAt
        self.expireAt = expireAt
        self.certificateStatus = certificateStatus
        self.records = records
        self.`protocol` = `protocol`
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.domain = try container.contains(.domain) ? container.decode(String.self, forKey: .domain) : ""
        self.type = try container.contains(.type) ? container.decode(String.self, forKey: .type) : ""
        self.trigger = try container.contains(.trigger) ? container.decode(String.self, forKey: .trigger) : ""
        self.redirectUrl = try container.contains(.redirectUrl) ? container.decode(String.self, forKey: .redirectUrl) : ""
        self.redirectStatusCode = try container.contains(.redirectStatusCode) ? container.decode(Int.self, forKey: .redirectStatusCode) : 301
        self.deploymentId = try container.contains(.deploymentId) ? container.decode(String.self, forKey: .deploymentId) : ""
        if let deploymentResourceTypeString = try container.decodeIfPresent(String.self, forKey: .deploymentResourceType) {
            self.deploymentResourceType = AppwriteEnums.ProxyRuleDeploymentResourceType(rawValue: deploymentResourceTypeString)
        } else {
            self.deploymentResourceType = nil
        }
        self.deploymentResourceId = try container.contains(.deploymentResourceId) ? container.decode(String.self, forKey: .deploymentResourceId) : ""
        self.deploymentVcsProviderBranch = try container.contains(.deploymentVcsProviderBranch) ? container.decode(String.self, forKey: .deploymentVcsProviderBranch) : ""
        self.status = AppwriteEnums.ProxyRuleStatus(rawValue: try container.contains(.status) ? container.decode(String.self, forKey: .status) : "unverified")!
        self.logs = try container.contains(.logs) ? container.decode(String.self, forKey: .logs) : ""
        self.renewAt = try container.decode(String.self, forKey: .renewAt)
        self.expireAt = try container.contains(.expireAt) ? container.decode(String.self, forKey: .expireAt) : ""
        self.certificateStatus = try container.contains(.certificateStatus) ? container.decode(String.self, forKey: .certificateStatus) : ""
        self.records = try container.decodeIfPresent([ProxyRuleRecord].self, forKey: .records)
        self.`protocol` = AppwriteEnums.ProxyRuleProtocol(rawValue: try container.contains(.`protocol`) ? container.decode(String.self, forKey: .`protocol`) : "http")!
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(domain, forKey: .domain)
        try container.encode(type, forKey: .type)
        try container.encode(trigger, forKey: .trigger)
        try container.encode(redirectUrl, forKey: .redirectUrl)
        try container.encode(redirectStatusCode, forKey: .redirectStatusCode)
        try container.encode(deploymentId, forKey: .deploymentId)
        try container.encodeIfPresent(deploymentResourceType?.rawValue, forKey: .deploymentResourceType)
        try container.encode(deploymentResourceId, forKey: .deploymentResourceId)
        try container.encode(deploymentVcsProviderBranch, forKey: .deploymentVcsProviderBranch)
        try container.encode(status.rawValue, forKey: .status)
        try container.encode(logs, forKey: .logs)
        try container.encode(renewAt, forKey: .renewAt)
        try container.encode(expireAt, forKey: .expireAt)
        try container.encode(certificateStatus, forKey: .certificateStatus)
        try container.encodeIfPresent(records, forKey: .records)
        try container.encode(`protocol`.rawValue, forKey: .`protocol`)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "domain": domain as Any,
            "type": type as Any,
            "trigger": trigger as Any,
            "redirectUrl": redirectUrl as Any,
            "redirectStatusCode": redirectStatusCode as Any,
            "deploymentId": deploymentId as Any,
            "deploymentResourceType": deploymentResourceType?.rawValue as Any,
            "deploymentResourceId": deploymentResourceId as Any,
            "deploymentVcsProviderBranch": deploymentVcsProviderBranch as Any,
            "status": status.rawValue as Any,
            "logs": logs as Any,
            "renewAt": renewAt as Any,
            "expireAt": expireAt as Any,
            "certificateStatus": certificateStatus as Any,
            "records": records?.map { $0.toMap() } as Any,
            "protocol": `protocol`.rawValue as Any,
        ]
    }

    public static func from(map: [String: Any]) -> ProxyRule {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "domain": "",
            "type": "",
            "trigger": "",
            "redirectUrl": "",
            "redirectStatusCode": 301,
            "deploymentId": "",
            "deploymentResourceId": "",
            "deploymentVcsProviderBranch": "",
            "status": "unverified",
            "logs": "",
            "expireAt": "",
            "certificateStatus": "",
            "protocol": "http",
        ]
        let map = defaults.merging(map) { _, new in new }

        return ProxyRule(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            domain: map["domain"] as! String,
            type: map["type"] as! String,
            trigger: map["trigger"] as! String,
            redirectUrl: map["redirectUrl"] as! String,
            redirectStatusCode: map["redirectStatusCode"] as! Int,
            deploymentId: map["deploymentId"] as! String,
            deploymentResourceType: map["deploymentResourceType"] as? String != nil ? AppwriteEnums.ProxyRuleDeploymentResourceType(rawValue: map["deploymentResourceType"] as! String) : nil,
            deploymentResourceId: map["deploymentResourceId"] as! String,
            deploymentVcsProviderBranch: map["deploymentVcsProviderBranch"] as! String,
            status: AppwriteEnums.ProxyRuleStatus(rawValue: map["status"] as! String)!,
            logs: map["logs"] as! String,
            renewAt: map["renewAt"] as! String,
            expireAt: map["expireAt"] as! String,
            certificateStatus: map["certificateStatus"] as! String,
            records: (map["records"] as? [[String: Any]] ?? []).map { ProxyRuleRecord.from(map: $0) },
            `protocol`: AppwriteEnums.ProxyRuleProtocol(rawValue: map["protocol"] as! String)!
        )
    }
}
