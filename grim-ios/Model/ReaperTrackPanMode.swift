///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperTrack` for more info.
///
import Foundation

enum ReaperTrackPanMode: Int {
    case reaper3XBalance = 0
    case stereoBalanceMonoPan = 3
    case stereoPan = 5
    case dualPan = 6
    
    enum ReaperTrackPanModeError: Error {
        case parsingFailed
    }
    
    func serialize() -> String {
        return String(rawValue)
    }
    
    func pretty() -> String {
        switch self {
        case .reaper3XBalance:      return "<3.x>"
        case .stereoBalanceMonoPan: return "<default>"
        case .stereoPan:            return "<stereo_pan>"
        case .dualPan:              return "<dual_pan>"
        }
    }
}

extension ReaperTrackPanMode {
    init(fromString string: String) throws {
        switch string {
        case "0": self = .reaper3XBalance
        case "3": self = .stereoBalanceMonoPan
        case "5": self = .stereoPan
        case "6": self = .dualPan
        default: throw ReaperTrackPanModeError.parsingFailed
        }
    }
}

extension ReaperTrackPanMode {
    static func InitModel() -> ReaperTrackPanMode {
        return ReaperTrackPanMode.stereoBalanceMonoPan
    }
}
