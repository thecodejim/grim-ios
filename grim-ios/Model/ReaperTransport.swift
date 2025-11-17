///
/// Model for Reaper endpoint: http://host:port/_/TRANSPORT
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperPlaystate`
/// - SeeAlso: `ReaperUpdate`
///
/// **Reaper Docs**
///
/// `TRANSPORT \t playstate \t position_seconds \t isRepeatOn \t position_string \t position_string_beats`
///
/// `playstate is 0 for stopped, 1 for playing, 2 for paused, 5 for recording, and 6 for record paused`
///
/// `isRepeatOn will be nonzero if repeat is enabled`
///
/// `position_string is always in the project timeline format (time, beats, etc), position_string_beats is always in measures.beats.hundredths format`
///
import Foundation

struct ReaperTransport: ReaperModel {
    enum ParsingFailedError: Error {
        case unexpectedTokenCount
        case positionSeconds
        case isRepeatOn
        case positionString
        case positionStringBeats
    }
    
    let playstate: ReaperPlaystate
    let positionSeconds: Float
    let isRepeatOn: Bool
    let positionString: String
    let positionStringBeats: String
    
    func serialize() -> String {
        let tag = ReaperTransport.Tag
        let delimiter = ReaperTransport.Delimiter
        
        let playstateString = String(playstate.rawValue)
        let positionSecondsString = String(positionSeconds)
        let isReapeatOnString = isRepeatOn ? "1" : "0"
        let positionStringString = positionString
        let positionStringBeatsString = positionStringBeats
        
        return
            tag + delimiter + playstateString + delimiter +
            positionSecondsString + delimiter + isReapeatOnString + delimiter +
            positionStringString + delimiter + positionStringBeatsString
    }
    
    func pretty() -> String {
        let newLine = ReaperTransport.NewLine
        let pad = ReaperTransport.PadChar
        
        let playstateHeading = "Playstate".padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionHeading = "Position".padding(toLength: 8, withPad: pad, startingAt: 0)
        let repeatHeading = "Repeat".padding(toLength: 6, withPad: pad, startingAt: 0)
        let positionStringHeading = "PosString".padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionBeatsHeading = "BeatsString".padding(toLength: 12, withPad: pad, startingAt: 0)
        
        var headingString = String(format:"%@ %@ %@ %@ %@", playstateHeading, positionHeading, repeatHeading, positionStringHeading, positionBeatsHeading)
        
        headingString += newLine
        
        let playstateString = playstate.pretty().padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionSecondsString = String(positionSeconds).padding(toLength: 8, withPad: pad, startingAt: 0)
        let repeatString = isRepeatOn ? "On" : "Off"
        let isReapeatOnString = repeatString.padding(toLength: 6, withPad: pad, startingAt: 0)
        let positionStringString = positionString.padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionStringBeatsString = positionStringBeats.padding(toLength: 12, withPad: pad, startingAt: 0)
        
        let bodyString = String(format:"%@ %@ %@ %@ %@", playstateString, positionSecondsString, isReapeatOnString, positionStringString, positionStringBeatsString)
        
        return headingString + bodyString + newLine
    }
}

extension ReaperTransport {
    init(from line: String) throws {
        let delimiter = ReaperTransport.Delimiter
        let expectedTokenCount = ReaperTransport.TokenCount
        
        let transportTokens = line.components(separatedBy: delimiter);
        
        guard transportTokens.count == expectedTokenCount else {
            throw ReaperTransport.ParsingFailedError.unexpectedTokenCount
        }
        
        let newPlayState = try ReaperPlaystate(from: transportTokens[1])
        
        guard let newPositionSeconds = Float(transportTokens[2]) else {
            throw ReaperTransport.ParsingFailedError.positionSeconds
        }
        
        let newIsRepeatOnString = transportTokens[3]
        
        guard newIsRepeatOnString == "0" || newIsRepeatOnString == "1" else {
            throw ReaperTransport.ParsingFailedError.isRepeatOn
        }
        
        let newPositionString = transportTokens[4]
        
        guard newPositionString.isEmpty == false else {
            throw ReaperTransport.ParsingFailedError.positionString
        }
        
        let newPositionStringBeats = transportTokens[5]
        
        guard newPositionStringBeats.isEmpty == false else {
            throw ReaperTransport.ParsingFailedError.positionStringBeats
        }
        
        playstate = newPlayState
        positionSeconds = newPositionSeconds
        isRepeatOn = newIsRepeatOnString == "0" ? false : true
        positionString = newPositionString
        positionStringBeats = newPositionStringBeats
    }
}

extension ReaperTransport {
    static func InitModel() -> ReaperTransport {
        let tag = ReaperTransport.Tag
        let delimiter = ReaperTransport.Delimiter
        
        let initPlaystate = "0"
        let initPositionSeconds = "0.000000"
        let initIsRepeatOn = "0"
        let initPositionString = "0.0.00"
        let initPositionStringBeats = "0.0.00"

        let initString =
            tag + delimiter + initPlaystate + delimiter +
            initPositionSeconds + delimiter + initIsRepeatOn + delimiter +
            initPositionString + delimiter + initPositionStringBeats

        return try! ReaperTransport(from: initString)
    }
}

fileprivate extension ReaperTransport {
    private static let Tag = "TRANSPORT"
    private static let Delimiter = "\t"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let TokenCount = 6
}
