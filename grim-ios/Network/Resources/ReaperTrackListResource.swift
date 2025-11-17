///
/// Resource for Reaper endpoint: http://host:port/_/TRACK
///
/// - SeeAlso: `ReaperTrackList`
///
import Foundation

struct ReaperTrackListResource: ReaperStringResource {
    typealias Model = ReaperTrackList

    var host: String
    let path = "TRACK"

    func model(from string: String) throws -> Model {
        let lines = try multiLineParse(from: string)
        
        return try model(from: lines)
    }
    
    func model(from lines: [String]) throws -> Model {
        return try ReaperTrackList(from: lines)
    }
    
    private func multiLineParse(from string: String) throws -> [String] {
        guard string.count > 0 else {
            throw MultiLineParsingError.emptyString
        }
        
        var lines = string.components(separatedBy: "\n")
        
        lines.removeLast()
        
        return lines
    }
}
