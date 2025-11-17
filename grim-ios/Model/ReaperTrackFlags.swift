///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperTrack` for more info.
///
/// **Reaper Docs**
///
/// * trackflags includes various bits:
/// * 1: folder
/// * 2: selected
/// * 4: has FX
/// * 8: muted
/// * 16: soloed (32: solo-in-place)
/// * 64: record armed
/// * 128: record monitoring on
/// * 256: record monitoring auto
/// * 512: TCP visibility
/// * 1024: MCP visibility
/// * volume is track volume, where 0 is -inf, 1 is +0dB, etc.
/// * pan is -1..1, where -1 is full left, 0 is centered, 1 is full right
/// * last_meter_peak and last_meter_pos are integers that are dB*10, so -100 would be -10dB.
/// * color is in the form of 0xaarrggbb, nonzero if a custom color set
///
import Foundation

struct ReaperTrackFlags: OptionSet {
    static let folder                   = ReaperTrackFlags(rawValue: 1 << 0)
    static let selected                 = ReaperTrackFlags(rawValue: 1 << 1)
    static let hasFX                    = ReaperTrackFlags(rawValue: 1 << 2)
    static let muted                    = ReaperTrackFlags(rawValue: 1 << 3)
    static let solo                     = ReaperTrackFlags(rawValue: 1 << 4)
    static let soloInPlace              = ReaperTrackFlags(rawValue: 1 << 5)
    static let recordArmed              = ReaperTrackFlags(rawValue: 1 << 6)
    static let recordMonitoringOn       = ReaperTrackFlags(rawValue: 1 << 7)
    static let recordMonitoringAuto     = ReaperTrackFlags(rawValue: 1 << 8)
    static let TCPVisibility            = ReaperTrackFlags(rawValue: 1 << 9)
    static let MCPVisibility            = ReaperTrackFlags(rawValue: 1 << 10)
    
    let rawValue: Int
    
    func serialize() -> String {
        return String(rawValue)
    }
    
    func pretty() -> String {
        let startCharacter  = "["
        let endCharacter    = "]"
        
        var prettyString = startCharacter
        
        prettyString += (self.contains(.folder))                ? "1" : "0"
        prettyString += (self.contains(.selected))              ? "1" : "0"
        prettyString += (self.contains(.hasFX))                 ? "1" : "0"
        prettyString += (self.contains(.muted))                 ? "1" : "0"
        prettyString += (self.contains(.solo))                  ? "1" : "0"
        prettyString += (self.contains(.soloInPlace))           ? "1" : "0"
        prettyString += (self.contains(.recordArmed))           ? "1" : "0"
        prettyString += (self.contains(.recordMonitoringOn))    ? "1" : "0"
        prettyString += (self.contains(.recordMonitoringAuto))  ? "1" : "0"
        prettyString += (self.contains(.TCPVisibility))         ? "1" : "0"
        prettyString += (self.contains(.MCPVisibility))         ? "1" : "0"
        
        prettyString += endCharacter
        
        return prettyString
    }
}

extension ReaperTrackFlags {
    static func InitModel() -> ReaperTrackFlags {
        return ReaperTrackFlags(rawValue: 0)
    }
}
