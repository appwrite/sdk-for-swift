import Foundation
import JSONCodable

/// Sandbox execution
open class SandboxExecution: Codable {

    enum CodingKeys: String, CodingKey {
        case exitCode = "exitCode"
        case stdout = "stdout"
        case stderr = "stderr"
        case truncated = "truncated"
        case duration = "duration"
    }

    /// Exit code of the command. 124 when the timeout killed it.
    public let exitCode: Int
    /// Standard output of the command, up to 1 MiB.
    public let stdout: String
    /// Standard error of the command, up to 1 MiB.
    public let stderr: String
    /// Whether stdout or stderr went past 1 MiB and was cut. Write large output to a file, or run the command as a process and read its output.
    public let truncated: Bool
    /// How long the command ran, in seconds.
    public let duration: Double

    init(
        exitCode: Int,
        stdout: String,
        stderr: String,
        truncated: Bool,
        duration: Double
    ) {
        self.exitCode = exitCode
        self.stdout = stdout
        self.stderr = stderr
        self.truncated = truncated
        self.duration = duration
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.exitCode = try container.contains(.exitCode) ? container.decode(Int.self, forKey: .exitCode) : 0
        self.stdout = try container.contains(.stdout) ? container.decode(String.self, forKey: .stdout) : ""
        self.stderr = try container.contains(.stderr) ? container.decode(String.self, forKey: .stderr) : ""
        self.truncated = try container.contains(.truncated) ? container.decode(Bool.self, forKey: .truncated) : false
        self.duration = try container.contains(.duration) ? container.decode(Double.self, forKey: .duration) : 0
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(exitCode, forKey: .exitCode)
        try container.encode(stdout, forKey: .stdout)
        try container.encode(stderr, forKey: .stderr)
        try container.encode(truncated, forKey: .truncated)
        try container.encode(duration, forKey: .duration)
    }

    public func toMap() -> [String: Any] {
        return [
            "exitCode": exitCode as Any,
            "stdout": stdout as Any,
            "stderr": stderr as Any,
            "truncated": truncated as Any,
            "duration": duration as Any,
        ]
    }

    public static func from(map: [String: Any]) -> SandboxExecution {
        let defaults: [String: Any] = [
            "exitCode": 0,
            "stdout": "",
            "stderr": "",
            "truncated": false,
            "duration": 0.0,
        ]
        let map = defaults.merging(map) { _, new in new }

        return SandboxExecution(
            exitCode: map["exitCode"] as! Int,
            stdout: map["stdout"] as! String,
            stderr: map["stderr"] as! String,
            truncated: map["truncated"] as! Bool,
            duration: map["duration"] as! Double
        )
    }
}
