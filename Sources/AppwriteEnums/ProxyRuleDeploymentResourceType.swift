import Foundation

public enum ProxyRuleDeploymentResourceType: String, Codable, CustomStringConvertible {
    case function = "function"
    case site = "site"
    case dedicatedDatabase = "dedicatedDatabase"
    case sandbox = "sandbox"

    public var description: String {
        return rawValue
    }
}
