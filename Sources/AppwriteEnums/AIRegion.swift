import Foundation

public enum AIRegion: String, Codable, CustomStringConvertible {
    case eu = "eu"
    case us = "us"
    case uk = "uk"
    case ca = "ca"
    case au = "au"
    case jp = "jp"
    case sg = "sg"
    case `in` = "in"

    public var description: String {
        return rawValue
    }
}
