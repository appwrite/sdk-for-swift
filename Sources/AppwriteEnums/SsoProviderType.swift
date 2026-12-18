import Foundation

public enum SsoProviderType: String, Codable, CustomStringConvertible {
    case oidc = "oidc"

    public var description: String {
        return rawValue
    }
}
