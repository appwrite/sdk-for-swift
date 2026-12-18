import Foundation
import JSONCodable

/// Sandbox
open class Sandbox: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case image = "image"
        case specification = "specification"
        case status = "status"
        case url = "url"
        case timeout = "timeout"
        case idleTimeout = "idleTimeout"
        case stoppedAt = "stoppedAt"
        case storage = "storage"
    }

    /// Sandbox ID.
    public let id: String
    /// Sandbox creation date in ISO 8601 format.
    public let createdAt: String
    /// Sandbox update date in ISO 8601 format.
    public let updatedAt: String
    /// Image the sandbox runs.
    public let image: String
    /// CPU and memory size of the sandbox.
    public let specification: String
    /// Sandbox status. Possible values: creating, ready, failed, stopping, stopped, starting, deleting. A stopped sandbox keeps its files and starts again on the next call that uses it.
    public let status: String
    /// URL the sandbox serves its own exec, files and processes API on, for direct access without going through Appwrite. Anyone holding it can run commands in the sandbox, so treat it as a secret. Empty in lists, and until the sandbox is ready.
    public let url: String
    /// Maximum duration of one request to the sandbox URL, in seconds. 0 means no limit.
    public let timeout: Int
    /// Seconds without traffic after which the sandbox is stopped.
    public let idleTimeout: Int
    /// When the sandbox was last stopped, in ISO 8601 format. Empty while it runs.
    public let stoppedAt: String?
    /// Size in bytes of the files the sandbox saved when it last stopped.
    public let storage: Int

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        image: String,
        specification: String,
        status: String,
        url: String,
        timeout: Int,
        idleTimeout: Int,
        stoppedAt: String?,
        storage: Int
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.image = image
        self.specification = specification
        self.status = status
        self.url = url
        self.timeout = timeout
        self.idleTimeout = idleTimeout
        self.stoppedAt = stoppedAt
        self.storage = storage
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.image = try container.contains(.image) ? container.decode(String.self, forKey: .image) : ""
        self.specification = try container.contains(.specification) ? container.decode(String.self, forKey: .specification) : ""
        self.status = try container.contains(.status) ? container.decode(String.self, forKey: .status) : ""
        self.url = try container.contains(.url) ? container.decode(String.self, forKey: .url) : ""
        self.timeout = try container.contains(.timeout) ? container.decode(Int.self, forKey: .timeout) : 0
        self.idleTimeout = try container.contains(.idleTimeout) ? container.decode(Int.self, forKey: .idleTimeout) : 0
        self.stoppedAt = try container.decodeIfPresent(String.self, forKey: .stoppedAt)
        self.storage = try container.contains(.storage) ? container.decode(Int.self, forKey: .storage) : 0
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(image, forKey: .image)
        try container.encode(specification, forKey: .specification)
        try container.encode(status, forKey: .status)
        try container.encode(url, forKey: .url)
        try container.encode(timeout, forKey: .timeout)
        try container.encode(idleTimeout, forKey: .idleTimeout)
        try container.encodeIfPresent(stoppedAt, forKey: .stoppedAt)
        try container.encode(storage, forKey: .storage)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "image": image as Any,
            "specification": specification as Any,
            "status": status as Any,
            "url": url as Any,
            "timeout": timeout as Any,
            "idleTimeout": idleTimeout as Any,
            "stoppedAt": stoppedAt as Any,
            "storage": storage as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Sandbox {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "image": "",
            "specification": "",
            "status": "",
            "url": "",
            "timeout": 0,
            "idleTimeout": 0,
            "storage": 0,
        ]
        let map = defaults.merging(map) { _, new in new }

        return Sandbox(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            image: map["image"] as! String,
            specification: map["specification"] as! String,
            status: map["status"] as! String,
            url: map["url"] as! String,
            timeout: map["timeout"] as! Int,
            idleTimeout: map["idleTimeout"] as! Int,
            stoppedAt: map["stoppedAt"] as? String,
            storage: map["storage"] as! Int
        )
    }
}
