///
/// A `ReaperMultiLineResource` can parse a `String`
/// that is more than one line into a `ReaperModel`
///
/// All Reaper responses are UTF8 encoded Strings.
///
/// Implements `model(from string: String)` to get
/// the lines from the returned data. There is always a new line
/// at the end that needs to be removed.
///
import Foundation

enum MultiLineParsingError: Error {
    case emptyString
    case notMultiLine
}

protocol ReaperMultiLineResource: ReaperStringResource {
    func model(from lines: [String]) throws -> Model
}

extension ReaperMultiLineResource {
    func model(from string: String) throws -> Model {
        let lines = try multiLineParse(from: string)
        
        return try model(from: lines)
    }
    
    private func multiLineParse(from string: String) throws -> [String] {
        guard string.count > 0 else {
            throw MultiLineParsingError.emptyString
        }
        
        var lines = string.components(separatedBy: "\n")
        
        guard lines.count > 2 else {
            throw MultiLineParsingError.notMultiLine
        }
        
        lines.removeLast()
        
        return lines
    }
}
