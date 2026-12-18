import Foundation

public enum QRTokenStatus: String, Codable, CustomStringConvertible {
    case approved = "approved"
    case rejected = "rejected"

    public var description: String {
        return rawValue
    }
}
