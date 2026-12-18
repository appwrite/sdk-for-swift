import Foundation
import JSONCodable

/// Sandbox process output
open class SandboxProcessOutput: Codable {

    enum CodingKeys: String, CodingKey {
        case data = "data"
        case offset = "offset"
        case nextOffset = "nextOffset"
        case running = "running"
        case exitCode = "exitCode"
    }

    /// Output written since `offset`, stdout and stderr in the order written. For a terminal, the raw screen output including escape sequences.
    public let data: String
    /// Byte offset `data` starts at. Later than the offset asked for when that output is no longer kept: a sandbox keeps the last 1 MiB of each process&#039;s output.
    public let offset: Int
    /// Byte offset to read from next.
    public let nextOffset: Int
    /// Whether the process is still running. Once false and `data` is empty, all output has been read.
    public let running: Bool
    /// Exit code once the process has exited. Null while it runs.
    public let exitCode: Int?

    init(
        data: String,
        offset: Int,
        nextOffset: Int,
        running: Bool,
        exitCode: Int?
    ) {
        self.data = data
        self.offset = offset
        self.nextOffset = nextOffset
        self.running = running
        self.exitCode = exitCode
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.data = try container.contains(.data) ? container.decode(String.self, forKey: .data) : ""
        self.offset = try container.contains(.offset) ? container.decode(Int.self, forKey: .offset) : 0
        self.nextOffset = try container.contains(.nextOffset) ? container.decode(Int.self, forKey: .nextOffset) : 0
        self.running = try container.contains(.running) ? container.decode(Bool.self, forKey: .running) : false
        self.exitCode = try container.decodeIfPresent(Int.self, forKey: .exitCode)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(data, forKey: .data)
        try container.encode(offset, forKey: .offset)
        try container.encode(nextOffset, forKey: .nextOffset)
        try container.encode(running, forKey: .running)
        try container.encodeIfPresent(exitCode, forKey: .exitCode)
    }

    public func toMap() -> [String: Any] {
        return [
            "data": data as Any,
            "offset": offset as Any,
            "nextOffset": nextOffset as Any,
            "running": running as Any,
            "exitCode": exitCode as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxProcessOutput {
        let defaults: [String: Any] = [
            "data": "",
            "offset": 0,
            "nextOffset": 0,
            "running": false,
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxProcessOutput(
            data: map["data"] as! String,
            offset: map["offset"] as! Int,
            nextOffset: map["nextOffset"] as! Int,
            running: map["running"] as! Bool,
            exitCode: map["exitCode"] as? Int
        )
    }
}
