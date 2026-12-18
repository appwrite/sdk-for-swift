import Foundation
import JSONCodable

/// Session
open class Session: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case userId = "userId"
        case userName = "userName"
        case expire = "expire"
        case provider = "provider"
        case providerUid = "providerUid"
        case providerAccessToken = "providerAccessToken"
        case providerAccessTokenExpiry = "providerAccessTokenExpiry"
        case providerRefreshToken = "providerRefreshToken"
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
        case current = "current"
        case factors = "factors"
        case secret = "secret"
        case mfaUpdatedAt = "mfaUpdatedAt"
        case city = "city"
        case timeZone = "timeZone"
        case postalCode = "postalCode"
        case latitude = "latitude"
        case longitude = "longitude"
        case continentCode = "continentCode"
        case weatherCode = "weatherCode"
        case autonomousSystemNumber = "autonomousSystemNumber"
        case autonomousSystemOrganization = "autonomousSystemOrganization"
        case connectionType = "connectionType"
        case connectionUsageType = "connectionUsageType"
        case connectionOrganization = "connectionOrganization"
        case isp = "isp"
    }

    /// Session ID.
    public let id: String
    /// Session creation date in ISO 8601 format.
    public let createdAt: String
    /// Session update date in ISO 8601 format.
    public let updatedAt: String
    /// User ID.
    public let userId: String
    /// Name of the user the session belongs to. Lets a client label the account, for example in an account switcher.
    public let userName: String
    /// Session expiration date in ISO 8601 format.
    public let expire: String
    /// Session Provider.
    public let provider: String
    /// Session Provider User ID.
    public let providerUid: String
    /// Session Provider Access Token.
    public let providerAccessToken: String
    /// The date of when the access token expires in ISO 8601 format.
    public let providerAccessTokenExpiry: String
    /// Session Provider Refresh Token.
    public let providerRefreshToken: String
    /// IP in use when the session was created.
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
    /// Client engine name.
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
    /// Returns true if this the current user session.
    public let current: Bool
    /// Returns a list of active session factors.
    public let factors: [String]
    /// Secret used to authenticate the user. Only included if the request was made with an API key
    public let secret: String
    /// Most recent date in ISO 8601 format when the session successfully passed MFA challenge.
    public let mfaUpdatedAt: String
    /// City
    public let city: String?
    /// Name of timezone
    public let timeZone: String?
    /// Postal code
    public let postalCode: String?
    /// Latitude
    public let latitude: Double?
    /// Longitude
    public let longitude: Double?
    /// Continent code in [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/List_of_country_codes) two-character format
    public let continentCode: String?
    /// Weather code associated with the session location
    public let weatherCode: String?
    /// Autonomous System Number (ASN) of the session IP
    public let autonomousSystemNumber: String?
    /// Organization that owns the ASN
    public let autonomousSystemOrganization: String?
    /// Connection type of the session IP (e.g. cable, cellular, corporate)
    public let connectionType: String?
    /// User type classification of the session IP (e.g. residential, business, hosting)
    public let connectionUsageType: String?
    /// Registered organization of the session IP
    public let connectionOrganization: String?
    /// Internet service provider of the session IP
    public let isp: String?

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        userId: String,
        userName: String,
        expire: String,
        provider: String,
        providerUid: String,
        providerAccessToken: String,
        providerAccessTokenExpiry: String,
        providerRefreshToken: String,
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
        countryName: String,
        current: Bool,
        factors: [String],
        secret: String,
        mfaUpdatedAt: String,
        city: String?,
        timeZone: String?,
        postalCode: String?,
        latitude: Double?,
        longitude: Double?,
        continentCode: String?,
        weatherCode: String?,
        autonomousSystemNumber: String?,
        autonomousSystemOrganization: String?,
        connectionType: String?,
        connectionUsageType: String?,
        connectionOrganization: String?,
        isp: String?
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.userId = userId
        self.userName = userName
        self.expire = expire
        self.provider = provider
        self.providerUid = providerUid
        self.providerAccessToken = providerAccessToken
        self.providerAccessTokenExpiry = providerAccessTokenExpiry
        self.providerRefreshToken = providerRefreshToken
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
        self.current = current
        self.factors = factors
        self.secret = secret
        self.mfaUpdatedAt = mfaUpdatedAt
        self.city = city
        self.timeZone = timeZone
        self.postalCode = postalCode
        self.latitude = latitude
        self.longitude = longitude
        self.continentCode = continentCode
        self.weatherCode = weatherCode
        self.autonomousSystemNumber = autonomousSystemNumber
        self.autonomousSystemOrganization = autonomousSystemOrganization
        self.connectionType = connectionType
        self.connectionUsageType = connectionUsageType
        self.connectionOrganization = connectionOrganization
        self.isp = isp
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.userId = try container.contains(.userId) ? container.decode(String.self, forKey: .userId) : ""
        self.userName = try container.contains(.userName) ? container.decode(String.self, forKey: .userName) : ""
        self.expire = try container.contains(.expire) ? container.decode(String.self, forKey: .expire) : ""
        self.provider = try container.contains(.provider) ? container.decode(String.self, forKey: .provider) : ""
        self.providerUid = try container.contains(.providerUid) ? container.decode(String.self, forKey: .providerUid) : ""
        self.providerAccessToken = try container.contains(.providerAccessToken) ? container.decode(String.self, forKey: .providerAccessToken) : ""
        self.providerAccessTokenExpiry = try container.contains(.providerAccessTokenExpiry) ? container.decode(String.self, forKey: .providerAccessTokenExpiry) : ""
        self.providerRefreshToken = try container.contains(.providerRefreshToken) ? container.decode(String.self, forKey: .providerRefreshToken) : ""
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
        self.current = try container.contains(.current) ? container.decode(Bool.self, forKey: .current) : false
        self.factors = try container.contains(.factors) ? container.decode([String].self, forKey: .factors) : []
        self.secret = try container.contains(.secret) ? container.decode(String.self, forKey: .secret) : ""
        self.mfaUpdatedAt = try container.contains(.mfaUpdatedAt) ? container.decode(String.self, forKey: .mfaUpdatedAt) : ""
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.timeZone = try container.decodeIfPresent(String.self, forKey: .timeZone)
        self.postalCode = try container.decodeIfPresent(String.self, forKey: .postalCode)
        self.latitude = try container.decodeIfPresent(Double.self, forKey: .latitude)
        self.longitude = try container.decodeIfPresent(Double.self, forKey: .longitude)
        self.continentCode = try container.decodeIfPresent(String.self, forKey: .continentCode)
        self.weatherCode = try container.decodeIfPresent(String.self, forKey: .weatherCode)
        self.autonomousSystemNumber = try container.decodeIfPresent(String.self, forKey: .autonomousSystemNumber)
        self.autonomousSystemOrganization = try container.decodeIfPresent(String.self, forKey: .autonomousSystemOrganization)
        self.connectionType = try container.decodeIfPresent(String.self, forKey: .connectionType)
        self.connectionUsageType = try container.decodeIfPresent(String.self, forKey: .connectionUsageType)
        self.connectionOrganization = try container.decodeIfPresent(String.self, forKey: .connectionOrganization)
        self.isp = try container.decodeIfPresent(String.self, forKey: .isp)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(userId, forKey: .userId)
        try container.encode(userName, forKey: .userName)
        try container.encode(expire, forKey: .expire)
        try container.encode(provider, forKey: .provider)
        try container.encode(providerUid, forKey: .providerUid)
        try container.encode(providerAccessToken, forKey: .providerAccessToken)
        try container.encode(providerAccessTokenExpiry, forKey: .providerAccessTokenExpiry)
        try container.encode(providerRefreshToken, forKey: .providerRefreshToken)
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
        try container.encode(current, forKey: .current)
        try container.encode(factors, forKey: .factors)
        try container.encode(secret, forKey: .secret)
        try container.encode(mfaUpdatedAt, forKey: .mfaUpdatedAt)
        try container.encodeIfPresent(city, forKey: .city)
        try container.encodeIfPresent(timeZone, forKey: .timeZone)
        try container.encodeIfPresent(postalCode, forKey: .postalCode)
        try container.encodeIfPresent(latitude, forKey: .latitude)
        try container.encodeIfPresent(longitude, forKey: .longitude)
        try container.encodeIfPresent(continentCode, forKey: .continentCode)
        try container.encodeIfPresent(weatherCode, forKey: .weatherCode)
        try container.encodeIfPresent(autonomousSystemNumber, forKey: .autonomousSystemNumber)
        try container.encodeIfPresent(autonomousSystemOrganization, forKey: .autonomousSystemOrganization)
        try container.encodeIfPresent(connectionType, forKey: .connectionType)
        try container.encodeIfPresent(connectionUsageType, forKey: .connectionUsageType)
        try container.encodeIfPresent(connectionOrganization, forKey: .connectionOrganization)
        try container.encodeIfPresent(isp, forKey: .isp)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "userId": userId as Any,
            "userName": userName as Any,
            "expire": expire as Any,
            "provider": provider as Any,
            "providerUid": providerUid as Any,
            "providerAccessToken": providerAccessToken as Any,
            "providerAccessTokenExpiry": providerAccessTokenExpiry as Any,
            "providerRefreshToken": providerRefreshToken as Any,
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
            "current": current as Any,
            "factors": factors as Any,
            "secret": secret as Any,
            "mfaUpdatedAt": mfaUpdatedAt as Any,
            "city": city as Any,
            "timeZone": timeZone as Any,
            "postalCode": postalCode as Any,
            "latitude": latitude as Any,
            "longitude": longitude as Any,
            "continentCode": continentCode as Any,
            "weatherCode": weatherCode as Any,
            "autonomousSystemNumber": autonomousSystemNumber as Any,
            "autonomousSystemOrganization": autonomousSystemOrganization as Any,
            "connectionType": connectionType as Any,
            "connectionUsageType": connectionUsageType as Any,
            "connectionOrganization": connectionOrganization as Any,
            "isp": isp as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Session {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "userId": "",
            "userName": "",
            "expire": "",
            "provider": "",
            "providerUid": "",
            "providerAccessToken": "",
            "providerAccessTokenExpiry": "",
            "providerRefreshToken": "",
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
            "current": false,
            "factors": [Any](),
            "secret": "",
            "mfaUpdatedAt": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return Session(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            userId: map["userId"] as! String,
            userName: map["userName"] as! String,
            expire: map["expire"] as! String,
            provider: map["provider"] as! String,
            providerUid: map["providerUid"] as! String,
            providerAccessToken: map["providerAccessToken"] as! String,
            providerAccessTokenExpiry: map["providerAccessTokenExpiry"] as! String,
            providerRefreshToken: map["providerRefreshToken"] as! String,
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
            countryName: map["countryName"] as! String,
            current: map["current"] as! Bool,
            factors: map["factors"] as! [String],
            secret: map["secret"] as! String,
            mfaUpdatedAt: map["mfaUpdatedAt"] as! String,
            city: map["city"] as? String,
            timeZone: map["timeZone"] as? String,
            postalCode: map["postalCode"] as? String,
            latitude: map["latitude"] as? Double,
            longitude: map["longitude"] as? Double,
            continentCode: map["continentCode"] as? String,
            weatherCode: map["weatherCode"] as? String,
            autonomousSystemNumber: map["autonomousSystemNumber"] as? String,
            autonomousSystemOrganization: map["autonomousSystemOrganization"] as? String,
            connectionType: map["connectionType"] as? String,
            connectionUsageType: map["connectionUsageType"] as? String,
            connectionOrganization: map["connectionOrganization"] as? String,
            isp: map["isp"] as? String
        )
    }
}
