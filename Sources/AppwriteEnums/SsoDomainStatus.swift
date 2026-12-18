import Foundation

public enum SsoDomainStatus: String, Codable, CustomStringConvertible {
    case unverified = "unverified"
    case verified = "verified"

    public var description: String {
        return rawValue
    }
}
