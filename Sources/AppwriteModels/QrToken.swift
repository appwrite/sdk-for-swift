import Foundation
import JSONCodable

/// QR Token
open class QrToken: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case secret = "secret"
        case url = "url"
        case phrase = "phrase"
        case status = "status"
        case expire = "expire"
        case ip = "ip"
        case osCode = "osCode"
        case osName = "osName"
        case osVersion = "osVersion"
        case clientType = "clientType"
        case clientCode = "clientCode"
        case clientName = "clientName"
        case clientVersion = "clientVersion"
        case clientEngine = "clientEngine"
        case clientEngineVersion = "clientEngineVersion"
        case deviceName = "deviceName"
        case deviceBrand = "deviceBrand"
        case deviceModel = "deviceModel"
        case countryCode = "countryCode"
        case countryName = "countryName"
    }

    /// QR token ID.
    public let id: String
    /// QR token creation date in ISO 8601 format.
    public let createdAt: String
    /// QR token secret. Only included when the token is created. Keep it on the device that is signing in: it reads the token status and, once the token is approved, it is exchanged for a session with the create session endpoint.
    public let secret: String
    /// URL to show as a QR code. It is the URL the token was created with, with the token ID added as the `tokenId` query parameter.
    public let url: String
    /// Security phrase of the token. Empty if a security phrase was not requested when creating the token. Show it on both devices so the user can confirm they match before approving.
    public let phrase: String
    /// QR token status. Possible values are: `pending`, `approved`, `rejected`, or `expired`.
    public let status: String
    /// QR token expiration date in ISO 8601 format.
    public let expire: String
    /// IP in use when the token was created: the IP of the device that is signing in.
    public let ip: String
    /// Operating system code name. View list of [available options](https://github.com/appwrite/appwrite/blob/master/docs/lists/os.json).
    public let osCode: String
    /// Operating system name.
    public let osName: String
    /// Operating system version.
    public let osVersion: String
    /// Client type.
    public let clientType: String
    /// Client code name. View list of [available options](https://github.com/appwrite/appwrite/blob/master/docs/lists/clients.json).
    public let clientCode: String
    /// Client name.
    public let clientName: String
    /// Client version.
    public let clientVersion: String
    /// Client engine name.
    public let clientEngine: String
    /// Client engine version.
    public let clientEngineVersion: String
    /// Device name.
    public let deviceName: String
    /// Device brand name.
    public let deviceBrand: String
    /// Device model name.
    public let deviceModel: String
    /// Country two-character ISO 3166-1 alpha code.
    public let countryCode: String
    /// Country name.
    public let countryName: String

    init(
        id: String,
        createdAt: String,
        secret: String,
        url: String,
        phrase: String,
        status: String,
        expire: String,
        ip: String,
        osCode: String,
        osName: String,
        osVersion: String,
        clientType: String,
        clientCode: String,
        clientName: String,
        clientVersion: String,
        clientEngine: String,
        clientEngineVersion: String,
        deviceName: String,
        deviceBrand: String,
        deviceModel: String,
        countryCode: String,
        countryName: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.secret = secret
        self.url = url
        self.phrase = phrase
        self.status = status
        self.expire = expire
        self.ip = ip
        self.osCode = osCode
        self.osName = osName
        self.osVersion = osVersion
        self.clientType = clientType
        self.clientCode = clientCode
        self.clientName = clientName
        self.clientVersion = clientVersion
        self.clientEngine = clientEngine
        self.clientEngineVersion = clientEngineVersion
        self.deviceName = deviceName
        self.deviceBrand = deviceBrand
        self.deviceModel = deviceModel
        self.countryCode = countryCode
        self.countryName = countryName
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.secret = try container.contains(.secret) ? container.decode(String.self, forKey: .secret) : ""
        self.url = try container.contains(.url) ? container.decode(String.self, forKey: .url) : ""
        self.phrase = try container.contains(.phrase) ? container.decode(String.self, forKey: .phrase) : ""
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : "pending"
        self.expire = try container.contains(.expire) ? container.decode(String.self, forKey: .expire) : ""
        self.ip = try container.contains(.ip) ? container.decode(String.self, forKey: .ip) : ""
        self.osCode = try container.contains(.osCode) ? container.decode(String.self, forKey: .osCode) : ""
        self.osName = try container.contains(.osName) ? container.decode(String.self, forKey: .osName) : ""
        self.osVersion = try container.contains(.osVersion) ? container.decode(String.self, forKey: .osVersion) : ""
        self.clientType = try container.contains(.clientType) ? container.decode(String.self, forKey: .clientType) : ""
        self.clientCode = try container.contains(.clientCode) ? container.decode(String.self, forKey: .clientCode) : ""
        self.clientName = try container.contains(.clientName) ? container.decode(String.self, forKey: .clientName) : ""
        self.clientVersion = try container.contains(.clientVersion) ? container.decode(String.self, forKey: .clientVersion) : ""
        self.clientEngine = try container.contains(.clientEngine) ? container.decode(String.self, forKey: .clientEngine) : ""
        self.clientEngineVersion = try container.contains(.clientEngineVersion) ? container.decode(String.self, forKey: .clientEngineVersion) : ""
        self.deviceName = try container.contains(.deviceName) ? container.decode(String.self, forKey: .deviceName) : ""
        self.deviceBrand = try container.contains(.deviceBrand) ? container.decode(String.self, forKey: .deviceBrand) : ""
        self.deviceModel = try container.contains(.deviceModel) ? container.decode(String.self, forKey: .deviceModel) : ""
        self.countryCode = try container.contains(.countryCode) ? container.decode(String.self, forKey: .countryCode) : ""
        self.countryName = try container.contains(.countryName) ? container.decode(String.self, forKey: .countryName) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(secret, forKey: .secret)
        try container.encode(url, forKey: .url)
        try container.encode(phrase, forKey: .phrase)
        try container.encode(status, forKey: .status)
        try container.encode(expire, forKey: .expire)
        try container.encode(ip, forKey: .ip)
        try container.encode(osCode, forKey: .osCode)
        try container.encode(osName, forKey: .osName)
        try container.encode(osVersion, forKey: .osVersion)
        try container.encode(clientType, forKey: .clientType)
        try container.encode(clientCode, forKey: .clientCode)
        try container.encode(clientName, forKey: .clientName)
        try container.encode(clientVersion, forKey: .clientVersion)
        try container.encode(clientEngine, forKey: .clientEngine)
        try container.encode(clientEngineVersion, forKey: .clientEngineVersion)
        try container.encode(deviceName, forKey: .deviceName)
        try container.encode(deviceBrand, forKey: .deviceBrand)
        try container.encode(deviceModel, forKey: .deviceModel)
        try container.encode(countryCode, forKey: .countryCode)
        try container.encode(countryName, forKey: .countryName)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "secret": secret as Any,
            "url": url as Any,
            "phrase": phrase as Any,
            "status": status as Any,
            "expire": expire as Any,
            "ip": ip as Any,
            "osCode": osCode as Any,
            "osName": osName as Any,
            "osVersion": osVersion as Any,
            "clientType": clientType as Any,
            "clientCode": clientCode as Any,
            "clientName": clientName as Any,
            "clientVersion": clientVersion as Any,
            "clientEngine": clientEngine as Any,
            "clientEngineVersion": clientEngineVersion as Any,
            "deviceName": deviceName as Any,
            "deviceBrand": deviceBrand as Any,
            "deviceModel": deviceModel as Any,
            "countryCode": countryCode as Any,
            "countryName": countryName as Any,
        ]
    }

    public static func from(map: [String: Any]) -> QrToken {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "secret": "",
            "url": "",
            "phrase": "",
            "status": "pending",
            "expire": "",
            "ip": "",
            "osCode": "",
            "osName": "",
            "osVersion": "",
            "clientType": "",
            "clientCode": "",
            "clientName": "",
            "clientVersion": "",
            "clientEngine": "",
            "clientEngineVersion": "",
            "deviceName": "",
            "deviceBrand": "",
            "deviceModel": "",
            "countryCode": "",
            "countryName": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return QrToken(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            secret: map["secret"] as! String,
            url: map["url"] as! String,
            phrase: map["phrase"] as! String,
            status: map["status"] as! String,
            expire: map["expire"] as! String,
            ip: map["ip"] as! String,
            osCode: map["osCode"] as! String,
            osName: map["osName"] as! String,
            osVersion: map["osVersion"] as! String,
            clientType: map["clientType"] as! String,
            clientCode: map["clientCode"] as! String,
            clientName: map["clientName"] as! String,
            clientVersion: map["clientVersion"] as! String,
            clientEngine: map["clientEngine"] as! String,
            clientEngineVersion: map["clientEngineVersion"] as! String,
            deviceName: map["deviceName"] as! String,
            deviceBrand: map["deviceBrand"] as! String,
            deviceModel: map["deviceModel"] as! String,
            countryCode: map["countryCode"] as! String,
            countryName: map["countryName"] as! String
        )
    }
}
