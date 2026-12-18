import Foundation
import JSONCodable

/// Sandbox port
open class SandboxPort: Codable {

    enum CodingKeys: String, CodingKey {
        case port = "port"
        case listening = "listening"
        case exposed = "exposed"
        case url = "url"
    }

    /// TCP port in the sandbox.
    public let port: Int
    /// Whether something in the sandbox listens on the port, such as a dev server. Reported when ports are listed; false when a port is exposed.
    public let listening: Bool
    /// Whether the port is reachable from the internet at its URL.
    public let exposed: Bool
    /// Public URL of an exposed port. Anyone with it can open the port, and only this port: it never grants access to commands in the sandbox. Empty when the port is not exposed.
    public let url: String

    init(
        port: Int,
        listening: Bool,
        exposed: Bool,
        url: String
    ) {
        self.port = port
        self.listening = listening
        self.exposed = exposed
        self.url = url
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.port = try container.contains(.port) ? container.decode(Int.self, forKey: .port) : 0
        self.listening = try container.contains(.listening) ? container.decode(Bool.self, forKey: .listening) : false
        self.exposed = try container.contains(.exposed) ? container.decode(Bool.self, forKey: .exposed) : false
        self.url = try container.contains(.url) ? container.decode(String.self, forKey: .url) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(port, forKey: .port)
        try container.encode(listening, forKey: .listening)
        try container.encode(exposed, forKey: .exposed)
        try container.encode(url, forKey: .url)
    }

    public func toMap() -> [String: Any] {
        return [
            "port": port as Any,
            "listening": listening as Any,
            "exposed": exposed as Any,
            "url": url as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxPort {
        let defaults: [String: Any] = [
            "port": 0,
            "listening": false,
            "exposed": false,
            "url": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxPort(
            port: map["port"] as! Int,
            listening: map["listening"] as! Bool,
            exposed: map["exposed"] as! Bool,
            url: map["url"] as! String
        )
    }
}
