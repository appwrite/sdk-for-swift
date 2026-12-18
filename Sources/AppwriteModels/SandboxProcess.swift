import Foundation
import JSONCodable

/// Sandbox process
open class SandboxProcess: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case command = "command"
        case pty = "pty"
        case running = "running"
        case exitCode = "exitCode"
        case cols = "cols"
        case rows = "rows"
        case startedAt = "startedAt"
        case endedAt = "endedAt"
    }

    /// Process ID, unique within its sandbox.
    public let id: String
    /// Command the process runs. Empty for a terminal running an interactive shell.
    public let command: String
    /// Whether the process runs on a terminal.
    public let pty: Bool
    /// Whether the process is still running.
    public let running: Bool
    /// Exit code once the process has exited, 128 plus the signal number when a signal killed it. Null while it runs.
    public let exitCode: Int?
    /// Terminal width in columns. 0 without a terminal.
    public let cols: Int
    /// Terminal height in rows. 0 without a terminal.
    public let rows: Int
    /// Process start date in ISO 8601 format.
    public let startedAt: String
    /// Process exit date in ISO 8601 format. Null while it runs.
    public let endedAt: String?

    init(
        id: String,
        command: String,
        pty: Bool,
        running: Bool,
        exitCode: Int?,
        cols: Int,
        rows: Int,
        startedAt: String,
        endedAt: String?
    ) {
        self.id = id
        self.command = command
        self.pty = pty
        self.running = running
        self.exitCode = exitCode
        self.cols = cols
        self.rows = rows
        self.startedAt = startedAt
        self.endedAt = endedAt
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.command = try container.contains(.command) ? container.decode(String.self, forKey: .command) : ""
        self.pty = try container.contains(.pty) ? container.decode(Bool.self, forKey: .pty) : false
        self.running = try container.contains(.running) ? container.decode(Bool.self, forKey: .running) : false
        self.exitCode = try container.decodeIfPresent(Int.self, forKey: .exitCode)
        self.cols = try container.contains(.cols) ? container.decode(Int.self, forKey: .cols) : 0
        self.rows = try container.contains(.rows) ? container.decode(Int.self, forKey: .rows) : 0
        self.startedAt = try container.contains(.startedAt) ? container.decode(String.self, forKey: .startedAt) : ""
        self.endedAt = try container.decodeIfPresent(String.self, forKey: .endedAt)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(command, forKey: .command)
        try container.encode(pty, forKey: .pty)
        try container.encode(running, forKey: .running)
        try container.encodeIfPresent(exitCode, forKey: .exitCode)
        try container.encode(cols, forKey: .cols)
        try container.encode(rows, forKey: .rows)
        try container.encode(startedAt, forKey: .startedAt)
        try container.encodeIfPresent(endedAt, forKey: .endedAt)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "command": command as Any,
            "pty": pty as Any,
            "running": running as Any,
            "exitCode": exitCode as Any,
            "cols": cols as Any,
            "rows": rows as Any,
            "startedAt": startedAt as Any,
            "endedAt": endedAt as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxProcess {
        let defaults: [String: Any] = [
            "$id": "",
            "command": "",
            "pty": false,
            "running": false,
            "cols": 0,
            "rows": 0,
            "startedAt": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxProcess(
            id: map["$id"] as! String,
            command: map["command"] as! String,
            pty: map["pty"] as! Bool,
            running: map["running"] as! Bool,
            exitCode: map["exitCode"] as? Int,
            cols: map["cols"] as! Int,
            rows: map["rows"] as! Int,
            startedAt: map["startedAt"] as! String,
            endedAt: map["endedAt"] as? String
        )
    }
}
