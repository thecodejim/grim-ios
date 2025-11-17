///
/// Model for Reaper endpoint: http://host:port/_/TRACK
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperTrackList` for more info.
/// - SeeAlso: `ReaperTrackFlags` for more info.
/// - SeeAlso: `ReaperTrackPanMode` for more info.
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

struct ReaperTrack: ReaperModel {
    enum ReaperTrackError: Error {
        case parsingFailed
    }
    
    static func VolumeFor(_ unitIntervalValue: Float) -> Float {
        return pow(unitIntervalValue, VolumeUnitIntervalValueExponent) * VolumeScale
    }
    
    static func UnitIntervalValueFor(_ volume: Float) -> Float {
        return pow(volume, OneOverFour) / FourRaisedToOneOverFour
    }
    
    static let VolumeInit = 1.0
    static let PanInit = 0.0
    static let WidthInit = 0.0
    
    let trackNumber: Int
    let trackName: String
    let trackFlags: ReaperTrackFlags
    let volume: Float
    let pan: Float
    let lastMeterPeak: Int
    let lastMeterPos: Int
    let widthPan2: Float
    let panMode: ReaperTrackPanMode
    let sendCount: Int
    let receiveCount: Int
    let hardwareOutCount: Int
    let color: Int
    
    func serialize() -> String {
        let tag = ReaperTrack.Tag
        let delimiter = ReaperTrack.Delimiter
        
        let trackNumberString = String(trackNumber)
        let trackNameString = trackName
        let trackFlagsString = String(trackFlags.rawValue)
        let volumeString = String(volume)
        let panString = String(pan)
        let lastMeterPeakString = String(lastMeterPeak)
        let lastMeterPosString = String(lastMeterPos)
        let widthPan2String = String(widthPan2)
        let panModeString = String(panMode.rawValue)
        let sendCountString = String(sendCount)
        let receiveCountString = String(receiveCount)
        let hardwareOutCountString = String(hardwareOutCount)
        let colorString = String(color)
        
        return
            tag + delimiter + trackNumberString + delimiter +
            trackNameString + delimiter + trackFlagsString + delimiter +
            volumeString + delimiter + panString + delimiter +
            lastMeterPeakString + delimiter + lastMeterPosString + delimiter +
            widthPan2String + delimiter + panModeString + delimiter +
            sendCountString + delimiter + receiveCountString + delimiter +
            hardwareOutCountString + delimiter + colorString
    }
    
    func pretty() -> String {
        let pad = ReaperTrack.PadChar
        
        let trackNumberString = String(trackNumber).padding(toLength: 4, withPad: pad, startingAt: 0)
        let trackNameToUse = trackName.isEmpty ? "(none)" : trackName
        let trackNameString = trackNameToUse.padding(toLength: 15, withPad: pad, startingAt: 0)
        let trackFlagsString = trackFlags.pretty().padding(toLength: 16, withPad: pad, startingAt: 0)
        let volumeString = String(volume).padding(toLength: 10, withPad: pad, startingAt: 0)
        let panString = String(pan).padding(toLength: 10, withPad: pad, startingAt: 0)
        let lastMeterPeakString = String(lastMeterPeak).padding(toLength: 6, withPad: pad, startingAt: 0)
        let lastMeterPosString = String(lastMeterPos).padding(toLength: 6, withPad: pad, startingAt: 0)
        let widthPan2String = String(widthPan2).padding(toLength: 10, withPad: pad, startingAt: 0)
        let panModeString = panMode.pretty().padding(toLength: 12, withPad: pad, startingAt: 0)
        let sendCountString = String(sendCount).padding(toLength: 4, withPad: pad, startingAt: 0)
        let receiveCountString = String(receiveCount).padding(toLength: 4, withPad: pad, startingAt: 0)
        let hardwareOutCountString = String(hardwareOutCount).padding(toLength: 4, withPad: pad, startingAt: 0)
        let colorToUse = (color == 0) ? "(none)" : String(format:"%02X", color)
        let colorString = colorToUse.padding(toLength: 10, withPad: pad, startingAt: 0)
        
        return String(format:"%@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@ %@", trackNumberString, trackNameString, trackFlagsString, volumeString, panString, lastMeterPeakString, lastMeterPosString, widthPan2String, panModeString, sendCountString, receiveCountString, hardwareOutCountString, colorString)
    }
}

extension ReaperTrack {
    init(from line: String) throws {
        let delimiter = ReaperTrack.Delimiter
        let expectedTokenCount = ReaperTrack.TokenCount
        let parsingFailedError = ReaperTrackError.parsingFailed
        
        let trackTokens = line.components(separatedBy: delimiter);
        
        guard trackTokens.count == expectedTokenCount else {
            throw parsingFailedError
        }
        
        guard let newTrackNumber = Int(trackTokens[1]) else {
            throw parsingFailedError
        }
        
        let newTrackName = trackTokens[2]
        
        guard let newTrackFlags = Int(trackTokens[3]) else {
            throw parsingFailedError
        }
        
        guard let newVolume = Float(trackTokens[4]) else {
            throw parsingFailedError
        }
        
        guard let newPan = Float(trackTokens[5]) else {
            throw parsingFailedError
        }
        
        guard let newLastMeterPeak = Int(trackTokens[6]) else {
            throw parsingFailedError
        }
        
        guard let newLastMeterPos = Int(trackTokens[7]) else {
            throw parsingFailedError
        }
        
        guard let newWidthPan2 = Float(trackTokens[8]) else {
            throw parsingFailedError
        }
        
        let newPanMode = try ReaperTrackPanMode(fromString: trackTokens[9])
        
        guard let newSendCount = Int(trackTokens[10]) else {
            throw parsingFailedError
        }
        
        guard let newReceiveCount = Int(trackTokens[11]) else {
            throw parsingFailedError
        }
        
        guard let newHardwareOutCount = Int(trackTokens[12]) else {
            throw parsingFailedError
        }
        
        guard let newColor = Int(trackTokens[13]) else {
            throw parsingFailedError
        }
        
        trackNumber = newTrackNumber
        trackName = newTrackName
        trackFlags = ReaperTrackFlags(rawValue: newTrackFlags)
        volume = newVolume
        pan = newPan
        lastMeterPeak = newLastMeterPeak
        lastMeterPos = newLastMeterPos
        widthPan2 = newWidthPan2
        panMode = newPanMode
        sendCount = newSendCount
        receiveCount = newReceiveCount
        hardwareOutCount = newHardwareOutCount
        color = newColor
    }
}

extension ReaperTrack {
    static func InitModel() -> ReaperTrack {
        let tag = ReaperTrack.Tag
        let delimiter = ReaperTrack.Delimiter
        
        let trackNumber = "0"
        let trackName = "MASTER"
        let trackFlags = ReaperTrackFlags.InitModel().serialize()
        let volume = "1.000000"
        let pan = "0.000000"
        let lastMeterPeak = "-1500"
        let lastMeterPos = "-1500"
        let widthPan2 = "1.000000"
        let panMode = ReaperTrackPanMode.InitModel().serialize()
        let sendCount = "0"
        let receiveCount = "0"
        let hardwareOutCount = "1"
        let color = "0"

        let initString =
            tag + delimiter + trackNumber + delimiter +
            trackName + delimiter + trackFlags + delimiter +
            volume + delimiter + pan + delimiter +
            lastMeterPeak + delimiter + lastMeterPos + delimiter +
            widthPan2 + delimiter + panMode + delimiter +
            sendCount + delimiter + receiveCount + delimiter +
            hardwareOutCount + delimiter + color

        return try! ReaperTrack(from: initString)
    }
}

fileprivate extension ReaperTrack {
    private static let Tag = "TRACK"
    private static let Delimiter = "\t"
    private static let PadChar = " "
    
    private static let VolumeUnitIntervalValueExponent = Float(4.0)
    private static let VolumeScale = Float(4.0)
    
    private static let OneOverFour = Float(1.0)/Float(4.0)
    private static let FourRaisedToOneOverFour = pow(4.0, OneOverFour)
    
    private static let TokenCount = 14
}
