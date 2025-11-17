///
/// Model for Reaper endpoint: http://host:port/_/TRACK
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperTrack` for more info.
/// - SeeAlso: `ReaperTrackFlags` for more info.
/// - SeeAlso: `ReaperTrackPanMode` for more info.
/// - SeeAlso: `ReaperUpdate`
/// - SeeAlso: `UIColor+ReaperHexString`
///
/// **Reaper Docs**
///
/// `TRACK \t tracknumber \t trackname \t trackflags \t volume \t pan \t last_meter_peak \t last_meter_pos \t width/pan2 \t panmode \t sendcnt \t recvcnt \t hwoutcnt \t color`
///
/// * tracknumber is 0 for master, 1 for first track, etc.
/// * trackname is the name of the track, or MASTER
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

struct ReaperTrackList: ReaperModel {
    enum ReaperTrackListError: Error {
        case parsingFailed
    }
    
    let tracks: [ReaperTrack]
    
    func serialize() -> String {
        let newLine = ReaperTrackList.NewLine
        
        let lastIndex = tracks.count - 1
        
        let reaperTrackListString = tracks.enumerated().reduce("") { trackListString, trackTuple in
            let index = trackTuple.0
            let track = trackTuple.1
            
            var trackString = track.serialize()
            
            if index != lastIndex {
                trackString += newLine
            }
            
            return trackListString + trackString
        }
        
        return reaperTrackListString
    }
    
    func pretty() -> String {
        let newLine = ReaperTrackList.NewLine
        let pad = ReaperTrackList.PadChar
        
        let trackNumberHeading = "Num".padding(toLength: 4, withPad: pad, startingAt: 0)
        let trackNameHeading = "Name".padding(toLength: 15, withPad: pad, startingAt: 0)
        let trackFlagsHeading = "Flags".padding(toLength: 16, withPad: pad, startingAt: 0)
        let volumeHeading = "Vol".padding(toLength: 10, withPad: pad, startingAt: 0)
        let panHeading = "Pan".padding(toLength: 10, withPad: pad, startingAt: 0)
        let lastMeterPeakHeading = "Peak".padding(toLength: 6, withPad: pad, startingAt: 0)
        let lastMeterPosHeading = "Pos".padding(toLength: 6, withPad: pad, startingAt: 0)
        let widthPan2Heading = "Width".padding(toLength: 10, withPad: pad, startingAt: 0)
        let panModeHeading = "Pan Mode".padding(toLength: 12, withPad: pad, startingAt: 0)
        let sendCountPosHeading = "Sends".padding(toLength: 4, withPad: pad, startingAt: 0)
        let receiveCountHeading = "Recvs".padding(toLength: 4, withPad: pad, startingAt: 0)
        let hardwareOutCountHeading = "HWO".padding(toLength: 4, withPad: pad, startingAt: 0)
        let colorHeading = "Color".padding(toLength: 10, withPad: pad, startingAt: 0)
        
        let startString = String(format:"%@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@", trackNumberHeading, trackNameHeading, trackFlagsHeading, volumeHeading, panHeading, lastMeterPeakHeading, lastMeterPosHeading, widthPan2Heading, panModeHeading, sendCountPosHeading, receiveCountHeading, hardwareOutCountHeading, colorHeading, newLine)
        
        let reaperTrackListString = tracks.reduce(startString) { reapertrackList, track in
            return reapertrackList + track.pretty() + newLine
        }
        
        return reaperTrackListString
    }
}

extension ReaperTrackList {
    init(from lines: [String]) throws {
        guard lines.count >= ReaperTrackList.MinimumLineCount else {
            throw ReaperTrackListError.parsingFailed
        }
        
        tracks = lines.compactMap { line in
            try? ReaperTrack(from: line)
        }
    }
}

extension ReaperTrackList {
    static func InitModel() -> ReaperTrackList {
        return try! ReaperTrackList(from: [ReaperTrack.InitModel().serialize()])
    }
}

fileprivate extension ReaperTrackList {
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let MinimumLineCount = 1
}
