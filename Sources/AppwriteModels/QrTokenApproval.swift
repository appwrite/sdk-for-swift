import Foundation
import JSONCodable

/// QR Token Approval
open class QrTokenApproval: Codable {

    enum CodingKeys: String, CodingKey {
        case tokenId = "tokenId"
        case status = "status"
        case userId = "userId"
    }

    /// QR token ID.
    public let tokenId: String
    /// QR token status. Possible values are: `pending`, `approved`, `rejected`, or `expired`.
    public let status: String
    /// ID of the user who approved the token. Empty unless the token is approved.
    public let userId: String

    init(
        tokenId: String,
        status: String,
        userId: String
    ) {
        self.tokenId = tokenId
        self.status = status
        self.userId = userId
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.tokenId = try container.contains(.tokenId) ? container.decode(String.self, forKey: .tokenId) : ""
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : "pending"
        self.userId = try container.contains(.userId) ? container.decode(String.self, forKey: .userId) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(tokenId, forKey: .tokenId)
        try container.encode(status, forKey: .status)
        try container.encode(userId, forKey: .userId)
    }

    public func toMap() -> [String: Any] {
        return [
            "tokenId": tokenId as Any,
            "status": status as Any,
            "userId": userId as Any,
        ]
    }

    public static func from(map: [String: Any]) -> QrTokenApproval {
        let defaults: [String: Any] = [
            "tokenId": "",
            "status": "pending",
            "userId": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return QrTokenApproval(
            tokenId: map["tokenId"] as! String,
            status: map["status"] as! String,
            userId: map["userId"] as! String
        )
    }
}
