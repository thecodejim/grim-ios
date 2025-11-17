///
/// Model for Reaper endpoint: http://host:port/_/BEATPOS
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperPlaystate`
/// - SeeAlso: `ReaperUpdate`
///
/// **Reaper Docs**
/// 
/// `BEATPOS \t playstate \t position_seconds \t full_beat_position \t measure_cnt \t beats_in_measure \t ts_numerator \t ts_denominator`
///
import Foundation

struct ReaperBeatPos: ReaperModel {
    enum ParsingFailedError: Error {
        case unexpectedTokenCount
        case positionSeconds
        case fullBeatPosition
        case measureCount
        case beatsInMeasure
        case timeSignatureNumerator
        case timeSignatureDenominator
    }
    
    let playstate: ReaperPlaystate
    let positionSeconds: Double
    let fullBeatPosition: Double
    let measureCount: Int
    let beatsInMeasure: Double
    let timeSignatureNumerator: Int
    let timeSignatureDenominator: Int
    
    func serialize() -> String {
        let tag = ReaperBeatPos.Tag
        let delimiter = ReaperBeatPos.Delimiter
        
        let playstateString = playstate.serialize()
        let positionSecondsString = String(positionSeconds)
        let fullBeatPositionString = String(fullBeatPosition)
        let measureCountString = String(measureCount)
        let beatsInMeasureString = String(beatsInMeasure)
        let timeSignatureNumeratorString = String(timeSignatureNumerator)
        let timeSignatureDenominatorString = String(timeSignatureDenominator)
        
        return
            tag + delimiter + playstateString + delimiter +
            positionSecondsString + delimiter + fullBeatPositionString + delimiter +
            measureCountString + delimiter + beatsInMeasureString + delimiter +
            timeSignatureNumeratorString + delimiter + timeSignatureDenominatorString
    }
    
    func pretty() -> String {
        let newLine = ReaperBeatPos.NewLine
        let pad = ReaperBeatPos.PadChar
        
        let playstateHeading = "Playstate".padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionHeading = "Position".padding(toLength: 20, withPad: pad, startingAt: 0)
        let fullBeatPositionHeading = "BeatPos".padding(toLength: 20, withPad: pad, startingAt: 0)
        let measureCountHeading = "Measures".padding(toLength: 8, withPad: pad, startingAt: 0)
        let beatsInMeasureHeading = "BeatsMeasure".padding(toLength: 20, withPad: pad, startingAt: 0)
        let timeSignatureNumeratorHeading = "TSN".padding(toLength: 3, withPad: pad, startingAt: 0)
        let timeSignatureDenominatorHeading = "TSD".padding(toLength: 3, withPad: pad, startingAt: 0)
        
        var headingString = String(format:"%@ %@ %@ %@ %@ %@ %@", playstateHeading, positionHeading, fullBeatPositionHeading, measureCountHeading, beatsInMeasureHeading, timeSignatureNumeratorHeading, timeSignatureDenominatorHeading)
        
        headingString += newLine
        
        let playstateString = playstate.pretty().padding(toLength: 12, withPad: pad, startingAt: 0)
        let positionSecondsString = String(positionSeconds).padding(toLength: 20, withPad: pad, startingAt: 0)
        let fullBeatPositionString = String(fullBeatPosition).padding(toLength: 20, withPad: pad, startingAt: 0)
        let measureCountString = String(measureCount).padding(toLength: 8, withPad: pad, startingAt: 0)
        let beatsInMeasureString = String(beatsInMeasure).padding(toLength: 20, withPad: pad, startingAt: 0)
        let timeSignatureNumeratorString = String(timeSignatureNumerator).padding(toLength: 3, withPad: pad, startingAt: 0)
        let timeSignatureDenominatorString = String(timeSignatureDenominator).padding(toLength: 3, withPad: pad, startingAt: 0)
        
        let bodyString = String(format:"%@ %@ %@ %@ %@ %@ %@", playstateString, positionSecondsString, fullBeatPositionString, measureCountString, beatsInMeasureString, timeSignatureNumeratorString, timeSignatureDenominatorString)
        
        return headingString + bodyString + newLine
    }
}

extension ReaperBeatPos {
    init(from line: String) throws {
        let delimiter = ReaperBeatPos.Delimiter
        let expectedTokenCount = ReaperBeatPos.TokenCount
        
        let beatPosTokens = line.components(separatedBy: delimiter);
        
        guard beatPosTokens.count == expectedTokenCount else {
            throw ReaperBeatPos.ParsingFailedError.unexpectedTokenCount
        }
        
        let newPlayState = try ReaperPlaystate(from: beatPosTokens[1])
        
        guard let newPositionSeconds = Double(beatPosTokens[2]) else {
            throw ReaperBeatPos.ParsingFailedError.positionSeconds
        }
        
        guard let newFullBeatPosition = Double(beatPosTokens[3]) else {
            throw ReaperBeatPos.ParsingFailedError.fullBeatPosition
        }
        
        guard let newMeasureCount = Int(beatPosTokens[4]) else {
            throw ReaperBeatPos.ParsingFailedError.measureCount
        }
        
        guard let newBeatsInMeasure = Double(beatPosTokens[5]) else {
            throw ReaperBeatPos.ParsingFailedError.beatsInMeasure
        }
        
        guard let newTimeSignatureNumerator = Int(beatPosTokens[6]) else {
            throw ReaperBeatPos.ParsingFailedError.timeSignatureNumerator
        }
        
        guard let newTimeSignatureDenominator = Int(beatPosTokens[7]) else {
            throw ReaperBeatPos.ParsingFailedError.timeSignatureDenominator
        }
        
        playstate = newPlayState
        positionSeconds = newPositionSeconds
        fullBeatPosition = newFullBeatPosition
        measureCount = newMeasureCount
        beatsInMeasure = newBeatsInMeasure
        timeSignatureNumerator = newTimeSignatureNumerator
        timeSignatureDenominator = newTimeSignatureDenominator
    }
}

extension ReaperBeatPos {
    static func InitModel() -> ReaperBeatPos {
        let tag = ReaperBeatPos.Tag
        let delimiter = ReaperBeatPos.Delimiter
        
        let initPlaystate = "0"
        let initPositionSeconds = "0.000000000000000"
        let initFullBeatPosition = "0.000000000000000"
        let initMeasureCount = "0"
        let initBeatsInMeasure = "0.000000000000000"
        let initTimeSignatureNumerator = "0"
        let initTimeSignatureDenominator = "0"

        let initString =
            tag + delimiter + initPlaystate + delimiter +
            initPositionSeconds + delimiter + initFullBeatPosition + delimiter +
            initMeasureCount + delimiter + initBeatsInMeasure + delimiter +
            initTimeSignatureNumerator + delimiter + initTimeSignatureDenominator

        return try! ReaperBeatPos(from: initString)
    }
}

fileprivate extension ReaperBeatPos {
    private static let Tag = "BEATPOS"
    private static let Delimiter = "\t"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let TokenCount = 8
}
