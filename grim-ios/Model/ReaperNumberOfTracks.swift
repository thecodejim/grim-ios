///
/// Model for Reaper endpoint: http://host:port/_/NTRACK
///
/// `InitModel()` will return a model suitable to display as a 'starting' point.
///
/// - SeeAlso: `ReaperUpdate`
///
/// **Reaper Docs**
///
/// `NTRACK \t value`
///
/// `value is 0 (no tracks, just master track) or greater.`
///
import Foundation

struct ReaperNumberOfTracks: ReaperModel {
    enum ReaperNumberOfTracksError: Error {
        case parsingFailed
    }
    
    let trackCount: Int
    
    func serialize() -> String {
        let tag = ReaperNumberOfTracks.Tag
        let delimiter = ReaperNumberOfTracks.Delimiter
        
        let trackCountString = String(trackCount)
        
        return tag + delimiter + trackCountString
    }
    
    func pretty() -> String {
        let newLine = ReaperNumberOfTracks.NewLine
        let pad = ReaperNumberOfTracks.PadChar
        
        let trackCountHeading = "TrackCount".padding(toLength: 12, withPad: pad, startingAt: 0)
        
        var headingString = String(format:"%@", trackCountHeading)
        
        headingString += newLine
        
        let trackCountString = String(trackCount).padding(toLength: 12, withPad: pad, startingAt: 0)
        
        let bodyString = String(format:"%@", trackCountString)
        
        return headingString + bodyString + newLine
    }
}

extension ReaperNumberOfTracks {
    init(from line: String) throws {
        let delimiter = ReaperNumberOfTracks.Delimiter
        let expectedTokenCount = ReaperNumberOfTracks.TokenCount
        let parsingFailedError = ReaperNumberOfTracksError.parsingFailed
        
        let numberOfTracksTokens = line.components(separatedBy: delimiter);
        
        guard numberOfTracksTokens.count == expectedTokenCount else {
            throw parsingFailedError
        }
        
        guard let newNumberOfTracks = Int(numberOfTracksTokens[1]) else {
            throw parsingFailedError
        }
        
        trackCount = newNumberOfTracks
    }
}

extension ReaperNumberOfTracks {
    static func InitModel() -> ReaperNumberOfTracks {
        let tag = ReaperNumberOfTracks.Tag
        let delimiter = ReaperNumberOfTracks.Delimiter
        
        let initNumberOfTracks = "0"
        
        let initString = tag + delimiter + initNumberOfTracks

        return try! ReaperNumberOfTracks(from: initString)
    }
}

fileprivate extension ReaperNumberOfTracks {
    private static let Tag = "NTRACK"
    private static let Delimiter = "\t"
    private static let NewLine = "\n"
    private static let PadChar = " "
    
    private static let TokenCount = 2
}
