import Foundation
import JSONCodable

/// Function Framework
open class FunctionFramework: Codable {

    enum CodingKeys: String, CodingKey {
        case key = "key"
        case name = "name"
        case runtimes = "runtimes"
        case entrypoint = "entrypoint"
        case installCommand = "installCommand"
    }

    /// Framework key.
    public let key: String
    /// Framework name.
    public let name: String
    /// Runtimes the framework can run on.
    public let runtimes: [String]
    /// Default entrypoint: the file that starts the app.
    public let entrypoint: String
    /// Default build command.
    public let installCommand: String

    init(
        key: String,
        name: String,
        runtimes: [String],
        entrypoint: String,
        installCommand: String
    ) {
        self.key = key
        self.name = name
        self.runtimes = runtimes
        self.entrypoint = entrypoint
        self.installCommand = installCommand
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.key = try container.contains(.key) ? container.decode(String.self, forKey: .key) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.runtimes = try container.contains(.runtimes) ? container.decode([String].self, forKey: .runtimes) : []
        self.entrypoint = try container.contains(.entrypoint) ? container.decode(String.self, forKey: .entrypoint) : ""
        self.installCommand = try container.contains(.installCommand) ? container.decode(String.self, forKey: .installCommand) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(key, forKey: .key)
        try container.encode(name, forKey: .name)
        try container.encode(runtimes, forKey: .runtimes)
        try container.encode(entrypoint, forKey: .entrypoint)
        try container.encode(installCommand, forKey: .installCommand)
    }

    public func toMap() -> [String: Any] {
        return [
            "key": key as Any,
            "name": name as Any,
            "runtimes": runtimes as Any,
            "entrypoint": entrypoint as Any,
            "installCommand": installCommand as Any,
        ]
    }

    public static func from(map: [String: Any]) -> FunctionFramework {
        let defaults: [String: Any] = [
            "key": "",
            "name": "",
            "runtimes": [Any](),
            "entrypoint": "",
            "installCommand": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return FunctionFramework(
            key: map["key"] as! String,
            name: map["name"] as! String,
            runtimes: map["runtimes"] as! [String],
            entrypoint: map["entrypoint"] as! String,
            installCommand: map["installCommand"] as! String
        )
    }
}
