///
/// Represents the playstate of Reaper.
///
/// - SeeAlso: `ReaperBeatPos`
/// - SeeAlso: `ReaperTransport`
///
/// **Reaper Docs**
///
/// `playstate is 0 for stopped, 1 for playing, 2 for paused, 5 for recording, and 6 for record paused`
///
import Foundation

enum ReaperPlaystate: Int {
    case stopped            = 0
    case playing            = 1
    case paused             = 2
    case recording          = 5
    case recordingPaused    = 6
    
    enum ParsingFailedError: Error {
        case unexpectedValue(_: String)
    }
    
    func serialize() -> String {
        return String(rawValue)
    }
    
    func pretty() -> String {
        switch self {
        case .stopped:          return "<stopped>"
        case .playing:          return "<playing>"
        case .paused:           return "<paused>"
        case .recording:        return "<rec>"
        case .recordingPaused:  return "<rec_paused>"
        }
    }
}

extension ReaperPlaystate {
    init(from string: String) throws {
        switch string {
        case "0": self = .stopped
        case "1": self = .playing
        case "2": self = .paused
        case "5": self = .recording
        case "6": self = .recordingPaused
        default: throw ReaperPlaystate.ParsingFailedError.unexpectedValue(string)
        }
    }
}
